# frozen_string_literal: true

# Generates HtuScalePlusPlus's toolbar artwork: SVG + PDF vectors and 24/32 px PNG
# rasters, from ONE geometry definition per icon.
#
# WHY THIS EXISTS AT ALL. `UI::Command` wants four files per button — a 24 px
# raster, a 32 px raster and a platform vector (SVG on Windows, PDF on Mac) —
# and `rake verify` fails the build if any are missing. Drawing forty files by
# hand and keeping them in step is not a thing anyone does twice, and the
# reference extension's own artwork is protected expression we do not reuse
# (D2). So the icons are CODE: ten shape definitions, one flattening pass, three
# emitters, and a `rake icons:verify` that rebuilds and byte-compares — exactly
# the arrangement the glyph pipeline already uses and for the same reason.
#
# EVERYTHING IS FLATTENED TO POLYGONS before emission, including circles and
# arcs. The raster and the two vectors therefore describe the identical shape:
# a Bézier in the SVG and a polygon in the PNG would drift apart at the third
# decimal and nobody would notice until a reviewer compared them side by side.
#
# NO ALPHA ANYWHERE. Transparency in PDF needs an ExtGState resource, and one
# more thing that can be subtly wrong in a format nobody on the team can read
# is not worth a soft edge. Antialiasing in the PNG comes from supersampled
# coverage against a transparent background, which is a different thing and is
# exactly what a toolbar icon needs.
#
# Usage: rake icons  /  rake icons:verify

require 'zlib'
require 'fileutils'
require 'digest'

module BuildIcons
  # The design grid. Every coordinate below is in these units; the rasters are
  # scaled from it and the vectors carry it as their viewBox.
  GRID = 32.0

  # Supersampling for the raster. 4x4 = 16 samples per pixel, which is enough
  # that a 2-unit stroke at 24 px has no visible stair-stepping and cheap enough
  # that the whole set builds in well under a second.
  SS = 4

  SIZES = [24, 32].freeze

  # HtuScalePlusPlus's own palette, from src/htu_scale++/palette.rb. Repeated here
  # rather than parsed out of it because this is a build tool that must run
  # without loading the extension — and `rake icons:verify` would not catch a
  # drift anyway, since it compares the OUTPUT.
  INK        = '#1A1D21'
  INK_SOFT   = '#5F6570'
  ACCENT     = '#6D4AFF'
  ACCENT_DIM = '#B7A8FF'
  AXIS_X     = '#E03131'
  AXIS_Y     = '#2F9E44'
  AXIS_Z     = '#1971C2'
  AMBER      = '#FFB020'

  # ------------------------------------------------------------------ shapes
  #
  # A shape is [colour, contours], and a contour is a flat list of [x, y].
  # Everything below builds contours; nothing emits.

  module Shape
    module_function

    def rect(x, y, w, h)
      [[[x, y], [x + w, y], [x + w, y + h], [x, y + h]]]
    end

    # An outlined rectangle as ONE shape with two contours, wound in opposite
    # directions so the nonzero rule punches the hole out. Two filled rects
    # would work for the raster and would show a seam in the vectors.
    def frame(x, y, w, h, t)
      outer = rect(x, y, w, h).first
      inner = rect(x + t, y + t, w - (2 * t), h - (2 * t)).first.reverse
      [outer, inner]
    end

    def circle(cx, cy, r, segments = 48)
      [(0...segments).map do |i|
        a = (2.0 * Math::PI * i) / segments
        [cx + (r * Math.cos(a)), cy + (r * Math.sin(a))]
      end]
    end

    def ring(cx, cy, r, t, segments = 48)
      outer = circle(cx, cy, r, segments).first
      inner = circle(cx, cy, r - t, segments).first.reverse
      [outer, inner]
    end

    # An open arc of the given thickness, from a0 to a1 radians.
    def arc(cx, cy, r, t, a0, a1, segments = 32)
      outer = (0..segments).map do |i|
        a = a0 + ((a1 - a0) * i / segments)
        [cx + (r * Math.cos(a)), cy + (r * Math.sin(a))]
      end
      inner = (0..segments).map do |i|
        a = a1 - ((a1 - a0) * i / segments)
        [cx + ((r - t) * Math.cos(a)), cy + ((r - t) * Math.sin(a))]
      end
      [outer + inner]
    end

    # A stroke as a quad. Square caps: a round cap on a 2-unit line at 24 px is
    # one antialiased pixel nobody can see.
    def line(x1, y1, x2, y2, t)
      dx = x2 - x1
      dy = y2 - y1
      len = Math.sqrt((dx * dx) + (dy * dy))
      return [] if len < 1.0e-9

      nx = -dy / len * (t * 0.5)
      ny = dx / len * (t * 0.5)
      [[[x1 + nx, y1 + ny], [x2 + nx, y2 + ny], [x2 - nx, y2 - ny], [x1 - nx, y1 - ny]]]
    end

    def triangle(a, b, c)
      [[a, b, c]]
    end

    # A solid arrowhead at (x, y) pointing along (dx, dy).
    def head(x, y, dx, dy, len, half)
      n = Math.sqrt((dx * dx) + (dy * dy))
      return [] if n < 1.0e-9

      ux = dx / n
      uy = dy / n
      bx = x - (ux * len)
      by = y - (uy * len)
      triangle([x, y], [bx - (uy * half), by + (ux * half)], [bx + (uy * half), by - (ux * half)])
    end

    # Shaft plus two heads, which is what almost every icon here is made of.
    def double_arrow(x1, y1, x2, y2, t, len = 5.0, half = 3.2)
      dx = x2 - x1
      dy = y2 - y1
      n = Math.sqrt((dx * dx) + (dy * dy))
      ux = dx / n
      uy = dy / n
      line(x1 + (ux * len * 0.6), y1 + (uy * len * 0.6),
           x2 - (ux * len * 0.6), y2 - (uy * len * 0.6), t) +
        head(x2, y2, ux, uy, len, half) +
        head(x1, y1, -ux, -uy, len, half)
    end
  end

  # ------------------------------------------------------------- the icon set
  #
  # Ten bases, one per toolbar command, and the base name IS the file name and
  # the action id. `rake verify` cross-checks that list against
  # Interact::Actions, so an icon nobody asked for and a button with no icon are
  # both build failures.

  # ONE COMPOSITION RULE for the whole family, and it is what makes ten icons
  # read as a set rather than as ten drawings: the OBJECT sits top-left, the
  # INDICATOR lives in the bottom-right L. Nothing overlaps, so nothing turns
  # into a blob at 24 px — which is the size these are actually used at.
  BOX = [4.0, 4.0, 16.0, 16.0].freeze

  def self.icons
    {
      'scale' => scale_icon,
      'axis_free' => axis_free_icon,
      'axis_x' => axis_icon(AXIS_X, :x),
      'axis_y' => axis_icon(AXIS_Y, :y),
      'axis_z' => axis_icon(AXIS_Z, :z),
      'axis_xyz' => axis_xyz_icon,
      'show_dimensions' => dimensions_icon,
      'snap' => snap_icon,
      'scale_to_parent' => parent_icon,
      'reset' => reset_icon,
      'favorites' => favorites_icon,
      'settings' => settings_icon
    }
  end

  def self.box_frame(colour = INK, box = BOX, thickness = 2.0)
    [colour, Shape.frame(*box, thickness)]
  end

  # The tool itself: a small object, the larger one it becomes, and the amber
  # handle on the corner you drag — the same promise the viewport makes.
  def self.scale_icon
    [
      [ACCENT_DIM, Shape.frame(2.0, 5.0, 25.0, 25.0, 1.8)],
      [INK, Shape.frame(2.0, 16.0, 14.0, 14.0, 2.0)],
      # Centred ON the corner it grabs, not floating beside it.
      [AMBER, Shape.rect(23.5, 1.5, 7.0, 7.0)]
    ]
  end

  # Free is the ABSENCE of a constraint, so it gets no arrow at all: the object
  # with every handle lit.
  #
  # A four-way mover was the obvious choice and it was wrong — at 24 px the four
  # heads and two shafts converge into a filled diamond, and a diamond is not a
  # word anyone reads as "unconstrained". Four corner marks survive the size,
  # and they say the true thing: whichever handle you grab, it works.
  def self.axis_free_icon
    x, y, w, h = BOX
    marks = [[x, y], [x + w, y], [x, y + h], [x + w, y + h]].flat_map do |cx, cy|
      Shape.rect(cx - 3.0, cy - 3.0, 6.0, 6.0)
    end
    [box_frame(INK_SOFT), [AMBER, marks]]
  end

  # One axis: the object plus a double arrow along that axis, in SketchUp's own
  # colour for it — the host application's language, which users already read
  # fluently. X runs horizontally, Z vertically, and Y on the diagonal that
  # reads as depth once the other two are spoken for.
  def self.axis_icon(colour, axis)
    arrow = case axis
            when :x then Shape.double_arrow(2.5, 28.0, 29.5, 28.0, 2.4)
            when :z then Shape.double_arrow(28.0, 2.5, 28.0, 29.5, 2.4)
            else Shape.double_arrow(9.0, 30.0, 30.0, 11.0, 2.4)
            end
    [box_frame(INK_SOFT), [colour, arrow]]
  end

  # The gizmo, drawn from a corner rather than a centre so it stays out of the
  # object it is annotating.
  def self.axis_xyz_icon
    cx = 22.0
    cy = 21.0
    [
      box_frame(INK_SOFT, [3.0, 3.0, 14.0, 14.0], 2.0),
      [AXIS_X, Shape.line(cx, cy, cx + 5.5, cy, 2.2) +
        Shape.head(cx + 9.5, cy, 1, 0, 4.6, 3.0)],
      [AXIS_Z, Shape.line(cx, cy, cx, cy - 5.5, 2.2) +
        Shape.head(cx, cy - 9.5, 0, -1, 4.6, 3.0)],
      [AXIS_Y, Shape.line(cx, cy, cx - 4.5, cy + 4.5, 2.2) +
        Shape.head(cx - 7.7, cy + 7.7, -1, 1, 4.6, 3.0)]
    ]
  end

  # A dimension exactly as the tool draws one: extension lines, a shaft with
  # arrowheads, and a label bar standing in for the number.
  def self.dimensions_icon
    [
      [INK_SOFT, Shape.frame(4.0, 5.0, 24.0, 13.0, 2.0)],
      [INK, Shape.line(6.0, 20.0, 6.0, 28.0, 1.6) + Shape.line(26.0, 20.0, 26.0, 28.0, 1.6)],
      [AXIS_X, Shape.double_arrow(6.0, 25.0, 26.0, 25.0, 1.8, 4.5, 2.8)]
    ]
  end

  # A graduated rule with one mark caught on a tick.
  #
  # The rule rather than the magnet the reference product uses: a magnet says
  # "things stick", a graduated rule says WHAT they stick to, which is the part
  # the user has to understand before deciding whether to switch it off.
  def self.snap_icon
    caught = 3
    tick_x = ->(i) { 4.2 + (i * 4.7) }
    ticks = (0..5).flat_map do |i|
      Shape.line(tick_x.call(i), 23.0, tick_x.call(i), i.even? ? 15.0 : 18.5, 1.8)
    end
    x = tick_x.call(caught)
    [
      [INK_SOFT, Shape.rect(1.5, 23.0, 29.0, 2.6)],
      [INK, ticks],
      [ACCENT, Shape.line(x, 18.5, x, 12.0, 2.0) + Shape.circle(x, 8.5, 4.4)]
    ]
  end

  # Inner object pushed out to the frame around it, which is the whole feature
  # in one picture. The arrows live IN THE GAP: a head that overlaps either box
  # turns the three shapes into one at 24 px.
  def self.parent_icon
    heads = [[-1, 0], [1, 0], [0, -1], [0, 1]].flat_map do |dx, dy|
      # From the inner box's edge (5 units out from centre) to the outer's.
      from = [16.0 + (dx * 6.0), 16.0 + (dy * 6.0)]
      tip = [16.0 + (dx * 13.0), 16.0 + (dy * 13.0)]
      base = [16.0 + (dx * 8.6), 16.0 + (dy * 8.6)]
      Shape.line(from[0], from[1], base[0], base[1], 2.0) +
        Shape.head(tip[0], tip[1], dx, dy, 4.4, 3.0)
    end
    [
      [INK_SOFT, Shape.frame(1.5, 1.5, 29.0, 29.0, 1.8)],
      [INK, Shape.frame(11.0, 11.0, 10.0, 10.0, 2.0)],
      [ACCENT, heads]
    ]
  end

  # A counter-clockwise arc with a head: undo, in the shape everyone already
  # reads as undo.
  def self.reset_icon
    [
      [INK, Shape.arc(16.0, 17.0, 10.0, 2.6, Math::PI * 0.62, Math::PI * 2.15, 48)],
      [INK, Shape.head(6.6, 12.0, -0.35, -1.0, 6.5, 4.2)],
      [ACCENT, Shape.circle(16.0, 17.0, 3.0)]
    ]
  end

  # A LIST, with one row marked — not the star every other product uses.
  #
  # A star means "rated" or "important" and neither is what this is: it is a
  # list of sizes you keep, and the thing worth saying about it is that a row
  # can be applied. So the marked row is amber, the same amber the viewport
  # uses for the object under the tool, and it carries the little scale mark
  # from the tool's own icon.
  def self.favorites_icon
    rows = [7.5, 14.5, 21.5]
    bars = rows.each_with_index.flat_map do |y, i|
      next [] if i == 1

      Shape.rect(11.0, y, 18.0, 3.4)
    end
    dots = rows.each_with_index.flat_map do |y, i|
      next [] if i == 1

      Shape.rect(3.0, y, 4.6, 3.4)
    end
    [
      [INK_SOFT, bars],
      [INK, dots],
      [AMBER, Shape.rect(3.0, rows[1], 4.6, 3.4) + Shape.rect(11.0, rows[1], 18.0, 3.4)]
    ]
  end

  # Three sliders, not a cogwheel.
  #
  # A cog at 24 px is a circle with texture, and every second extension on the
  # toolbar is already showing one. Sliders say the same thing and say it about
  # THESE settings: a short list of choices, each with a position on a range —
  # which is literally what the schema is.
  def self.settings_icon
    rows = [[6.5, 20.0], [15.5, 11.0], [24.5, 23.0]]
    tracks = rows.flat_map { |y, _| Shape.rect(3.0, y - 1.1, 26.0, 2.2) }
    # Rings, not discs: the hole is punched by the nonzero rule, so it stays
    # transparent. A white disc on top would read as white against a dark
    # toolbar theme, which is the one place these are guaranteed to be seen.
    knobs = rows.flat_map { |y, x| Shape.ring(x, y, 4.2, 2.1) }
    [
      [INK_SOFT, tracks],
      [ACCENT, knobs]
    ]
  end

  # ------------------------------------------------------------- rasterising

  # Scanline coverage with nonzero winding, supersampled SS x SS.
  #
  # Nonzero rather than even-odd because that is what the frame() helper's
  # reversed inner contour relies on, and what both SVG and PDF default to — so
  # the three outputs cannot disagree about which pixels are inside.
  class Raster
    def initialize(size)
      @size = size
      @scale = size / GRID
      @pixels = Array.new(size * size * 4, 0)
    end

    attr_reader :size

    def fill(contours, rgb)
      cov = coverage(contours)
      r, g, b = rgb
      @size.times do |y|
        @size.times do |x|
          a = cov[(y * @size) + x]
          next if a <= 0.0

          blend((y * @size * 4) + (x * 4), r, g, b, a)
        end
      end
    end

    def rgba_rows
      rows = []
      @size.times do |y|
        row = @pixels[(y * @size * 4), @size * 4]
        rows << row.pack('C*')
      end
      rows
    end

    private

    # Source-over onto a transparent background, in straight (non-premultiplied)
    # alpha, which is what PNG stores.
    def blend(i, r, g, b, a)
      da = @pixels[i + 3] / 255.0
      out_a = a + (da * (1.0 - a))
      return if out_a <= 0.0

      @pixels[i] = mix(@pixels[i], da, r, a, out_a)
      @pixels[i + 1] = mix(@pixels[i + 1], da, g, a, out_a)
      @pixels[i + 2] = mix(@pixels[i + 2], da, b, a, out_a)
      @pixels[i + 3] = (out_a * 255.0).round.clamp(0, 255)
    end

    def mix(dst, da, src, sa, out_a)
      (((src * sa) + (dst * da * (1.0 - sa))) / out_a).round.clamp(0, 255)
    end

    def coverage(contours)
      edges = build_edges(contours)
      cov = Array.new(@size * @size, 0.0)
      return cov if edges.empty?

      weight = 1.0 / (SS * SS)
      rows = @size * SS
      rows.times do |sy|
        y = (sy + 0.5) / SS
        spans = crossings(edges, y)
        next if spans.empty?

        paint_row(cov, sy / SS, spans, weight)
      end
      cov
    end

    def build_edges(contours)
      edges = []
      contours.each do |contour|
        points = contour.map { |px, py| [px * @scale, py * @scale] }
        points.each_with_index do |a, i|
          b = points[(i + 1) % points.size]
          next if (a[1] - b[1]).abs < 1.0e-12

          edges << [a, b]
        end
      end
      edges
    end

    # x positions where the scanline crosses, each with its winding direction.
    def crossings(edges, y)
      hits = []
      edges.each do |(ax, ay), (bx, by)|
        next if (y < ay && y < by) || (y >= ay && y >= by)

        t = (y - ay) / (by - ay)
        hits << [ax + ((bx - ax) * t), by > ay ? 1 : -1]
      end
      hits.sort_by!(&:first)
      spans_from(hits)
    end

    def spans_from(hits)
      spans = []
      winding = 0
      start = nil
      hits.each do |x, dir|
        was = winding
        winding += dir
        if was.zero? && !winding.zero?
          start = x
        elsif !was.zero? && winding.zero? && start
          spans << [start, x]
          start = nil
        end
      end
      spans
    end

    # Sub-pixel horizontal coverage: a span from 3.2 to 5.7 gives pixel 3 the
    # 0.8 it actually covers, not a 1 or a 0.
    def paint_row(cov, py, spans, weight)
      base = py * @size
      spans.each do |x0, x1|
        next if x1 <= x0

        from = [x0, 0.0].max
        to = [x1, @size.to_f].min
        next if to <= from

        first = from.floor
        last = (to - 1.0e-9).floor
        (first..last).each do |px|
          next if px.negative? || px >= @size

          left = [from, px.to_f].max
          right = [to, px + 1.0].min
          cov[base + px] += (right - left) * weight * SS
        end
      end
    end
  end

  # ------------------------------------------------------------------- output

  module Png
    module_function

    SIGNATURE = [137, 80, 78, 71, 13, 10, 26, 10].pack('C*')

    def encode(rows, size)
      out = +SIGNATURE.dup
      out << chunk('IHDR', [size, size, 8, 6, 0, 0, 0].pack('NNC5'))
      raw = rows.map { |row| "\x00".b + row }.join
      out << chunk('IDAT', Zlib::Deflate.deflate(raw, Zlib::BEST_COMPRESSION))
      out << chunk('IEND', '')
      out
    end

    def chunk(type, data)
      body = type.b + data.b
      [data.bytesize].pack('N') + body + [Zlib.crc32(body)].pack('N')
    end
  end

  module Svg
    module_function

    def encode(shapes)
      body = shapes.map do |colour, contours|
        next if contours.empty?

        path = contours.map { |c| contour_to_path(c) }.join(' ')
        %(  <path d="#{path}" fill="#{colour}" fill-rule="nonzero"/>)
      end.compact
      <<~SVG
        <svg xmlns="http://www.w3.org/2000/svg" width="32" height="32" viewBox="0 0 32 32">
        #{body.join("\n")}
        </svg>
      SVG
    end

    def contour_to_path(contour)
      head = contour.first
      rest = contour.drop(1).map { |x, y| "L#{n(x)} #{n(y)}" }
      (["M#{n(head[0])} #{n(head[1])}"] + rest + ['Z']).join(' ')
    end

    def n(value)
      formatted = format('%.3f', value)
      formatted.sub(/\.?0+\z/, '')
    end
  end

  # A minimal single-page PDF. Mac SketchUp reads this for large_icon.
  #
  # No compression and no transparency: the whole file is under 4 KB, and the
  # ExtGState resource alpha would need is one more thing that can be subtly
  # wrong in a format nobody on the team can read.
  module Pdf
    module_function

    def encode(shapes)
      objects = [
        '<</Type/Catalog/Pages 2 0 R>>',
        '<</Type/Pages/Kids[3 0 R]/Count 1>>',
        '<</Type/Page/Parent 2 0 R/MediaBox[0 0 32 32]/Contents 4 0 R/Resources<<>>>>',
        stream(content(shapes))
      ]
      assemble(objects)
    end

    # PDF's origin is BOTTOM-left and the design grid's is top-left, so every y
    # is mirrored. Getting this wrong yields an icon that is upside down only on
    # macOS, which is the kind of bug that ships.
    def content(shapes)
      out = +''
      shapes.each do |colour, contours|
        next if contours.empty?

        out << "#{rgb(colour)} rg\n"
        contours.each do |contour|
          head = contour.first
          out << "#{n(head[0])} #{n(GRID - head[1])} m\n"
          contour.drop(1).each { |x, y| out << "#{n(x)} #{n(GRID - y)} l\n" }
          out << "h\n"
        end
        out << "f\n" # nonzero, matching the raster and the SVG
      end
      out
    end

    def rgb(hex)
      hex.delete_prefix('#').scan(/../).map { |c| n(c.to_i(16) / 255.0) }.join(' ')
    end

    def n(value)
      format('%.3f', value).sub(/\.?0+\z/, '')
    end

    def stream(body)
      "<</Length #{body.bytesize}>>\nstream\n#{body}endstream"
    end

    def assemble(objects)
      out = +"%PDF-1.4\n"
      offsets = []
      objects.each_with_index do |body, i|
        offsets << out.bytesize
        out << "#{i + 1} 0 obj\n#{body}\nendobj\n"
      end
      xref = out.bytesize
      out << "xref\n0 #{objects.size + 1}\n0000000000 65535 f \n"
      offsets.each { |o| out << format("%010d 00000 n \n", o) }
      out << "trailer\n<</Size #{objects.size + 1}/Root 1 0 R>>\nstartxref\n#{xref}\n%%EOF\n"
      out
    end
  end

  # --------------------------------------------------------------- the driver

  module_function

  def hex_to_rgb(hex)
    hex.delete_prefix('#').scan(/../).map { |c| c.to_i(16) }
  end

  # @return [Hash{String=>String}] filename => bytes, for every icon
  def build_all
    out = {}
    icons.each do |base, shapes|
      out["#{base}.svg"] = Svg.encode(shapes)
      out["#{base}.pdf"] = Pdf.encode(shapes)
      SIZES.each do |size|
        raster = Raster.new(size)
        shapes.each { |colour, contours| raster.fill(contours, hex_to_rgb(colour)) }
        out["#{base}.#{size}.png"] = Png.encode(raster.rgba_rows, size)
      end
    end
    out
  end

  def write(dir)
    FileUtils.mkdir_p(dir)
    files = build_all
    files.each do |name, bytes|
      File.binwrite(File.join(dir, name), bytes)
    end
    files
  end

  def digests
    build_all.transform_values { |bytes| Digest::SHA256.hexdigest(bytes) }
  end
end

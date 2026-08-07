# frozen_string_literal: true

require_relative '../support/su_stub'
require File.expand_path('../../tools/build_icons', __dir__)

# Render::Icons resolves paths; tools/build_icons.rb makes the files. This is
# where the two are held to the same list — a toolbar button whose artwork was
# never generated is a blank square, visible to every user and invisible to
# every test that does not look on disk.
class TcIcons < Minitest::Test
  Icons = HtuScalePlusPlus::Render::Icons
  Actions = HtuScalePlusPlus::Interact::Actions

  def setup
    HtuTest.reset!
    Actions.forget!
  end

  # ------------------------------------------------------------ the two lists

  def test_the_generator_makes_exactly_what_the_registry_asks_for
    assert_equal(Actions.icon_bases, BuildIcons.icons.keys.sort,
                 'an action with no artwork, or artwork nobody asked for')
  end

  def test_every_wanted_icon_is_actually_on_disk
    missing = Icons.missing(Actions.icon_bases)
    assert_empty(missing, "run `rake icons`: #{missing.inspect}")
  end

  def test_all_four_files_exist_for_every_base
    Actions.icon_bases.each do |base|
      %w[.24.png .32.png .svg .pdf].each do |ext|
        path = Icons.path("#{base}#{ext}")
        assert(File.file?(path), "missing #{base}#{ext}")
        assert_operator(File.size(path), :>, 100, "#{base}#{ext} is suspiciously small")
      end
    end
  end

  def test_the_directory_holds_nothing_the_generator_did_not_make
    on_disk = Dir.glob(File.join(Icons.dir, '*')).map { |p| File.basename(p) }.sort
    assert_equal(BuildIcons.build_all.keys.sort, on_disk,
                 'hand-edited artwork is lost on the next `rake icons`')
  end

  # -------------------------------------------------------------- resolution

  # TWO METHODS, NOT ONE. A single helper assigns the 32 px raster to
  # small_icon, which is a blurry downscale in the small toolbar AND never
  # references the 24 px asset the Warehouse requires to be present.
  def test_small_and_large_resolve_to_different_files
    base = Actions.icon_bases.first
    assert(Icons.small(base).end_with?('.24.png'))
    refute_equal(Icons.small(base), Icons.large(base))
  end

  # SketchUp reads SVG on Windows and PDF on Mac. Neither reads the other's.
  def test_the_vector_follows_the_platform
    assert_equal(HtuScalePlusPlus::Platform::MAC ? '.pdf' : '.svg', Icons.vector_extension)
    assert(Icons.large('scale').end_with?(Icons.vector_extension))
  end

  # A half-built icon set must degrade to something visible rather than to a
  # blank button.
  def test_large_falls_back_to_the_raster_when_the_vector_is_absent
    assert(Icons.large('no_such_icon').end_with?('.32.png'))
  end

  def test_bases_lists_what_is_there
    assert_equal(Actions.icon_bases, Icons.bases)
  end

  # ------------------------------------------------------- the files themselves

  # A PNG SketchUp cannot decode is the same as no PNG, so the header is worth
  # eight bytes of assertion.
  def test_the_pngs_are_real_pngs_of_the_right_size
    { '.24.png' => 24, '.32.png' => 32 }.each do |ext, size|
      bytes = File.binread(Icons.path("scale#{ext}"))
      assert_equal([137, 80, 78, 71, 13, 10, 26, 10], bytes[0, 8].bytes)
      assert_equal('IHDR', bytes[12, 4])
      assert_equal([size, size], bytes[16, 8].unpack('NN'))
      assert_equal(8, bytes[24].ord, 'bit depth')
      assert_equal(6, bytes[25].ord, 'colour type 6 = RGBA')
    end
  end

  def test_the_pngs_have_transparent_corners
    # A toolbar icon on an opaque plate looks like a sticker. The corner pixel
    # is the cheapest place to prove the background really is empty.
    bytes = File.binread(Icons.path('scale.32.png'))
    rows = decode_rgba(bytes, 32)
    assert_equal(0, rows[0][3], 'top-left pixel is not transparent')
  end

  def test_the_svgs_are_well_formed_and_square
    Actions.icon_bases.each do |base|
      svg = File.read(Icons.path("#{base}.svg"))
      assert_match(/\A<svg xmlns="http:\/\/www\.w3\.org\/2000\/svg"/, svg, base)
      assert_match(/viewBox="0 0 32 32"/, svg, base)
      assert_match(%r{</svg>\s*\z}, svg, base)
      assert_equal(svg.scan('<path').size, svg.scan('/>').size, "#{base}: unclosed path")
    end
  end

  def test_the_pdfs_are_single_page_and_terminated
    Actions.icon_bases.each do |base|
      pdf = File.binread(Icons.path("#{base}.pdf"))
      assert_match(/\A%PDF-1\.4/, pdf, base)
      assert_includes(pdf, '/MediaBox[0 0 32 32]', base)
      assert_includes(pdf, '/Count 1', base)
      assert_match(/%%EOF\s*\z/, pdf, base)
      assert_includes(pdf, 'startxref', base)
    end
  end

  # PDF's origin is BOTTOM-left and the design grid's is top-left. Getting the
  # flip wrong yields an icon that is upside down only on macOS.
  def test_the_pdf_is_flipped_for_pdf_space
    pdf = File.binread(Icons.path('axis_z.pdf'))
    ys = pdf.scan(/^([\d.]+) ([\d.]+) [ml]$/).map { |_x, y| y.to_f }
    refute_empty(ys)
    assert(ys.all? { |y| y >= -0.01 && y <= 32.01 }, 'a coordinate escaped the media box')
  end

  # ------------------------------------------------------------ the generator

  def test_the_build_is_reproducible
    first = BuildIcons.digests
    assert_equal(first, BuildIcons.digests, 'the generator is not deterministic')
  end

  def test_what_is_committed_is_what_the_generator_produces
    drift = BuildIcons.build_all.reject do |name, bytes|
      path = Icons.path(name)
      File.file?(path) && File.binread(path) == bytes
    end
    assert_empty(drift.keys, "run `rake icons`: #{drift.keys.inspect}")
  end

  # Two actions sharing a base is two buttons wearing the same picture.
  def test_icon_bases_are_unique
    assert_equal(BuildIcons.icons.keys.uniq, BuildIcons.icons.keys)
  end

  def test_every_icon_draws_something
    BuildIcons.icons.each do |base, shapes|
      refute_empty(shapes, base)
      contours = shapes.sum { |_colour, list| list.size }
      assert_operator(contours, :>, 0, "#{base} has no geometry")
    end
  end

  # Nonzero winding is what the frame() helper's reversed inner contour relies
  # on, and it is what both SVG and PDF default to — so a frame really must be
  # hollow in the raster too.
  def test_a_frame_is_hollow_in_the_raster
    raster = BuildIcons::Raster.new(32)
    raster.fill(BuildIcons::Shape.frame(4.0, 4.0, 24.0, 24.0, 3.0), [0, 0, 0])
    rows = decode_rows(raster)
    assert_operator(rows[(5 * 32) + 5][3], :>, 200, 'the border should be solid')
    assert_equal(0, rows[(16 * 32) + 16][3], 'the middle should be empty')
  end

  def test_the_raster_antialiases_rather_than_stair_stepping
    raster = BuildIcons::Raster.new(32)
    raster.fill(BuildIcons::Shape.circle(16.0, 16.0, 10.0), [0, 0, 0])
    alphas = decode_rows(raster).map { |px| px[3] }
    partial = alphas.count { |a| a.positive? && a < 255 }
    assert_operator(partial, :>, 20, 'a hard-edged circle means no supersampling')
  end

  private

  def decode_rows(raster)
    raster.rgba_rows.flat_map { |row| row.bytes.each_slice(4).to_a }
  end

  def decode_rgba(bytes, size)
    require 'zlib'
    idat = +''
    offset = 8
    while offset < bytes.bytesize
      length = bytes[offset, 4].unpack1('N')
      type = bytes[offset + 4, 4]
      idat << bytes[offset + 8, length] if type == 'IDAT'
      offset += 12 + length
    end
    raw = Zlib::Inflate.inflate(idat)
    # Filter byte 0 on every row, which is what the encoder writes.
    (0...size).flat_map do |y|
      start = (y * ((size * 4) + 1)) + 1
      raw[start, size * 4].bytes.each_slice(4).to_a
    end
  end
end

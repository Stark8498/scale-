# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # Shape -> flat Float arrays in LOGICAL PIXELS, pre-triangulated.
    #
    # THE BATCHING LAW, which is why every shape here comes out as triangles or
    # as line PAIRS and never as a fan or a strip:
    #
    #   GL_LINES, GL_TRIANGLES and GL_QUADS consume their array as independent
    #   primitives, so a hundred disjoint shapes can share one draw2d call.
    #   GL_TRIANGLE_FAN, GL_POLYGON, GL_LINE_STRIP and GL_LINE_LOOP consume the
    #   whole array as ONE shape, so batching into them silently welds every
    #   shape to the next — a visible web across the viewport.
    #
    # GL_POINTS and view.draw_points are banned outright (SU2024 drew them in
    # model space from draw2d). `rake verify` greps for all of it.
    #
    # Nothing here touches a view, a colour or a pen. It is pure arithmetic, so
    # it is Tier-1 testable and so the per-frame cost is one array walk.
    module Prims
      # Every pair of box-corner indices differing in exactly one bit, in the
      # ix | iy<<1 | iz<<2 order Geo::OrientedBox uses.
      BOX_EDGE_INDICES = [
        [0, 1], [2, 3], [4, 5], [6, 7],   # along x
        [0, 2], [1, 3], [4, 6], [5, 7],   # along y
        [0, 4], [1, 5], [2, 6], [3, 7]    # along z
      ].freeze

      class << self
        # LP pairs -> the Geom::Point3d array draw2d wants. Identical to
        # Px.out_points; exists so render/ code reads as geometry rather than
        # as unit conversion.
        def pack(pairs)
          Px.out_points(pairs)
        end

        # Filled disc as independent triangles: 6 Floats per triangle.
        # Deliberately NOT a triangle fan — see the batching law above.
        def disc_tris(cx, cy, r, segs = Metrics::CIRCLE_SEGS)
          out = []
          step = (2.0 * Math::PI) / segs
          prev_x = cx + r
          prev_y = cy
          1.upto(segs) do |i|
            angle = step * i
            x = cx + (r * Math.cos(angle))
            y = cy + (r * Math.sin(angle))
            out << cx << cy << prev_x << prev_y << x << y
            prev_x = x
            prev_y = y
          end
          out
        end

        def ring_outline(cx, cy, r, segs = Metrics::CIRCLE_SEGS)
          points = []
          step = (2.0 * Math::PI) / segs
          segs.times do |i|
            angle = step * i
            points << cx + (r * Math.cos(angle)) << cy + (r * Math.sin(angle))
          end
          polyline_to_lines(points, true)
        end

        # Rounded rectangle, filled. Corner arcs are triangulated against the
        # rectangle centre, which is correct for any convex rounded rect and
        # needs no ear clipping.
        def rrect_tris(x, y, w, h, r, segs = 4)
          radius = clamp_radius(r, w, h)
          outline = rrect_points(x, y, w, h, radius, segs)
          cx = x + (w * 0.5)
          cy = y + (h * 0.5)
          out = []
          count = outline.size / 2
          count.times do |i|
            j = (i + 1) % count
            out << cx << cy
            out << outline[i * 2] << outline[(i * 2) + 1]
            out << outline[j * 2] << outline[(j * 2) + 1]
          end
          out
        end

        def rrect_outline(x, y, w, h, r, segs = 4)
          polyline_to_lines(rrect_points(x, y, w, h, clamp_radius(r, w, h), segs), true)
        end

        # pts4: Array of 4 [x, y], convex, in order.
        def quad_tris(pts4)
          a, b, c, d = pts4
          [a[0], a[1], b[0], b[1], c[0], c[1],
           a[0], a[1], c[0], c[1], d[0], d[1]]
        end

        def quad_outline(pts4)
          flat = pts4.flatten
          polyline_to_lines(flat, true)
        end

        # An arrowhead as a single triangle. tip and dir are LP; dir must be a
        # unit vector, and a zero one yields nothing rather than a NaN — a NaN
        # reaching draw2d raises every frame and trips the breaker, which takes
        # out the whole overlay for one bad arrowhead.
        def arrow_tris(tip, dir, len, half_w)
          return [] unless Geo::Vec2.finite?(tip[0], tip[1], dir[0], dir[1])

          ux, uy = Geo::Vec2.norm(dir[0], dir[1])
          return [] if ux.zero? && uy.zero?

          bx = tip[0] - (ux * len)
          by = tip[1] - (uy * len)
          px, py = Geo::Vec2.perp(ux, uy)
          [tip[0], tip[1],
           bx + (px * half_w), by + (py * half_w),
           bx - (px * half_w), by - (py * half_w)]
        end

        # THE HANDLE GLYPH: a filled disc, a ring outline, and a cross through
        # the centre. `size` is the diameter.
        #
        # It replaced an isometric cube (D76). The cube was three rhombi in
        # three shades of near-white, which is a handsome glyph and the wrong
        # one: shaded like a solid it reads as part of the model, and at 12 LP
        # the three shades are three greys nobody can tell apart. A disc has one
        # silhouette from every angle and the cross gives it a centre you can
        # aim at, which is what a grab target is for.
        #
        # The key shape contract is unchanged — `:outline` and `:spokes` are
        # still flat line-pair arrays — so Parts::Handles' stroke batching did
        # not have to change with it. Only the fill went from three keys to one.
        def disc_glyph(cx, cy, size, segs = Metrics::CIRCLE_SEGS)
          r = size * 0.5
          {
            :fill => disc_tris(cx, cy, r, segs),
            :outline => ring_outline(cx, cy, r, segs),
            # Edge to edge, not inset: a short cross in a big disc reads as a
            # speck of dirt rather than a crosshair.
            :spokes => [cx - r, cy, cx + r, cy,
                        cx, cy - r, cx, cy + r]
          }
        end

        # `cube_glyph` lived here until D76 and is DELETED rather than kept
        # "in case": nothing calls it, and an unused twenty-line geometry
        # function with three passing tests is dead code that reads as coverage.
        # It is in the history if the cube ever comes back.

        # flat_pts: [x0,y0,x1,y1,...] as a POLYLINE.
        # Returns GL_LINES pairs: each segment gets both endpoints, so any
        # number of disjoint polylines can share one draw call.
        #
        # The implementation lives at L1 in Text::Flatten, not here, because the
        # glyph cache needs it and L1 may not name L4. This is the name the rest
        # of render/ knows it by — one behaviour, two doors, never two copies.
        # See docs/decisions.md D61.
        def polyline_to_lines(flat_pts, closed = false)
          Text::Flatten.loop_lines(flat_pts, closed)
        end

        # Segment list -> the 12 edges of a projected box, as GL_LINES pairs.
        # corners: 8 [x,y] in the ix|iy<<1|iz<<2 order Geo::OrientedBox uses.
        # A nil corner (unprojectable) drops only the edges that touch it.
        def box_edges(corners)
          out = []
          BOX_EDGE_INDICES.each do |a, b|
            pa = corners[a]
            pb = corners[b]
            next if pa.nil? || pb.nil?
            next unless Geo::Vec2.finite?(pa[0], pa[1], pb[0], pb[1])

            out << pa[0] << pa[1] << pb[0] << pb[1]
          end
          out
        end

        private

        def clamp_radius(r, w, h)
          limit = [w.abs, h.abs].min * 0.5
          value = r.to_f
          value.negative? ? 0.0 : [value, limit].min
        end

        def rrect_points(x, y, w, h, r, segs)
          return [x, y, x + w, y, x + w, y + h, x, y + h] if r <= 0.0

          steps = [segs.to_i, 1].max
          points = []
          # Corner centres, clockwise from top-left in screen space (Y down).
          [[x + r, y + r, Math::PI, Math::PI * 1.5],
           [x + w - r, y + r, Math::PI * 1.5, Math::PI * 2.0],
           [x + w - r, y + h - r, 0.0, Math::PI * 0.5],
           [x + r, y + h - r, Math::PI * 0.5, Math::PI]].each do |ccx, ccy, from, to|
            0.upto(steps) do |i|
              angle = from + ((to - from) * (i.to_f / steps))
              points << ccx + (r * Math.cos(angle)) << ccy + (r * Math.sin(angle))
            end
          end
          points
        end
      end
    end
  end
end

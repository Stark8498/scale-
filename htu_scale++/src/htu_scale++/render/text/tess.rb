# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # Contours -> filled trapezoids, by scanline decomposition under the
      # NONZERO WINDING rule. Never raises; worst case returns [].
      #
      # WHY NOT EAR CLIPPING. docs/PLAN.md §5.5 settled on ear clipping with
      # hole bridging, on the reasoning that a winding rule is unreachable: no
      # stencil buffer, no glEnable, no shaders. That reasoning is about the GL
      # pipeline and it is correct about the GL pipeline. It does not follow for
      # the tessellator, which can simply apply the winding rule itself — and
      # the shipped asset requires it. Nunito Bold's 'e' is one contour that
      # traces the bowl, detours through the crossbar and comes back, OVERLAPPING
      # itself; 'x' and '*' do the same where their strokes cross. Ear clipping
      # assumes a simple polygon, so on 'e' it ran out of ears and bailed with a
      # fifth of the letter missing. See docs/decisions.md D62.
      #
      # The algorithm: cut the glyph into horizontal bands at every vertex y and
      # at every edge crossing, so that within a band the set of edges is fixed
      # and no two of them cross. Sample the winding number along the band's
      # midline, and every stretch where it is non-zero becomes one trapezoid,
      # its slanted sides evaluated on the exact edges that bounded it. The
      # decomposition is EXACT — the only approximation in the pipeline is the
      # flattening that produced the contours.
      #
      # Emitted as GL_QUADS, not GL_TRIANGLES: a trapezoid is four vertices as a
      # quad and six as two triangles, and quads batch under the same law
      # (docs/PLAN.md §4). Adjacent bands evaluate the shared edge at the same y
      # with the same expression, so their vertices are bit-identical and there
      # is no seam.
      module Tess
        EPSILON = 1.0e-9
        # Splits added for self-crossing edges. A font with no overlapping
        # outlines needs none; the shipped asset needs three. The cap exists so
        # that a substituted font with pathological geometry costs a slow build
        # rather than an unbounded one.
        MAX_SPLITS = 256

        class << self
          # @param contours [Array<Array<Float>>] closed, unrepeated, any units
          # @return [Array<Float>] 8 Floats per trapezoid, GL_QUADS order
          def quads(contours)
            edges = edges_of(contours)
            return [] if edges.empty?

            rows = bands(edges)
            return [] if rows.size < 2

            out = []
            i = 0
            while i < rows.size - 1
              band(edges, rows[i], rows[i + 1], out)
              i += 1
            end
            out
          rescue StandardError => e
            Log.warn("tess failed: #{e.class}: #{e.message}")
            []
          end

          # Shoelace. Public because the area of a contour is how the test
          # harness states its invariant, and because #quads has no other
          # externally checkable property.
          def signed_area(flat)
            total = 0.0
            n = flat.size / 2
            i = 0
            while i < n
              j = (i + 1) % n
              total += (flat[i * 2] * flat[(j * 2) + 1]) - (flat[j * 2] * flat[(i * 2) + 1])
              i += 1
            end
            total * 0.5
          end

          private

          # [x0, y0, x1, y1, winding] per non-horizontal edge. A horizontal edge
          # contributes no crossing to any scanline, so carrying it would only
          # add special cases where the midline grazes it.
          def edges_of(contours)
            out = []
            return out if contours.nil?

            contours.each do |c|
              n = c.size / 2
              next if n < 3

              i = 0
              while i < n
                j = (i + 1) % n
                add_edge(out, c[i * 2], c[(i * 2) + 1], c[j * 2], c[(j * 2) + 1])
                i += 1
              end
            end
            out
          end

          def add_edge(out, x0, y0, x1, y1)
            return if (y0 - y1).abs < EPSILON

            out << [x0, y0, x1, y1, y1 > y0 ? 1 : -1]
          end

          # Every y at which the active edge set or their left-to-right order
          # can change: a vertex, or a point where two edges cross.
          def bands(edges)
            ys = []
            edges.each { |e| ys << e[1] << e[3] }
            ys.concat(crossings(edges))
            ys.sort!
            out = [ys[0]]
            ys.each { |y| out << y if (y - out[-1]).abs > EPSILON }
            out
          end

          def crossings(edges)
            out = []
            i = 0
            while i < edges.size - 1
              j = i + 1
              while j < edges.size
                y = crossing_y(edges[i], edges[j])
                out << y if y
                return capped(out) if out.size >= MAX_SPLITS

                j += 1
              end
              i += 1
            end
            out
          end

          def capped(out)
            Log.warn("tess: more than #{MAX_SPLITS} self-crossings; some overlap kept")
            out
          end

          # y where segment a properly crosses segment b, or nil. Proper only:
          # touching at an endpoint is already a band boundary.
          def crossing_y(a, b)
            d1 = side(b, a[0], a[1])
            d2 = side(b, a[2], a[3])
            d3 = side(a, b[0], b[1])
            d4 = side(a, b[2], b[3])
            return nil unless opposite?(d1, d2) && opposite?(d3, d4)

            t = d3 / (d3 - d4)
            b[1] + (t * (b[3] - b[1]))
          end

          def side(edge, px, py)
            ((edge[2] - edge[0]) * (py - edge[1])) - ((edge[3] - edge[1]) * (px - edge[0]))
          end

          def opposite?(a, b)
            (a > 0 && b < 0) || (a < 0 && b > 0)
          end

          # One band. The midline decides what is inside; the band's own top and
          # bottom decide where the trapezoid's corners go, which is what keeps
          # the decomposition exact instead of stepped.
          def band(edges, ya, yb, out)
            return if (yb - ya).abs < EPSILON

            hits = crossers(edges, (ya + yb) * 0.5)
            return if hits.size < 2

            wind = 0
            left = nil
            hits.each do |hit|
              was = wind
              wind += hit[1][4]
              if was.zero? && !wind.zero?
                left = hit[1]
              elsif !was.zero? && wind.zero? && left
                trapezoid(out, left, hit[1], ya, yb)
                left = nil
              end
            end
          end

          def crossers(edges, ym)
            hits = []
            edges.each do |e|
              lo = e[1] < e[3] ? e[1] : e[3]
              next unless ym > lo

              hi = e[1] < e[3] ? e[3] : e[1]
              next unless ym < hi

              hits << [x_at(e, ym), e]
            end
            hits.sort_by! { |h| h[0] }
            hits
          end

          def trapezoid(out, left, right, ya, yb)
            lya = x_at(left, ya)
            rya = x_at(right, ya)
            lyb = x_at(left, yb)
            ryb = x_at(right, yb)
            return if (rya - lya).abs < EPSILON && (ryb - lyb).abs < EPSILON

            out << lya << ya << rya << ya << ryb << yb << lyb << yb
          end

          def x_at(edge, y)
            edge[0] + ((y - edge[1]) * (edge[2] - edge[0]) / (edge[3] - edge[1]))
          end
        end
      end
    end
  end
end

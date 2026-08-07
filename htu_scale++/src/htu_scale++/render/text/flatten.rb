# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # Glyph command list -> closed polygonal contours, flat [x0,y0,x1,y1,...].
      #
      # UNITS ARE THE CALLER'S. Everything in here is scale-free arithmetic: the
      # commands arrive in raw font units and the tolerance must arrive in the
      # same units, so the module never needs to know what a font unit is worth.
      # Render::Text::Cache does the one division by unitsPerEm, after
      # tessellation, and is the only place em space begins.
      #
      # Y points UP, as it does in the asset. Nothing here flips it — the screen
      # flip is a single sign in the renderer's 2x2, applied once per vertex
      # instead of once per cached vertex per frame.
      #
      # Contours come out CLOSED but NOT repeated: the last point is not a copy
      # of the first, because both consumers (the tessellator and the outline
      # stroke) wrap with a modulo and a duplicate vertex would give the ear
      # clipper a zero-area triangle to choke on.
      module Flatten
        # A curve is split until the control point's distance from the chord
        # falls under the tolerance, but never into more than this many pieces.
        # A cap is needed because a hairline-thin tolerance on a nearly-degenerate
        # curve asks for hundreds of segments that are all sub-pixel.
        MAX_STEPS = 24
        # Two vertices closer than this (in the caller's units) are the same
        # vertex. Deliberately far below anything meaningful in font units: this
        # removes EXACT duplicates, which the ear clipper cannot survive, and
        # leaves genuinely short segments alone, because shortening a stem by a
        # unit is a visible change to a letterform.
        EPSILON = 1.0e-7

        class << self
          # @param cmds [Array<Array>] ["M",x,y] / ["L",x,y] / ["Q",x1,y1,x,y] /
          #   ["C",x1,y1,x2,y2,x,y] / ["Z"], as Font#commands returns them
          # @param tol [Float] flattening tolerance in the SAME units as cmds
          # @return [Array<Array<Float>>] one flat coordinate array per contour
          def contours(cmds, tol)
            return [] if cmds.nil? || cmds.empty?

            state = { :out => [], :cur => nil, :x => 0.0, :y => 0.0,
                      :sx => 0.0, :sy => 0.0, :tol => tol.to_f.abs }
            state[:tol] = EPSILON if state[:tol] < EPSILON
            cmds.each { |cmd| step(state, cmd) }
            close(state)
            state[:out].map { |c| dedup(c) }.select { |c| c.size >= 6 }
          end

          # Perpendicular distance of a control point from the chord: a cheap,
          # conservative proxy for how far the curve bows away from a straight
          # line between its endpoints.
          def deviation(x0, y0, cx, cy, x1, y1)
            dx = x1 - x0
            dy = y1 - y0
            len = Math.sqrt((dx * dx) + (dy * dy))
            return Math.sqrt(((cx - x0)**2) + ((cy - y0)**2)) if len < 1.0e-9

            (((cx - x0) * dy) - ((cy - y0) * dx)).abs / len
          end

          def steps(deviation, tol)
            return 1 if deviation <= tol

            n = Math.sqrt(deviation / tol).ceil * 2
            return 2 if n < 2

            n > MAX_STEPS ? MAX_STEPS : n
          end

          # Drop exact repeats, including a closing point that repeats the start.
          def dedup(flat)
            return flat if flat.size < 4

            out = [flat[0], flat[1]]
            i = 2
            while i < flat.size - 1
              out << flat[i] << flat[i + 1] unless same?(flat[i], flat[i + 1], out[-2], out[-1])
              i += 2
            end
            out.pop(2) if out.size >= 6 && same?(out[0], out[1], out[-2], out[-1])
            out
          end

          # A closed contour -> GL_LINES pairs, each segment carrying both of its
          # endpoints so any number of disjoint contours share one draw call.
          #
          # THE canonical implementation, at L1 because the glyph cache is L1 and
          # may not name Render::Prims (L4). Prims#polyline_to_lines delegates
          # here rather than keeping a second copy — see docs/decisions.md D61.
          def loop_lines(flat, closed = true)
            count = flat.size / 2
            return [] if count < 2

            out = []
            last = closed ? count : count - 1
            i = 0
            while i < last
              j = (i + 1) % count
              out << flat[i * 2] << flat[(i * 2) + 1]
              out << flat[j * 2] << flat[(j * 2) + 1]
              i += 1
            end
            out
          end

          private

          def step(state, cmd)
            case cmd[0]
            when 'M' then move(state, cmd)
            when 'L' then line(state, cmd)
            when 'Q' then quad(state, cmd)
            when 'C' then cubic(state, cmd)
            when 'Z' then close(state)
            end
          end

          def move(state, cmd)
            emit(state)
            state[:x] = cmd[1].to_f
            state[:y] = cmd[2].to_f
            state[:sx] = state[:x]
            state[:sy] = state[:y]
            state[:cur] = [state[:x], state[:y]]
          end

          def line(state, cmd)
            return if state[:cur].nil?

            state[:x] = cmd[1].to_f
            state[:y] = cmd[2].to_f
            state[:cur] << state[:x] << state[:y]
          end

          def quad(state, cmd)
            return if state[:cur].nil?

            x0 = state[:x]
            y0 = state[:y]
            x1 = cmd[1].to_f
            y1 = cmd[2].to_f
            x = cmd[3].to_f
            y = cmd[4].to_f
            n = steps(deviation(x0, y0, x1, y1, x, y), state[:tol])
            1.upto(n) do |i|
              t = i.to_f / n
              mt = 1.0 - t
              a = mt * mt
              b = 2.0 * mt * t
              c = t * t
              state[:cur] << (a * x0) + (b * x1) + (c * x) << (a * y0) + (b * y1) + (c * y)
            end
            state[:x] = x
            state[:y] = y
          end

          # TrueType outlines are quadratic-only, so this branch never runs on
          # the shipped asset. It exists so an OTF/CFF font could be substituted
          # without the flattener silently dropping every curve in it.
          def cubic(state, cmd)
            return if state[:cur].nil?

            x0 = state[:x]
            y0 = state[:y]
            x1 = cmd[1].to_f
            y1 = cmd[2].to_f
            x2 = cmd[3].to_f
            y2 = cmd[4].to_f
            x = cmd[5].to_f
            y = cmd[6].to_f
            n = steps([deviation(x0, y0, x1, y1, x, y),
                       deviation(x0, y0, x2, y2, x, y)].max, state[:tol])
            1.upto(n) { |i| cubic_point(state, i.to_f / n, [x0, y0, x1, y1, x2, y2, x, y]) }
            state[:x] = x
            state[:y] = y
          end

          def cubic_point(state, t, p)
            mt = 1.0 - t
            a = mt * mt * mt
            b = 3.0 * mt * mt * t
            c = 3.0 * mt * t * t
            d = t * t * t
            state[:cur] << (a * p[0]) + (b * p[2]) + (c * p[4]) + (d * p[6])
            state[:cur] << (a * p[1]) + (b * p[3]) + (c * p[5]) + (d * p[7])
          end

          def close(state)
            emit(state)
            state[:cur] = nil
            state[:x] = state[:sx]
            state[:y] = state[:sy]
          end

          def emit(state)
            cur = state[:cur]
            state[:out] << cur if cur && cur.size >= 6
          end

          def same?(ax, ay, bx, by)
            (ax - bx).abs <= EPSILON && (ay - by).abs <= EPSILON
          end
        end
      end
    end
  end
end

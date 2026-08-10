# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # The ONLY writer of view.line_width / drawing_color / line_stipple in the
    # whole extension. Memoises pen state so a 50-call frame issues ~12 state
    # changes, and restores defaults on the way out so we never leak stipple
    # into another vendor's overlay.
    class Canvas
      SOLID = ''
      DOTTED = '.'
      DASHED = '-'
      MAX_HALO_W = 8.0

      def initialize(view)
        @view = view
        forget!
      end

      attr_reader :view

      # We cannot know what another overlay left behind, so assume nothing.
      def forget!
        @color = nil
        @width = nil
        @stipple = nil
        @calls = 0
        self
      end

      # Draw calls issued since the last forget!. Diagnostics only — nothing
      # branches on it, because a governor that removes elements to hit a frame
      # budget removes exactly the element the user was reaching for.
      attr_reader :calls

      def restore_defaults!
        @view.line_stipple = SOLID
        @view.line_width = 1.0
        @stipple = SOLID
        @width = 1.0
      rescue StandardError
        nil
      end

      # flat_lp: [x0,y0, x1,y1, ...] consumed as GL_LINES PAIRS.
      def lines(flat_lp, color, width, stipple = SOLID)
        return if flat_lp.nil? || flat_lp.size < 4

        pen(color, width, stipple)
        @calls += 1
        @view.draw2d(GL_LINES, Prims.pack(each_pair(flat_lp)))
        nil
      end

      # THE two-pass halo. Pass 1 is a THICK pass in the halo colour, pass 2 the
      # coloured stroke thinner on top. The ratio comes from Palette.halo_width
      # (3.0 for hairlines, 1.9 above 4 LP) — one source, never a setting.
      #
      # Both passes are batched GL_LINES, so a whole label's outline or all 12
      # silhouette edges cost exactly 2 draw calls regardless of vertex count.
      # Interleaving per shape would let each halo gnaw its neighbour's fill,
      # because draw2d composites in call order with no depth test.
      # `ratio` overrides Palette.halo_width for the callers whose stroke is the
      # subject rather than the outline. The dimension shafts are the only ones
      # (D86): at the global 3.0 the halo was two thirds of the drawn width and
      # the coloured line read as white. Still ONE formula, still not a setting —
      # a caller may narrow its own casing and nothing else.
      def halo_lines(flat_lp, color, width, stipple = SOLID, halo: nil, ratio: nil)
        return if flat_lp.nil? || flat_lp.size < 4

        w = width.to_f
        if halo != false
          hw = [ratio ? w * ratio : Palette.halo_width(w), MAX_HALO_W].min
          lines(flat_lp, halo || Palette.color(:halo, :alpha => 205), hw, stipple)
        end
        lines(flat_lp, color, w, stipple)
        nil
      end

      # flat_lp: 6 Floats per triangle.
      def tris(flat_lp, color)
        return if flat_lp.nil? || flat_lp.size < 6

        pen(color, nil, nil)
        @calls += 1
        @view.draw2d(GL_TRIANGLES, Prims.pack(each_pair(flat_lp)))
        nil
      end

      # flat_lp: 8 Floats per quad.
      def quads(flat_lp, color)
        return if flat_lp.nil? || flat_lp.size < 8

        pen(color, nil, nil)
        @calls += 1
        @view.draw2d(GL_QUADS, Prims.pack(each_pair(flat_lp)))
        nil
      end

      # Unrotated fallback text. Three-way branch, in ONE place, because
      # draw_text's :size is POINTS on Windows and PIXELS on Mac up to SU2024,
      # and draw_text has auto-scaled by UI.scale_factor since SU2017 — so it
      # takes LOGICAL sizes while its ANCHOR follows the draw2d convention.
      def text_fallback(x_lp, y_lp, str, size_lp, color, align = TextAlignCenter)
        ax, ay = Px.out_xy(x_lp, y_lp)
        opts = { :color => color, :align => align,
                 :vertical_align => TextVerticalAlignCenter, :bold => true }
        if Platform::TEXT_PIXEL_SIZE
          opts[:pixel_size] = size_lp.round
        elsif Platform::WINDOWS
          opts[:size] = (size_lp * 0.75).round # px @96dpi -> points
        else
          opts[:size] = size_lp.round
        end
        @calls += 1
        @view.draw_text(Geom::Point3d.new(ax, ay, 0), str, opts)
        true
      rescue StandardError
        false
      end

      private

      def pen(color, width, stipple)
        if color && !color.equal?(@color)
          @view.drawing_color = color
          @color = color
        end
        if width
          w = [Px.out_width(width), 1.0].max # SU2026 clamps; a negative raises
          if @width != w
            @view.line_width = w
            @width = w
          end
        end
        return if stipple.nil? || @stipple == stipple

        @view.line_stipple = stipple
        @stipple = stipple
      end

      def each_pair(flat)
        out = Array.new(flat.size / 2)
        i = 0
        j = 0
        while i < flat.size - 1
          out[j] = [flat[i], flat[i + 1]]
          i += 2
          j += 1
        end
        out
      end
    end
  end
end

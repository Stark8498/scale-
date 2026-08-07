# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # The dwell tooltip — RE-SCOPED, not merely built (D55).
      #
      # docs/PLAN.md §10 flags this file for re-decision at M5, because the pet
      # toolbar's buttons were its only planned surface and that toolbar is gone
      # (D43). The answer is that it earns its keep on exactly one surface and
      # is refused on the others:
      #
      #   DIMENSION LABELS — yes. That a label can be clicked and typed into is
      #   the tool's headline feature and it is completely invisible: the label
      #   looks like an annotation, not a field. One hint, where the user is
      #   already looking, is the whole discoverability mechanism.
      #
      #   HANDLES — no. A handle at the corner of a box, that highlights when
      #   hovered and resizes when dragged, does not need a caption saying so.
      #   A tooltip there is a box that covers the geometry the user is trying
      #   to judge, every time they pass over a corner.
      #
      # So there is no `kind` branch to grow: the builder takes the hovered
      # entry and returns nil for anything that is not a dimension label.
      module Tooltip
        Z = 90

        class << self
          # @param entry [UI2D::HitRegions::Entry, nil] the hovered region
          # @param cursor_lp [Array(Float,Float)]
          # @param viewport [Array(Float,Float)] width, height in LP
          # @return [Hash, nil]
          def build(entry, cursor_lp, viewport)
            return nil if entry.nil? || entry.kind != :dim_label || cursor_lp.nil?

            placement = entry.payload
            return nil if placement.nil?

            text = Text::LengthFormat.sanitize(caption(placement))
            size = Metrics::TOOLTIP_TEXT
            m = Text::Renderer.measure(text, size)
            w = m[:w] + (Metrics::TOOLTIP_PAD_X * 2.0)
            h = m[:asc] + m[:desc] + (Metrics::TOOLTIP_PAD_Y * 2.0)
            x, y = clamp_to_viewport(cursor_lp, w, h, viewport)
            { :text => text, :size => size, :x => x, :y => y, :w => w, :h => h,
              :centre => [x + (w * 0.5), y + (h * 0.5)] }
          end

          # Layer 90 — the last thing painted, so it is never covered by the
          # handles it may overlap.
          def paint(canvas, tooltip)
            return false if tooltip.nil?

            canvas.tris(Prims.rrect_tris(tooltip[:x], tooltip[:y], tooltip[:w], tooltip[:h],
                                         Metrics::TOOLTIP_RADIUS, 4),
                        Palette.color(:tooltip_fill, :alpha => 235))
            canvas.lines(Prims.rrect_outline(tooltip[:x], tooltip[:y], tooltip[:w], tooltip[:h],
                                             Metrics::TOOLTIP_RADIUS, 4),
                         Palette.color(:tooltip_edge, :alpha => 235), 1.0)
            # No halo: the tooltip has its own opaque plate, and a white halo
            # around dark text on a dark plate is a glow, not a separator.
            Text::Renderer.draw(canvas, tooltip[:text], tooltip[:size], tooltip[:centre],
                                [1.0, 0.0], Palette.color(:tooltip_text), :halo => false)
            true
          end

          private

          def caption(placement)
            "#{%w[X Y Z].fetch(placement.axis, '?')} #{placement.label} - click to type"
          end

          # A tooltip that runs off the edge of the viewport is a tooltip the
          # user cannot read, and the bottom-right corner is exactly where a
          # cursor spends its time.
          def clamp_to_viewport(cursor_lp, w, h, viewport)
            margin = Metrics::TOOLTIP_MARGIN
            vw, vh = viewport
            x = cursor_lp[0] + Metrics::TOOLTIP_OFFSET[0]
            y = cursor_lp[1] + Metrics::TOOLTIP_OFFSET[1]
            x = vw - w - margin if vw && (x + w) > (vw - margin)
            # FLIP above the cursor rather than sliding up, or the plate lands
            # under the pointer and hides the label it is describing.
            y = cursor_lp[1] - h - margin if vh && (y + h) > (vh - margin)
            [[x, margin].max, [y, margin].max]
          end
        end
      end
    end
  end
end

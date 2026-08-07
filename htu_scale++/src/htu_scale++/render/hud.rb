# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # THE painter. One method, one layer order, no exceptions.
    #
    # We depend on exactly ONE undocumented property of draw2d: our own calls
    # composite in call order. Everything else is engineered away — no 3D
    # view.draw anywhere, no GL_POINTS, no depth assumptions, no reliance on
    # being above or below another vendor's overlay.
    #
    # THE LAYER ORDER, which is also the hit-region z order (one list, two
    # uses, so what looks clickable is clickable):
    #
    #   10 silhouette
    #   20 handle leaders + anchor dots          (M4)
    #   30 reference-dimension ghosts            (M7)
    #   40 extension lines + shafts + arrowheads (M4)
    #   50 dimension text + active-dimension box (M4/M6)
    #   60 handle cube glyphs, far to near       (M4)
    #   70 snap ticks                            (M5)
    #   90 tooltip                               (M5)
    #
    # 80 was the pet toolbar and is deliberately left as a gap (D43): the
    # numbers are shared with the hit registry, and renumbering a published
    # z-order to close a hole is how two lists quietly stop agreeing.
    #
    # Exactly one drawer per frame: the Tool draws when session.tool_state is
    # :active, the Overlay draws otherwise (including while the tool is
    # :suspended, so the HUD stays continuously visible through an orbit —
    # which is precisely when the user is judging the scale they just applied).
    module Hud
      class << self
        # @param session [#layout, #layout_input, #note_degraded] duck-typed;
        #   Session is L7 and this is L4.
        # @param mode [Symbol] :active | :passive
        # @return [Boolean] whether anything was painted
        def draw(session, view, mode = :active)
          layout = session.layout
          layout.ensure!(view, session.layout_input)
          return false if layout.empty?

          canvas = Canvas.new(view)
          begin
            Perf.measure { paint(canvas, layout, mode) }
          ensure
            # Never leave stipple or a fat line width behind: the next drawer
            # in the frame may be another vendor's overlay, and it has no way
            # to know we were here.
            canvas.restore_defaults!
            report_glyph_health(session)
          end
          true
        end

        private

        def paint(canvas, layout, mode)
          # We cannot know what another overlay left in the pen before us.
          canvas.forget!
          Parts::Silhouette.paint(canvas, layout.silhouette_segments)     # 10
          return if mode == :passive

          Parts::Handles.paint_leaders(canvas, layout.handles)            # 20
          Parts::ReferenceGhosts.paint(canvas, layout.ghosts)             # 30
          Parts::Dimensions.paint_lines(canvas, layout.dims)              # 40
          Parts::Dimensions.paint_text(canvas, layout.dims,               # 50
                                       layout.text_size)
          Parts::Handles.paint(canvas, layout.handles)                    # 60
          Parts::SnapTicks.paint(canvas, layout.snap_segments)            # 70
          Parts::Tooltip.paint(canvas, layout.tooltip)                    # 90
          nil
        end

        # The tessellator cannot tell the session it gave up: Renderer is L2 and
        # Session is L7. This is the frame boundary — the lowest place that
        # holds both — and note_degraded is idempotent, so asking once per frame
        # costs a Hash lookup and logs exactly once.
        def report_glyph_health(session)
          return unless Text::Renderer.degraded?

          session.note_degraded(:glyphs, Text::Renderer.degrade_reason)
        rescue StandardError
          nil
        end
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The HUD when our Tool is not the active tool.
    #
    # EXACTLY ONE DRAWER PER FRAME, decided by an explicit tri-state and not by
    # a heartbeat: the Tool draws when `session.tool_state` is `:active`, this
    # draws otherwise. A suspended Tool receives no `draw` at all, so gating on
    # `:active` alone means the HUD stays continuously visible through every
    # orbit, pan and zoom — which is precisely when the user is judging the
    # scale they just applied (§6.1).
    #
    # `:passive` mode is a real distinction, not a dimmer setting: it paints the
    # silhouette and nothing else. Handles you cannot grab and a dimension you
    # cannot click are furniture, and an overlay that decorates every selected
    # group in the model with 26 cubes is an overlay people switch off.
    #
    # The class is defined only where `Sketchup::Overlay` exists. Overlays
    # arrived in SU2023, which is our floor, but a floor is a claim about what
    # we support rather than a guarantee about what we are loaded into — and an
    # inherit from a missing constant is a load-time failure that would take the
    # whole extension with it.
    if defined?(Sketchup::Overlay)
      class ScaleOverlay < Sketchup::Overlay
        attr_accessor :session

        def initialize(session)
          # call-time: OverlayInstaller is L5, as this is
          super(OverlayInstaller::OVERLAY_ID, PLUGIN_NAME,
                :description => 'Shows the scale silhouette for the selected group')
          @session = session
        end

        # Never raises out of a draw callback, and never repeats a failure: the
        # breaker is the OUTERMOST wrapper so that an exception from Layout or
        # any Parts module is contained at the place it would recur.
        def draw(view)
          return if @session.nil? || @session.tool_state == :active

          @session.breaker.run('hud.passive') { Render::Hud.draw(@session, view, :passive) }
        end

        # Same guarantee as the Tool's: a non-empty box, without camera.eye.
        def getExtents # rubocop:disable Naming/MethodName
          Render::Extents.for(@session, @session && @session.active_view)
        end

        # The overlay has no input of its own. It is a viewer, and everything it
        # shows is a consequence of the selection — which App::ModelBinding
        # already watches. An overlay that handled the mouse would be a second
        # tool competing with whatever tool the user actually chose.
        def to_s
          "#<ScaleOverlay #{overlay_id} enabled=#{enabled? ? 'yes' : 'no'}>"
        rescue StandardError
          '#<ScaleOverlay>'
        end
      end
    end
  end
end

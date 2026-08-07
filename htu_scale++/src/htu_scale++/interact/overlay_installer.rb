# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # Puts exactly one ScaleOverlay on a model and keeps it there.
    #
    # THE ENABLED STATE IS NOT OURS. It lives with the in-memory model, it is
    # shown as a checkbox in SketchUp's own Overlays panel, and there is no
    # callback when the user touches it. So we never assert it: we seed it once,
    # on a FRESH add, from our persisted default, and afterwards we only ever
    # SAMPLE it — at the moments we are guaranteed to be running — and store
    # what we found as the default for the next new model. A user who unchecked
    # us for this model stays unchecked (§6.3).
    module OverlayInstaller
      OVERLAY_ID = 'net.luvina.htuscaleplusplus.scale_overlay'

      class << self
        # Overlays arrived in SU2023, which is also our floor — but a floor is a
        # claim about what we support, not a guarantee about what we are loaded
        # into, and a missing constant here would take the whole extension down
        # at require time rather than costing it one passive HUD.
        def available?
          defined?(Sketchup::Overlay) && defined?(ScaleOverlay) ? true : false
        end

        def find(model)
          return nil unless model.respond_to?(:overlays)

          model.overlays.find { |o| o.overlay_id == OVERLAY_ID && o.is_a?(ScaleOverlay) }
        rescue StandardError => e
          Log.warn("overlay lookup failed: #{e.message}")
          nil
        end

        # @return [ScaleOverlay, nil]
        def ensure(model, session)
          return nil unless available?
          return nil if model.nil? || !model.respond_to?(:overlays)

          existing = find(model)
          if existing
            existing.session = session # re-point after an in-session reload
            return existing
          end
          add(model, session)
        rescue RuntimeError, ArgumentError => e
          Log.warn("overlay install failed: #{e.class}: #{e.message}")
          nil
        end

        def remove(model)
          overlay = find(model)
          return false if overlay.nil?

          safe { model.overlays.remove(overlay) }
          true
        end

        # No callback exists for the Overlays-panel checkbox, so sample the real
        # state at the moments we are guaranteed to run, and persist it as the
        # default for the NEXT new model.
        def sample_enabled(model)
          overlay = find(model)
          return false if overlay.nil?

          Settings.overlay_enabled_default = overlay.enabled? ? true : false
          true
        rescue StandardError
          false
        end

        private

        def add(model, session)
          # A stale overlay from a PREVIOUS class definition matches the id but
          # not the class, and would draw with a dead session every frame. This
          # is a development-reload path, and it is the difference between a
          # reload that works and one that needs SketchUp restarted.
          stale = model.overlays.find { |o| o.overlay_id == OVERLAY_ID }
          safe { model.overlays.remove(stale) } if stale

          overlay = ScaleOverlay.new(session)
          # ORDER IS MANDATORY: enabled= raises RuntimeError on an overlay that
          # has not been added to a model yet.
          model.overlays.add(overlay)
          return nil unless overlay.valid?

          seed(overlay)
          overlay
        end

        def seed(overlay)
          overlay.enabled = Settings.overlay_enabled_default
        rescue RuntimeError => e
          Log.warn("overlay enable failed: #{e.message}")
        end

        def safe
          yield
        rescue StandardError
          nil
        end
      end
    end
  end
end

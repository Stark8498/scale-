# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # Everything the HUD is about to draw, computed once per frame.
    #
    # A PURE FUNCTION of (view, Input). It never names Session, never reads
    # Settings, and never calls view.draw* — which is what makes it Tier-1
    # testable against a recording view, and what keeps the dependency graph
    # acyclic (Session is L7, this is L4; Session builds the Input and owns the
    # Layout instance).
    #
    # It is also the SINGLE source of screen geometry: parts/* read positions
    # off these structs and the hit registry is filled from the same structs in
    # the same pass, so what is drawn and what is clickable cannot drift apart.
    class Layout
      # Populated by Session. Fields arrive as their milestone lands rather
      # than all at once: a field copied here before anything reads it makes
      # its Setting look consumed when it is not, which is precisely the
      # illusion tc_settings_audit exists to catch.
      Input = Struct.new(
        :target, :machine_state, :hover_id, :active_dim, :dragging_handle_id,
        :cursor_lp, :axis_lock, :origin_mode, :show_dimensions,
        :handles_visible, :handle_set, :text_size,
        # No `reference_values`: it existed to feed the ghost ticks and went
        # with them (D104). The numbers still exist — Snapping reads them off
        # Session directly — but nothing DRAWS them, and a field carried here
        # that no part reads is exactly the illusion the note above warns about.
        :tooltips_visible, :epoch,
        keyword_init: true
      )

      # Solver.grip consumes this shape duck-typed (it lives two layers below
      # and may not name it), so the field names here are part of that contract.
      Handle = Struct.new(
        :id, :role, :index, :axes, :uniform, :anchor_def, :opposite_def,
        :anchor_lp, :draw_lp, :radius_lp, :state,
        keyword_init: true
      )

      DimPlacement = Struct.new(
        :axis, :length_in, :label, :a_lp, :b_lp, :ext_a_lp, :ext_b_lp,
        :mid_lp, :dir_lp, :flipped, :text_w, :text_asc, :text_desc,
        # `hovered` is the pointer being ON this number, `active` is the number
        # being armed for typing. Two fields because they are two moments: the
        # first is an offer, the second is a mode (D105).
        :box_quad_lp, :hit_quad_lp, :active, :hovered,
        keyword_init: true
      )

      TIERS = %i[target frame text theme].freeze

      def initialize
        @registry = UI2D::HitRegions.new
        @dirty = TIERS.dup
        @key = nil
        @built = false
        @flip_state = {}
        reset_output!
      end

      # No `widgets` reader: UI2D::Widget existed for the pet toolbar's buttons
      # and went with it (D43). Handles and dimension labels register their own
      # hit regions directly.
      # text_size is published because the paint pass must draw the labels at
      # exactly the size they were MEASURED at. Reading Settings again in Hud
      # would let the two diverge for one frame after a settings change, which
      # is a label that does not fit its own box.
      attr_reader :registry, :handles, :dims, :silhouette_segments, :centroid_lp,
                  :tooltip, :flip_state, :corners_lp, :text_size, :axes

      # @return [Boolean] whether this call actually rebuilt
      def ensure!(view, input)
        key = frame_key(view, input)
        return false if @built && @dirty.empty? && key == @key

        rebuild!(view, input)
        @key = key
        @dirty = []
        @built = true
        true
      rescue StandardError => e
        # A layout failure must not leave last frame's geometry on screen
        # pretending to be current — the handles would be clickable in the
        # wrong places. Empty out and let the breaker count the failure.
        Log.exception('Layout.ensure!', e)
        reset_output!
        @built = false
        raise
      end

      def invalidate!(*tiers)
        tiers = TIERS if tiers.empty?
        tiers.each { |tier| @dirty << tier unless @dirty.include?(tier) }
        self
      end

      def dirty?
        !@dirty.empty?
      end

      def dirty_tiers
        @dirty.dup
      end

      def empty?
        @silhouette_segments.empty? && @handles.empty? && @dims.empty?
      end

      private

      def reset_output!
        @handles = []
        @dims = []
        @tooltip = nil
        @silhouette_segments = []
        @axes = []
        @corners_lp = []
        @centroid_lp = nil
        @text_size = Metrics::TEXT_SIZE['medium']
        @registry.clear!
      end

      def rebuild!(view, input)
        reset_output!
        target = input.target
        return if target.nil? || !target.valid?

        @text_size = input.text_size || Metrics::TEXT_SIZE['medium']
        projector = Projector.new(view, target.to_world)
        silhouette = Parts::Silhouette.build(target.box, projector)
        @corners_lp = silhouette[:corners_lp]
        @silhouette_segments = silhouette[:segments]
        @centroid_lp = silhouette[:centroid_lp]

        if input.handles_visible
          @handles = Parts::Handles.build(target, input, projector, @registry)
          # Tied to the handles, not drawn unconditionally: the triad's job is to
          # say which handle drives which axis, and it points at the positive
          # face handle to say it. With the handles off it is decoration on an
          # outline the user asked to be bare.
          @axes = Parts::Axes.build(target.box, projector, @handles, input.axis_lock)
        end
        if input.show_dimensions
          @dims = Parts::Dimensions.build(target, input, projector, @flip_state, @centroid_lp,
                                          Parts::Handles.fan_lp(@handles))
          # M5 lifts D45: the VCB now exists, so a click on a label means
          # something and the label becomes a hit region. z 50 — under the
          # handles, which sit at 60 and must win an overlap, because a
          # mis-grabbed handle resizes the object and a mis-grabbed label only
          # arms a caret.
          @dims.each do |d|
            @registry.quad(:kind => :dim_label, :id => :"dim#{d.axis}", :payload => d,
                           :z => Parts::Dimensions::TEXT_Z, :pts => d.hit_quad_lp)
          end
        end
        @tooltip = build_tooltip(view, input)
        nil
      end

      # `aiming?` lived here to decide when the ghost ticks came out (D75). The
      # ticks are gone (D104) and it went with them: the two moments it named
      # are still the two moments a nearby size matters, but they matter to the
      # SNAP now, and the snap asks Session, not a frame.

      # The tooltip is built LAST, from the registry the rest of this pass has
      # just filled, so it describes what is actually there rather than what was
      # there last frame.
      def build_tooltip(view, input)
        return nil unless input.tooltips_visible

        Parts::Tooltip.build(@registry.find(input.hover_id), input.cursor_lp, Px.vp(view))
      end

      # What must change for the frame to be stale. The camera is in here
      # because orbiting changes every projected position without changing a
      # single thing about the model or our own state.
      def frame_key(view, input)
        target = input.target
        [input.epoch,
         # The lock decides WHICH handles exist (D94), so a frame that changed
         # it must rebuild even when nothing else moved.
         input.axis_lock,
         target && target.entity_id,
         target && target.xform_key,
         camera_key(view),
         viewport_key(view)]
      end

      def camera_key(view)
        camera = view.camera
        [camera.eye.to_a, camera.target.to_a, camera.up.to_a,
         camera.fov, camera.perspective?]
      rescue StandardError
        # Unknown camera: return something that never compares equal, so the
        # failure mode is "rebuilds every frame" rather than "never updates".
        Perf.now
      end

      def viewport_key(view)
        Px.vp(view)
      rescue StandardError
        nil
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Feature #15: resize the target to its parent's box.
    #
    # THE FRAME, which is the only subtle thing here. `entity.parent` is the
    # ComponentDefinition that CONTAINS the target, and `entity.transformation`
    # maps the target's own DEF space into exactly that definition's space. So
    # the parent's box and the target's placement are already expressed in one
    # frame, and the whole feature is a division. No world transform is built,
    # no `instance.bounds` is read (it is axis-aligned to the parent and would
    # over-report for anything rotated), and the frame-error class D19 exists to
    # eliminate never gets a chance to appear.
    #
    # A top-level object has no enclosing box — `entity.parent` is the Model —
    # and is refused with a sentence rather than silently scaled to the model's
    # extents, which would be a spectacular and unrecoverable surprise.
    #
    # WHAT THIS DOES NOT DO: move anything. The object scales about its own
    # centre and stays where it is. Positioning it inside the parent is a
    # translation, and a command called "scale to parent" that also moved the
    # user's geometry would be two operations wearing one name.
    module ParentFit
      MODES = %w[stretch fit fill].freeze
      AXIS_SETS = {
        'xyz' => [0, 1, 2],
        'xy' => [0, 1],
        'x' => [0],
        'y' => [1],
        'z' => [2]
      }.freeze

      REASONS = {
        :no_target => 'Select one group or component first.',
        :top_level => 'This object is not inside a group or component, so there is ' \
                      'no parent to scale it to.',
        :empty_parent => 'The parent has no size to scale to.',
        :degenerate => 'This object is flat on the axis being scaled.',
        :no_change => 'It already fits.'
      }.freeze

      class << self
        # @return [Array<Float>, nil] the three factors, or nil when refused
        def factors(target, mode = Settings.parent_fit_mode, axes = Settings.parent_fit_axes)
          @reason = nil
          parent_spans = parent_spans_of(target)
          return nil if parent_spans.nil?

          own = own_spans(target)
          selected = AXIS_SETS.fetch(axes.to_s, AXIS_SETS['xyz'])
          ratios = ratios_for(parent_spans, own, selected)
          return nil if ratios.nil?

          out = [1.0, 1.0, 1.0]
          if mode.to_s == 'stretch'
            selected.each { |i| out[i] = ratios[i] }
          else
            k = mode.to_s == 'fill' ? ratios.values.max : ratios.values.min
            selected.each { |out_i| out[out_i] = k }
          end
          out
        end

        # Why the last call returned nil. One string, already a sentence,
        # already addressed to the user — there is no error code to translate
        # at the call site and therefore no chance of a call site inventing its
        # own wording.
        attr_reader :reason

        # The target's spans expressed in the PARENT's units: its own DEF span
        # along each axis, times the length of that column of its
        # transformation. Element 15 carries a uniform scale (see Target) and
        # is divided out.
        def own_spans(target)
          matrix = target.entity.transformation.to_a
          w = matrix[15].to_f
          w = 1.0 if w.abs < 1.0e-12
          spans = target.box.spans_def
          [0, 1, 2].map do |i|
            base = i * 4
            column = Math.sqrt((matrix[base]**2) + (matrix[base + 1]**2) + (matrix[base + 2]**2))
            (spans[i] * column / w).abs
          end
        end

        # @return [Array<Float>, nil] the parent definition's spans, or nil with
        #   #reason set
        def parent_spans_of(target)
          if target.nil? || !target.valid?
            @reason = REASONS[:no_target]
            return nil
          end

          # definition.bounds, never instance.bounds — the grep gate in
          # `rake verify` enforces the spelling and D19 explains the why.
          definition = parent_definition(target)
          if definition.nil?
            @reason = REASONS[:top_level]
            return nil
          end

          box = Geo::OrientedBox.new(definition.bounds)
          if box.empty?
            @reason = REASONS[:empty_parent]
            return nil
          end

          box.spans_def
        end

        # @return [Sketchup::ComponentDefinition, nil] nil at the top level
        def parent_definition(target)
          parent = target.entity.parent
          return nil if parent.nil?
          return nil unless parent.respond_to?(:bounds)
          return nil if parent.is_a?(Sketchup::Model)

          parent
        rescue StandardError => e
          Log.exception('ParentFit.parent_definition', e)
          nil
        end

        # The whole command: resolve, plan, apply, in ONE operation.
        #
        # @return [Boolean] whether anything was applied
        def apply(target, handle_free_grip)
          f = factors(target)
          return false if f.nil?

          if f.all? { |v| (v - 1.0).abs < 1.0e-9 }
            @reason = REASONS[:no_change]
            return false
          end

          plan = Solver.clamp(
            Solver.build(handle_free_grip, target.box, target.axis_lens, f),
            target.box, target.axis_lens
          )
          Applier.transaction(target.model, "#{PLUGIN_NAME} Scale to Parent") do
            target.refresh_t0!
            Baseline.remember(target.entity, target.t0)
            target.entity.transformation = Applier.compose(target, plan)
            true
          end
        end

        # The grip a command uses when there is no handle under the cursor:
        # every axis, fixed at the box centre, so the object grows evenly in
        # place rather than off one corner.
        def centre_grip(target)
          centre = target.box.center_a
          {
            :anchor_def => centre.dup, :opposite_def => centre.dup,
            :fixed_def => centre.dup, :ref_def => centre.dup,
            :signs => [1.0, 1.0, 1.0], :axes => [0, 1, 2], :uniform => false
          }
        end

        private

        # @return [Hash{Integer=>Float}, nil]
        def ratios_for(parent_spans, own, selected)
          out = {}
          selected.each do |i|
            if own[i].abs < 1.0e-9
              @reason = REASONS[:degenerate]
              return nil
            end

            out[i] = parent_spans[i].abs / own[i]
          end
          out
        end
      end
    end
  end
end

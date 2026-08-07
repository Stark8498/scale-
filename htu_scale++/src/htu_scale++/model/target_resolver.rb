# frozen_string_literal: true

module HtuScalePlusPlus
  # Namespace for everything that reads or writes the SketchUp model.
  module Model
    # Selection -> Target, or nil plus a reason the user can act on.
    #
    # v1 scales EXACTLY ONE Group or ComponentInstance. Multi-target scaling
    # needs a shared world frame while the targets may sit under different
    # parents — which is precisely the frame-error class that solving in DEF
    # space eliminates (D19). Widening this later is a solver change, not a
    # resolver change, so the restriction is expressed here and only here.
    #
    # `reason` is deliberately a sentence for Sketchup.status_text, not an error
    # code: "nothing happened" with no explanation is the single most common
    # complaint about viewport tools.
    module TargetResolver
      REASONS = {
        :empty => 'HtuScalePlusPlus: select one group or component to scale.',
        :multiple => 'HtuScalePlusPlus: select exactly one group or component ' \
                     '(this version scales one at a time).',
        :unsupported => 'HtuScalePlusPlus: only groups and components can be scaled — ' \
                        'group the geometry first.',
        :locked => 'HtuScalePlusPlus: that object is locked. Unlock it to scale it.',
        :empty_definition => 'HtuScalePlusPlus: that group is empty — nothing to scale.'
      }.freeze

      class << self
        attr_reader :reason

        # @return [Model::Target, nil]
        def from_selection(model)
          @reason = nil
          return refuse(:empty) if model.nil?

          selection = model.selection
          return refuse(:empty) if selection.nil? || selection.empty?
          return refuse(:multiple) if selection.size > 1

          from_entity(selection.first, model)
        rescue StandardError => e
          Log.exception('TargetResolver.from_selection', e)
          refuse(:empty)
        end

        def from_entity(entity, model)
          @reason = nil
          return refuse(:unsupported) unless supported?(entity)
          return refuse(:locked) if locked?(entity)

          target = Target.new(entity, model)
          # An empty definition has no box, so there is nothing to draw, nothing
          # to grab and no length to type into. Refuse it here rather than
          # letting every downstream part guard against a zero span.
          return refuse(:empty_definition) if target.box.spans_def.all? { |s| s.abs < 1.0e-9 }

          target
        rescue StandardError => e
          Log.exception('TargetResolver.from_entity', e)
          refuse(:unsupported)
        end

        def supported?(entity)
          return false if entity.nil?

          entity.is_a?(Sketchup::Group) || entity.is_a?(Sketchup::ComponentInstance)
        end

        private

        def locked?(entity)
          entity.respond_to?(:locked?) && entity.locked?
        rescue StandardError
          false
        end

        def refuse(code)
          @reason = REASONS[code]
          nil
        end
      end
    end
  end
end

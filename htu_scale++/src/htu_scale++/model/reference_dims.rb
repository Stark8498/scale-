# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Feature #12 — the sizes of the things AROUND the target.
    #
    # SCOPE, deliberately small: siblings in the target's immediate context and
    # nothing else. Not the whole model, not recursively into definitions, and
    # no user-facing scope enum. A scope control would be a setting nobody can
    # predict the cost of, and "every group in the model" on a real file is
    # tens of thousands of definition lookups inside a draw callback.
    #
    # Two consumers, one computation: the snap candidates (`Snapping`) and the
    # dialog's Referenced list. Computing it twice would be two chances to
    # disagree about what "nearby" means.
    #
    # There was a third until D104 — the ghost ticks drawn on the dimension
    # shafts. The measurement survived the marks: this is now a feature the user
    # FEELS rather than sees, in a drag that stops on a neighbour's size.
    #
    # LAZY AND CAPPED. Nothing here runs per frame — `Session` memoises the rows
    # on its epoch, exactly as it does the snap grid, and `App::ModelBinding`
    # marks them dirty rather than rescanning. Within one scan there are two
    # limits and they are both real: `REF_DIM_CAP` rows, and `REF_DIM_BUDGET_S`
    # of wall clock. The budget is what protects a model whose active context
    # holds five thousand siblings, which no cap on the OUTPUT can catch,
    # because the cost is in the scanning.
    module ReferenceDims
      Row = Struct.new(:axis, :inches, :label, :source_id, :source_name,
                       :keyword_init => true)

      # Two lengths this close are the same length. A hair under SketchUp's own
      # 1e-3" tolerance, so we never claim two edges differ when the modeller
      # cannot make them differ.
      SAME_LENGTH = 1.0e-4

      class << self
        def enabled?
          Settings.reference_dims_enabled
        rescue StandardError
          false
        end

        # @param target [Model::Target]
        # @return [Array<Row>] empty when disabled, when there is no target, or
        #   when the target has no siblings — never nil
        def rows(target)
          return [] unless enabled?
          return [] if target.nil? || !target.valid?

          scan(target, siblings(target))
        rescue StandardError => e
          Log.exception('ReferenceDims.rows', e)
          []
        end

        # Snap candidates: just the numbers, unique and sorted, with the axis
        # thrown away. A 1200 mm sibling is a 1200 mm target to snap to whether
        # it measured 1200 across or 1200 up — the user is matching a SIZE.
        def values(rows)
          return [] if rows.nil? || rows.empty?

          out = []
          rows.map(&:inches).sort.each do |v|
            out << v if out.empty? || (v - out[-1]).abs > SAME_LENGTH
          end
          out
        end

        # The entities that count as "around" the target: everything in the same
        # collection, minus the target itself.
        def siblings(target)
          parent = context_of(target)
          return [] if parent.nil?

          parent.reject { |e| same_entity?(e, target) }
        rescue StandardError => e
          Log.warn("ReferenceDims.siblings: #{e.class}: #{e.message}")
          []
        end

        def describe(rows)
          return 'reference dimensions off' unless enabled?
          return 'no reference dimensions nearby' if rows.nil? || rows.empty?

          "#{rows.size} reference dimension#{rows.size == 1 ? '' : 's'}"
        end

        private

        # The collection the target LIVES in, which is not `model.entities` when
        # a group is open for editing — and nested scaling is exactly when this
        # feature earns its keep, so getting that wrong would switch it off
        # precisely where it matters.
        def context_of(target)
          entity = target.entity
          parent = entity.respond_to?(:parent) ? entity.parent : nil
          return parent.entities if parent.respond_to?(:entities)

          model = target.model
          model && model.active_entities
        rescue StandardError
          nil
        end

        def same_entity?(entity, target)
          entity.equal?(target.entity) || entity_id(entity) == target.entity_id
        rescue StandardError
          false
        end

        def entity_id(entity)
          entity.respond_to?(:entityID) ? entity.entityID : nil
        rescue StandardError
          nil
        end

        # One pass, stopping on whichever limit arrives first. Rows come out in
        # scan order rather than sorted: `values` sorts what it needs, and the
        # dialog wants to show them grouped by the object they came from.
        def scan(target, entities)
          out = []
          deadline = Platform.now + Metrics::REF_DIM_BUDGET_S
          seen = {}
          entities.each do |entity|
            break if out.size >= Metrics::REF_DIM_CAP
            break if Platform.now > deadline

            collect(entity, target, seen, out)
          end
          out
        end

        # The cap is checked HERE as well as per entity, because one entity
        # yields up to three rows and a per-entity check alone overshoots by two.
        # A cap that is nearly right is a cap nobody can assert.
        def collect(entity, target, seen, out)
          return unless TargetResolver.supported?(entity)

          sibling = Target.new(entity, target.model)
          name = sibling.name
          id = sibling.entity_id
          sibling.live_lengths.each_with_index do |inches, axis|
            break if out.size >= Metrics::REF_DIM_CAP
            next unless usable?(inches)

            key = [axis, (inches / SAME_LENGTH).round]
            next if seen.key?(key)

            seen[key] = true
            out << Row.new(:axis => axis, :inches => inches, :label => Units.format(inches),
                           :source_id => id, :source_name => name)
          end
        rescue StandardError
          # One unreadable sibling — a broken definition, a proxy that raises on
          # #definition — must not cost the user the other hundred.
          nil
        end

        def usable?(inches)
          inches.is_a?(Numeric) && inches.finite? && inches > Metrics::MIN_EXTENT_IN
        end
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Feature #16 (Reset). Remembers the transformation an entity had BEFORE the
    # first HtuScalePlusPlus gesture, so Reset can put it back exactly.
    #
    # WHEN the baseline is captured is the whole design, and getting it wrong is
    # unrecoverable because the value persists in the .skp:
    #
    #   * Captured at commit time it records the ALREADY-SCALED matrix, so Reset
    #     is a no-op that looks like it worked.
    #   * Captured on every gesture it records the previous gesture's result, so
    #     Reset undoes one step instead of all of them.
    #
    # So: first-write-wins, from the CACHED PRE-DRAG t0, at begin_gesture.
    #
    # Storage is an attribute dictionary on the ENTITY, which for a
    # ComponentInstance is per-instance — so two instances of one definition
    # keep separate baselines and no make_unique is ever needed. (This
    # extension never touches definition.entities at all.)
    module Baseline
      DICT = 'HtuScalePlusPlus'
      KEY_TF = 'tf0'
      KEY_VERSION = 'tf0_v'
      VERSION = 1

      class << self
        # First write wins. A second call on an entity that already has a
        # baseline is a deliberate no-op, not an update.
        def remember(entity, transformation)
          return false unless entity && transformation
          return false if exist?(entity)

          values = transformation.to_a.map(&:to_f)
          entity.set_attribute(DICT, KEY_TF, values)
          entity.set_attribute(DICT, KEY_VERSION, VERSION)
          memo[key_for(entity)] = values
          true
        rescue StandardError => e
          Log.exception('Baseline.remember', e)
          false
        end

        # @return [Geom::Transformation, nil]
        def read(entity)
          values = raw(entity)
          return nil if values.nil?

          Geom::Transformation.new(values)
        rescue StandardError => e
          Log.exception('Baseline.read', e)
          nil
        end

        def exist?(entity)
          !raw(entity).nil?
        end

        def forget(entity)
          return false unless entity

          memo.delete(key_for(entity))
          entity.delete_attribute(DICT, KEY_TF)
          entity.delete_attribute(DICT, KEY_VERSION)
          true
        rescue StandardError => e
          Log.exception('Baseline.forget', e)
          false
        end

        # Per-session read-through memo. Attribute reads are not free and the
        # command-validation path asks `exist?` on every UI refresh.
        def clear_memo!
          @memo = {}
          self
        end

        private

        def memo
          @memo ||= {}
        end

        def key_for(entity)
          entity.entityID
        end

        def raw(entity)
          return nil unless entity

          key = key_for(entity)
          return memo[key] if memo.key?(key)

          values = entity.get_attribute(DICT, KEY_TF, nil)
          # A 16-element numeric array or nothing. Anything else is a foreign
          # write or a corrupted file, and is treated as absent rather than fed
          # to Geom::Transformation, which would raise inside a draw callback.
          values = nil unless values.is_a?(Array) && values.size == 16 &&
                              values.all? { |v| v.is_a?(Numeric) }
          memo[key] = values
        rescue StandardError => e
          Log.exception('Baseline.raw', e)
          nil
        end
      end
    end
  end
end

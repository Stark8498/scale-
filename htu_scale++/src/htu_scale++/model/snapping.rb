# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Feature #14. THE sole owner of the snapping maths AND of the tick
    # positions the renderer draws.
    #
    # One owner because the two halves have to agree exactly: a tick drawn at
    # 1200 mm that the drag then snaps to 1199.9 mm is worse than no tick at
    # all — the user aims at the mark and the number disagrees with the mark.
    # `Parts::SnapTicks` converts what this module returns into pixels and does
    # no arithmetic of its own.
    #
    # THE `0.0` SENTINEL. `Settings.snap_increment` of 0.0 does not mean "snap
    # to nothing"; it means "derive the increment from the model's own unit
    # settings", which is the default because a joiner working in millimetres
    # and a joiner working in sixteenths want different grids and neither
    # should have to say so. The sentinel is resolved HERE and nowhere else.
    module Snapping
      # model.options['UnitsOptions']['LengthUnit'] codes.
      INCHES = 0
      FEET = 1
      MILLIMETRES = 2
      CENTIMETRES = 3
      METRES = 4

      MM = 1.0 / 25.4

      # Derived increments, in inches.
      #
      # Imperial gets a sixteenth: it is the smallest division on a tape and
      # the unit joinery is actually specified in. Metric gets a millimetre,
      # including for centimetres — a centimetre grid is far too coarse to
      # snap furniture to. Metres get 10 mm, because a model measured in metres
      # is a building and a millimetre grid there is 25 000 ticks per wall.
      DERIVED = {
        INCHES => 1.0 / 16.0,
        FEET => 1.0 / 16.0,
        MILLIMETRES => MM,
        CENTIMETRES => MM,
        METRES => 10.0 * MM
      }.freeze

      FALLBACK = 1.0 / 16.0

      # Below this the ticks are closer together than the eye can separate and
      # the batch is thousands of segments for a grey smear. Checked in LP, so
      # it is a zoom question, not a model-size one.
      MIN_TICK_SPACING_PX = 4.0
      TICK_CAP = 400

      class << self
        def enabled?
          Settings.snap_enabled
        end

        # @param model [Sketchup::Model]
        # @return [Float] inches, always > 0
        def increment(model)
          stored = Settings.snap_increment.to_f
          return stored if stored.positive?

          DERIVED.fetch(length_unit(model), FALLBACK)
        end

        # Nearest multiple, sign preserved. A negative length is a mirrored
        # axis, which is a legitimate state (D22) and must not snap to zero
        # from the wrong side.
        #
        # @return [Float] inches
        def snap(value, step)
          v = value.to_f
          s = step.to_f
          return v unless v.finite? && s.positive?

          (v / s).round * s
        end

        # @param session [#model, #reference_values] duck-typed; Session is L7
        #   and this is L3
        def apply(inches, session)
          return inches.to_f unless enabled?

          grid = snap(inches, increment(session.model))
          nearest_reference(inches, session, grid)
        end

        # A NEARBY OBJECT'S SIZE BEATS THE GRID, when it is closer.
        #
        # Both are candidates and the nearer one wins. The grid is a guess about
        # what round number the user wants; a sibling's size is a fact about
        # what they are matching, and matching is the whole reason feature #12
        # exists. Ties go to the grid, because a grid tick is where the user
        # would have landed anyway and switching the answer on a coin flip is
        # what makes snapping feel unpredictable.
        def reference_candidates(session)
          return [] unless Settings.snap_to_reference
          return [] unless session.respond_to?(:reference_values)

          session.reference_values
        rescue StandardError
          []
        end

        # The increment grid along one axis, as world inches measured from the
        # dimension's own start.
        #
        # Deliberately NOT a function of the drag: a ruler's ticks do not move
        # when you pick something up. They show the granularity the axis will
        # snap to, which is information the user needs BEFORE deciding whether
        # to switch snapping off.
        #
        # @return [Array<Float>] ascending, always starting at 0.0, capped
        def ticks(axis, session)
          return [] unless enabled?

          target = session.target
          return [] if target.nil?

          span = target.live_length(axis).abs
          step = increment(session.model)
          return [] unless span.finite? && span.positive? && step.positive?

          count = (span / step).floor
          return [] if count.zero?
          return [] if count > TICK_CAP

          (0..count).map { |i| i * step }
        end

        # All three axes at once, which is what Session#layout_input needs.
        # nil — not an empty hash — when snapping is off, so the renderer can
        # tell "no ticks" from "snapping is not on".
        def tick_table(session)
          return nil unless enabled?

          [0, 1, 2].each_with_object({}) { |axis, out| out[axis] = ticks(axis, session) }
        end

        def describe(model)
          "#{Settings.snap_enabled ? 'on' : 'off'} @ #{Units.format(increment(model))}"
        end

        private

        # Only inside the grid's own reach. A reference 400 mm away is not
        # something the user is aiming at — it is just the nearest number in a
        # list — and pulling the drag to it would feel like the tool fighting
        # back. Half a grid step is exactly the distance at which the grid would
        # have claimed the value anyway.
        def nearest_reference(inches, session, grid)
          values = reference_candidates(session)
          return grid if values.empty?

          value = inches.to_f
          reach = increment(session.model) * 0.5
          best = values.min_by { |v| (v - value).abs }
          return grid if best.nil? || (best - value).abs > reach
          return grid if (best - value).abs >= (grid - value).abs

          best
        end

        # Unreadable options are not an error worth surfacing: every model has
        # them, and a fallback of one sixteenth is a defensible grid anywhere.
        def length_unit(model)
          options = model.options['UnitsOptions']
          value = options && options['LengthUnit']
          value.nil? ? -1 : value.to_i
        rescue StandardError => e
          Log.exception('Snapping.length_unit', e)
          -1
        end
      end
    end
  end
end

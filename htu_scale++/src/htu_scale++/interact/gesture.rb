# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # One live drag, from mouse-down to commit.
    #
    # Everything that must be FROZEN at mouse-down is captured here and never
    # recomputed: the projector (built from the pre-gesture world matrix), the
    # per-axis screen directions, and the gains. Recomputing them per frame
    # would feed the solver a sensitivity derived from the object's CURRENT
    # size, so the object would accelerate as it grew and stall as it shrank —
    # a drag that fights the hand holding it.
    #
    # What is NOT frozen is the mode. Pressing Shift or Ctrl mid-drag re-derives
    # the grip and the gains from the SAME mouse-down state, so switching to
    # centre-origin halfway through behaves as though it had been centre-origin
    # all along, rather than jumping by whatever the object had already moved.
    #
    # The session is never named: L5 may not reach L7. The target, the handle
    # and the view are passed in.
    class Gesture
      OPERATION = "#{PLUGIN_NAME} Scale"

      attr_reader :target, :handle, :plan, :axis_lock, :origin_mode

      def initialize(target, handle, view)
        @target = target
        @handle = handle
        @view = view
        @box = target.box
        @open = false
        @plan = nil
        @start_lp = [0.0, 0.0]
      end

      def open?
        @open
      end

      # @return [Boolean] false when the operation could not be opened, in which
      #   case NOTHING has been started and the caller must not call #update.
      def begin!(cursor_lp, axis_lock, origin_mode)
        return false if @open

        @start_lp = [cursor_lp[0].to_f, cursor_lp[1].to_f]
        @axis_lock = axis_lock
        @origin_mode = origin_mode
        Model::Applier.begin_gesture(@target, OPERATION)
        @open = true
        # AFTER begin_gesture, which calls refresh_t0! — the projector has to
        # see the same pre-drag matrix the solver's gains are measured against.
        @projector = Render::Projector.new(@view, @target.to_world0)
        @axis_lens = @target.axis_lens
        # Frozen at mouse-down like everything else: resolving the increment
        # per frame would let a settings change mid-drag move the grid under
        # the hand that is already aiming at it.
        @increment = Model::Snapping.enabled? ? Model::Snapping.increment(@target.model) : nil
        rebuild_grip!
        true
      rescue StandardError => e
        Log.exception('Gesture.begin!', e)
        @open = false
        false
      end

      # Shift / Ctrl / Alt changed mid-drag.
      # @return [Boolean] whether anything actually changed
      def modes=(pair)
        lock, origin = pair
        return false if lock == @axis_lock && origin == @origin_mode

        @axis_lock = lock
        @origin_mode = origin
        rebuild_grip! if @open
        true
      end

      # @return [Model::Solver::Plan, nil]
      def update(cursor_lp)
        return nil unless @open

        du = [cursor_lp[0].to_f - @start_lp[0], cursor_lp[1].to_f - @start_lp[1]]
        @plan = snapped(Model::Solver.plan_from_drag(@grip, @box, @axis_lens, @gains, @dirs, du))
        Model::Applier.update_gesture(@target, @plan)
        @plan
      rescue StandardError => e
        Log.exception('Gesture.update', e)
        nil
      end

      # Feature #14 applied to a live drag.
      #
      # Snapping runs on the LENGTHS the free drag produced and the plan is
      # then rebuilt from them, rather than rounding the factors: a factor
      # rounded to a nice number does not give a nice length unless the object
      # started at one, which is exactly the case the user is trying to fix.
      #
      # For a uniform drag only ONE axis is snapped — the same one
      # Solver.uniform_driver chose to track the cursor with. Snapping all
      # three independently would break the uniformity the user asked for.
      def snapped(plan)
        return plan if @increment.nil? || @increment <= 0.0

        wanted = [nil, nil, nil]
        driving_axes.each do |i|
          wanted[i] = Model::Snapping.snap(plan.lengths[i], @increment)
        end
        Model::Solver.plan_from_lengths(@grip, @box, @axis_lens, wanted)
      end

      def driving_axes
        return [Model::Solver.uniform_driver(@grip, @gains)] if @grip[:uniform]

        @grip[:axes]
      end

      def commit!
        return false unless @open

        @open = false
        Model::Applier.end_gesture
      end

      def cancel!
        return false unless @open

        @open = false
        Model::Applier.cancel_gesture
      end

      # The operation is already gone (an external undo landed). Aborting one
      # that no longer exists raises, so this only forgets.
      def forget!
        @open = false
        Model::Applier.forget_gesture
      end

      # The lengths the object would have if the drag ended now. Drives the
      # status line; the dimension labels read the live matrix instead, because
      # by the time they draw the transformation has already been written.
      def lengths
        @plan ? @plan.lengths : @target.lengths
      end

      def to_s
        "#<Gesture #{@handle && @handle.id} lock=#{@axis_lock} origin=#{@origin_mode}>"
      end

      private

      def rebuild_grip!
        @grip = Model::Solver.grip(@handle, @axis_lock, @origin_mode, @box)
        @dirs = axis_dirs(@grip[:signs])
        fixed = @projector.to_lp(@grip[:fixed_def])
        ref = @projector.to_lp(@grip[:ref_def])
        @gains = if fixed.nil? || ref.nil?
                   # Neither endpoint projected: there is no measurable span, so
                   # every axis falls to the floor gain and the drag stays slow
                   # but usable rather than becoming a divide-by-nothing.
                   floor_gains
                 else
                   Model::Solver.gains(fixed, ref, @dirs)
                 end
      end

      def floor_gains
        [0, 1, 2].each_with_object({}) { |i, h| h[i] = Metrics::MIN_SPAN_PX }
      end

      # Unit SCREEN direction of each DEF axis, signed so that dragging AWAY
      # from the body always grows the object no matter which corner was
      # grabbed.
      #
      # Measured across the box's own extent rather than from an epsilon step,
      # so it is exact under perspective and needs no tolerance. A flat axis has
      # no extent to measure, so it borrows a 1" step — the direction is still
      # right, and the gain floor takes care of the rest.
      def axis_dirs(signs)
        centre = @box.center_a
        spans = @box.spans_def
        out = {}
        [0, 1, 2].each do |i|
          half = spans[i].abs * 0.5
          half = 1.0 if half < 1.0e-9
          lo = centre.dup
          hi = centre.dup
          lo[i] -= half
          hi[i] += half
          out[i] = signed_dir(@projector.to_lp(lo), @projector.to_lp(hi), signs[i])
        end
        out
      end

      # An unprojectable axis yields [0, 0], which makes its factor exactly 1.0
      # in Solver#factor_for — the axis freezes rather than jumping.
      def signed_dir(a, b, sign)
        return [0.0, 0.0] if a.nil? || b.nil?

        ux, uy = Geo::Vec2.norm(b[0] - a[0], b[1] - a[1])
        s = sign.to_f.zero? ? 1.0 : sign.to_f
        [ux * s, uy * s]
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Pure Floats in, pure Floats out. No Geom types, no SketchUp calls.
    #
    # 100% Tier-1 testable, which is the whole reason a hand-rolled matrix
    # library was cut from the design: such a library can only prove it agrees
    # with itself, while the one bug class that actually matters — wrong
    # multiplication side, wrong fixed point — lives in the three lines of
    # composition in Applier.compose, and is provable with hand-computed corner
    # coordinates and no SketchUp at all. That proof is tc_solver.rb.
    #
    # THE SENSITIVITY FORMULA, one line, all three origin modes and all four
    # axis locks:
    #
    #     f_i = 1 + (dcursor_lp . d_i) / g_i
    #
    #   d_i  unit SCREEN direction of DEF axis i, signed outward at the grabbed
    #        handle
    #   g_i  LP distance from the mode's fixed point to the grabbed anchor along
    #        d_i, floored at Metrics::MIN_SPAN_PX
    #
    # The per-mode k factor falls out of g_i automatically: 'opposite' measures
    # the full projected span, 'center' measures half of it (so the factor
    # doubles, correctly), and 'handle' measures from the grabbed corner to the
    # opposite one with d still pointing outward at the grab. No branch in the
    # arithmetic.
    #
    # Gain is derived from SCREEN travel, never from model span. `f = 1 +
    # du_model/span_model` produces factors in the hundreds per pixel on a 0.01"
    # panel — the exact geometry the displaced-handle feature exists to serve,
    # so the feature designed for thin objects would be unusable on them (D21).
    module Solver
      Plan = Struct.new(:axes, :factors, :fixed_def, :lengths, keyword_init: true)

      class << self
        # @param handle [#role, #axes, #anchor_def, #opposite_def] duck-typed on
        #   purpose: Render::Layout::Handle lives two layers above this module,
        #   so naming it here would make the dependency graph cyclic.
        # @param axis_lock [String] free | x | y | z | xyz
        # @param origin_mode [String] handle | opposite | center
        # @param box [Geo::OrientedBox]
        # @return [Hash] pure Floats
        def grip(handle, axis_lock, origin_mode, box)
          center = box.center_a
          anchor = handle.anchor_def.to_a.map(&:to_f)
          opposite = handle.opposite_def.to_a.map(&:to_f)
          {
            :anchor_def => anchor.dup,
            :opposite_def => opposite.dup,
            :fixed_def => fixed_point(anchor, opposite, center, origin_mode),
            # The point that MOVES relative to the fixed one. Gain is measured
            # between these two, which is what makes 'center' twice as sensitive
            # as 'opposite' without a mode branch.
            :ref_def => origin_mode == 'handle' ? opposite.dup : anchor.dup,
            :signs => outward_signs(anchor, center),
            :axes => locked_axes(axis_lock, handle),
            :uniform => uniform?(axis_lock, handle)
          }
        end

        # Screen-space gain per axis, floored so an edge-on axis stays draggable
        # instead of dividing by ~0 and jumping to a factor of 400 on the first
        # pixel of travel.
        #
        # @param fixed_lp [Array(Float,Float)] projected fixed point
        # @param ref_lp [Array(Float,Float)] projected moving reference point
        # @param dirs [Hash{Integer=>Array(Float,Float)}] unit screen directions
        # @return [Hash{Integer=>Float}]
        def gains(fixed_lp, ref_lp, dirs)
          dx = ref_lp[0] - fixed_lp[0]
          dy = ref_lp[1] - fixed_lp[1]
          out = {}
          dirs.each do |axis, dir|
            projected = ((dx * dir[0]) + (dy * dir[1])).abs
            out[axis] = projected < Metrics::MIN_SPAN_PX ? Metrics::MIN_SPAN_PX : projected
          end
          out
        end

        # @param gain [Hash{Integer=>Float}] already floored, from #gains
        # @param dirs [Hash{Integer=>Array(Float,Float)}] outward at the grab
        # @param du_lp [Array(Float,Float)] cursor travel since mouse-down
        def plan_from_drag(grip, box, axis_lens, gain, dirs, du_lp)
          factors = [1.0, 1.0, 1.0]
          if grip[:uniform]
            driver = uniform_driver(grip, gain)
            k = factor_for(driver, dirs, gain, du_lp)
            factors = [k, k, k]
          else
            grip[:axes].each { |i| factors[i] = factor_for(i, dirs, gain, du_lp) }
          end
          clamp(build(grip, box, axis_lens, factors), box, axis_lens)
        end

        # @param lengths [Array<Float, nil>] desired WORLD lengths in inches;
        #   nil leaves that axis alone. Feeds the VCB, favourites, referenced
        #   dimensions and scale-to-parent — four features, one entry point.
        def plan_from_lengths(grip, box, axis_lens, lengths)
          spans = box.spans_def
          factors = [1.0, 1.0, 1.0]
          [0, 1, 2].each do |i|
            want = lengths[i]
            next if want.nil?

            current = spans[i] * axis_lens[i]
            next if current.abs < 1.0e-12

            factors[i] = want.to_f / current
          end
          if grip[:uniform]
            driver = [0, 1, 2].find { |i| lengths[i] }
            factors = [factors[driver], factors[driver], factors[driver]] if driver
          end
          clamp(build(grip, box, axis_lens, factors), box, axis_lens)
        end

        # A zero or near-zero factor is unrecoverable on SU2023-2025 (the
        # instance is silently flattened) and an ArgumentError on SU2026. The
        # floor is derived from the target's OWN extent so it is expressed in
        # model units on every axis: a dimensionless 1e-6 floor on a 100" object
        # yields a 1e-4" extent, well under SketchUp's ~1e-3" tolerance, i.e.
        # flattened anyway.
        def clamp(plan, box, axis_lens)
          spans = box.spans_def
          factors = plan.factors.dup
          [0, 1, 2].each do |i|
            world_span = spans[i] * axis_lens[i]
            floor = world_span.abs < 1.0e-12 ? 1.0 : (Metrics::MIN_EXTENT_IN / world_span).abs
            floor = 1.0e-6 if floor < 1.0e-6
            factors[i] = 1.0 unless factors[i].to_f.finite?
            next if factors[i].abs >= floor

            # Clamp on |f|, never on f: a negative factor is intentional
            # mirroring and is API-equivalent to the native Flip tool. And clamp
            # rather than raise, because during a drag the user WILL sweep
            # through zero, and throwing sixty times a second is not a user
            # experience (D22).
            factors[i] = factors[i].negative? ? -floor : floor
          end
          build_plan(plan.axes, factors, plan.fixed_def, spans, axis_lens)
        end

        def build(grip, box, axis_lens, factors)
          build_plan(grip[:axes], factors, grip[:fixed_def], box.spans_def, axis_lens)
        end

        # Which axis drives a uniform drag.
        #
        # The obvious choice — the first locked axis — is wrong whenever that
        # axis happens to be edge-on: its gain is then at the 24 LP floor and
        # the whole object resizes hypersensitively along a direction the user
        # can barely see. The axis with the LARGEST projected gain is the one
        # the cursor tracks most legibly, and it degrades to "the first" when
        # the gains are equal.
        #
        # Public because snapping needs the same answer: snapping all three
        # lengths of a uniform drag independently would break the uniformity
        # the user asked for, so exactly one axis is snapped and the rest
        # follow — and it has to be THIS axis, or the snap fights the drag.
        def uniform_driver(grip, gain)
          axes = grip[:axes].empty? ? [0, 1, 2] : grip[:axes]
          axes.max_by { |i| gain[i] || Metrics::MIN_SPAN_PX } || 0
        end

        private

        def build_plan(axes, factors, fixed_def, spans, axis_lens)
          Plan.new(
            :axes => axes,
            :factors => factors,
            :fixed_def => fixed_def,
            :lengths => [0, 1, 2].map { |i| spans[i] * axis_lens[i] * factors[i] }
          )
        end

        def factor_for(axis, dirs, gain, du_lp)
          dir = dirs[axis] || [1.0, 0.0]
          g = gain[axis] || Metrics::MIN_SPAN_PX
          g = Metrics::MIN_SPAN_PX if g.abs < Metrics::MIN_SPAN_PX
          1.0 + (((du_lp[0] * dir[0]) + (du_lp[1] * dir[1])) / g)
        end

        def fixed_point(anchor, opposite, center, origin_mode)
          case origin_mode
          when 'center' then center.dup
          when 'handle' then anchor.dup
          else opposite.dup
          end
        end

        # +1 / -1 / 0 per axis: which way is "outward" at this handle. Consumed
        # by the gesture when it signs the projected axis directions, so that
        # dragging away from the body always grows the object regardless of
        # which corner was grabbed.
        def outward_signs(anchor, center)
          [0, 1, 2].map do |i|
            d = anchor[i] - center[i]
            if d.abs < 1.0e-9
              0.0
            else
              d.negative? ? -1.0 : 1.0
            end
          end
        end

        def locked_axes(axis_lock, handle)
          case axis_lock
          when 'x' then [0]
          when 'y' then [1]
          when 'z' then [2]
          when 'xyz' then [0, 1, 2]
          else Array(handle.axes)
          end
        end

        def uniform?(axis_lock, handle)
          return true if axis_lock == 'xyz'

          axis_lock == 'free' && handle.role == :corner && Settings.uniform_from_corner
        end
      end
    end
  end
end

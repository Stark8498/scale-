# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # THE ONLY module in HtuScalePlusPlus that calls start_operation /
    # commit_operation / abort_operation.
    #
    # Operations cannot nest — starting one implicitly commits the one already
    # open — so a second manager anywhere in the codebase would silently commit
    # half a drag and leave the user with two undo entries for one gesture, or
    # none. Every drag, menu command, toolbar button and dialog callback comes
    # through here, and `busy?` is checked at the top of each of them (D25).
    module Applier
      class << self
        def busy?
          !@open.nil?
        end

        def in_gesture?
          !@gesture.nil?
        end

        # Generic single-shot operation: Scale to Parent, Reset, Apply
        # Favourite, Clear. Commits on a truthy block result, aborts otherwise.
        #
        # We NEVER pass transparent = true, so abort_operation is always legal —
        # aborting a transparent operation is documented as undefined and does
        # in practice corrupt the undo stack. next_transparent is deprecated and
        # is not passed either.
        def transaction(model, name)
          raise HtuScalePlusPlus::StateError, 'operation already open' if @open

          model.start_operation(name, true)
          @open = model
          ok = false
          begin
            ok = yield
          ensure
            begin
              ok ? model.commit_operation : model.abort_operation
            rescue StandardError => e
              Log.exception('Applier.transaction close', e)
            end
            @open = nil
          end
          ok
        end

        # One operation per GESTURE, not per mouse-move. disable_ui is true
        # because a drag emits an update every frame and the redraw of the
        # Outliner/Entity Info on each of them is most of the cost.
        def begin_gesture(target, name)
          raise HtuScalePlusPlus::StateError, 'operation already open' if @open

          target.refresh_t0!
          model = target.model
          model.start_operation(name, true)
          @open = model
          @gesture = target
          # Baseline is captured HERE, from the CACHED PRE-DRAG t0 — not at
          # commit time, and not from the live transformation. Capturing at the
          # end records the already-scaled matrix, and first-write-wins would
          # then make Reset a permanent no-op that survives save and reload.
          Baseline.remember(target.entity, target.t0)
          true
        end

        def update_gesture(target, plan)
          raise HtuScalePlusPlus::StateError, 'no gesture' unless @gesture

          tf = compose(target, plan)
          target.entity.transformation = tf
          tf
        end

        def end_gesture
          target = @gesture
          return false unless target

          model = @open
          # Clear the markers BEFORE committing. Since SU2016 every queued
          # observer event fires during commit_operation, so leaving in_gesture?
          # true here would suppress the very post-commit re-snapshot that keeps
          # the layout in step with what was just applied.
          @gesture = nil
          @open = nil
          model.commit_operation
          true
        rescue StandardError => e
          Log.exception('Applier.end_gesture', e)
          @gesture = nil
          @open = nil
          false
        end

        def cancel_gesture
          model = @open
          @gesture = nil
          @open = nil
          return false unless model

          model.abort_operation
          true
        rescue StandardError => e
          Log.exception('Applier.cancel_gesture', e)
          false
        end

        # External undo landed (onCancel reason 2): the operation is already
        # gone, and aborting one that no longer exists raises. So we only
        # forget — there is nothing left to close.
        def forget_gesture
          @gesture = nil
          @open = nil
          true
        end

        # Pure and testable: no operation, no assignment, no observers.
        #
        # RIGHT-MULTIPLY. plan.fixed_def and plan.factors are DEFINITION-space
        # quantities (the oriented box comes from definition.bounds), and
        # entity.transformation maps DEF into its containing context. Composing
        # DEF-then-map is t0 * S.
        #
        # Left-multiplying applies S in the PARENT's frame — not the world's,
        # whatever a comment might claim — which is the "scales about the wrong
        # point" bug. It passes the first smoke test on an axis-aligned box at
        # the top level and is wrong on every rotated or nested group, which is
        # exactly why two independent design passes asserted opposite answers,
        # each calling the other the #1 bug. tc_solver.rb settles it against
        # hand-computed corner coordinates (D19, risk #1).
        def compose(target, plan)
          fx, fy, fz = plan.factors
          fixed = Geom::Point3d.new(*plan.fixed_def)
          s = Geom::Transformation.scaling(fixed, fx, fy, fz)
          target.t0 * s
        end

        # Test seam and crash recovery. Never called on a healthy path.
        def forget_all!
          @gesture = nil
          @open = nil
          self
        end
      end
    end
  end
end

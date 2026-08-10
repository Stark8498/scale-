# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The Sketchup::Tool.
    #
    # It decides NOTHING. Every callback normalises its arguments, asks
    # Interact::Machine what should happen, and runs the effects it is handed.
    # That split is the whole reason the interaction logic is Tier-1 testable:
    # the part with the branches has no SketchUp in it, and the part with the
    # SketchUp in it has no branches.
    #
    # It never names Session: the session is injected and duck-typed, which is
    # what keeps L5 below L7.
    #
    # It holds NO observers. A SelectionObserver holding a dead Tool is a
    # classic crash-on-next-selection, so App::ModelBinding owns all of them
    # (M7). Until then the target is resolved on activate and resume.
    class ScaleTool
      def initialize(session)
        @session = session
        @machine = Machine.new
        @gesture = nil
        @lbutton_down = false
        @down_lp = nil
        @drag_travelled = false
        @mods = Modifiers::NONE
      end

      attr_reader :session, :machine, :gesture

      # ------------------------------------------------------------ lifecycle

      # No explicit repaint here. refresh_target! invalidates with :selection,
      # which is a DISCRETE reason and therefore never throttled — adding a
      # force on top would re-render the entire 3D scene a second time for one
      # activation, on the largest model the user owns.
      def activate
        @machine.reset!
        @session.tool_state = :active
        @session.refresh_target!
        announce
        nil
      end

      def deactivate(view)
        run(@machine.handle(:deactivate), :reason => :mode)
        @session.tool_state = :none
        @session.breaker.reset!
        cancel_dwell
        Cursors.reset
        Vcb.clear
        Sketchup.status_text = ''
        view.invalidate if view
        nil
      end

      # An orbit or a pan mid-gesture is routine, and any other extension's
      # start_operation would implicitly COMMIT our half-finished one — leaving
      # us holding a handle on an operation that is no longer open. So we close
      # it ourselves, on our own terms, while we still can.
      def suspend(view)
        commit_open_gesture
        @machine.reset!
        @session.tool_state = :suspended
        view.invalidate if view
        nil
      end

      def resume(_view)
        @session.tool_state = :active
        @session.refresh_target!
        announce
        nil
      end

      # The breaker is the OUTERMOST wrapper here, not HtuScalePlusPlus.guard: draw
      # runs every frame, so a failure that guard would swallow silently would
      # be swallowed sixty times a second forever. The breaker stops trying.
      def draw(view)
        @session.breaker.run('hud.active') do
          Render::Hud.draw(@session, view, :active)
        end
        nil
      end

      # Guaranteed non-empty, and deliberately without camera.eye — see
      # Render::Extents.
      def getExtents
        Render::Extents.for(@session, @session.active_view)
      end

      # ---------------------------------------------------------------- mouse

      def onMouseMove(flags, x, y, view)
        point = Px.in_xy(x, y)
        @session.cursor_lp = point
        note_travel(point)
        update_modifiers(flags)
        run(@machine.handle(:mouse_move, :entry => pick(point)),
            :reason => @machine.dragging? ? :drag : :hover, :point => point, :view => view)
        # The safety valve that gives any coalesced continuous request its final
        # frame. A mouse move is the event guaranteed to arrive after one.
        Render::Repaint.flush(view)
        nil
      end

      def onLButtonDown(flags, x, y, view)
        @lbutton_down = true
        point = Px.in_xy(x, y)
        @down_lp = point
        @drag_travelled = false
        @session.cursor_lp = point
        update_modifiers(flags)
        run(@machine.handle(:l_down, :entry => pick(point)),
            :reason => :drag, :point => point, :view => view)
        nil
      end

      # :moved tells the machine whether this release ends a press-drag (commit)
      # or a click that arms click-move-click (D106). The machine is
      # coordinate-free, so the Tool — which has the pixels — is the one that
      # decides, from whether the pointer ever left the slop while held.
      def onLButtonUp(_flags, x, y, view)
        @lbutton_down = false
        point = Px.in_xy(x, y)
        @session.cursor_lp = point
        run(@machine.handle(:l_up, :moved => @drag_travelled),
            :reason => :drag, :point => point, :view => view)
        nil
      end

      # The `flags` bitmask is NEVER consulted for button state — it is
      # documented as 1 on Windows and 2 on Mac for the same left-drag. This is
      # the authority, and it cannot disagree with itself.
      def button_down?
        @lbutton_down
      end

      # Latch a press as a real drag once the pointer leaves the slop while the
      # button is held (D106). Latched, not net: a drag that wanders out and
      # comes back is still a drag, so releasing at the start point commits
      # rather than being mistaken for a click.
      def note_travel(point)
        return if @drag_travelled || !@lbutton_down || @down_lp.nil?

        dx = point[0] - @down_lp[0]
        dy = point[1] - @down_lp[1]
        @drag_travelled = true if Math.sqrt((dx * dx) + (dy * dy)) >= Metrics::CLICK_SLOP_LP
      end

      def onSetCursor
        kind = hover_kind
        Cursors.set(Cursors.role_for(@machine.state, kind))
        nil
      end

      # ------------------------------------------------------------- keyboard

      # false, ALWAYS. Returning true here suppresses onCancel(0), and onCancel
      # is the only place Escape can be handled correctly — it is also how an
      # external undo (reason 2) reaches us.
      def onKeyDown(_key, _repeat, flags, view)
        refresh_modifier_state(flags, view)
        false
      end

      def onKeyUp(_key, _repeat, flags, view)
        refresh_modifier_state(flags, view)
        false
      end

      def onReturn(view)
        run(@machine.handle(:key_return), :reason => :active_dim, :view => view)
        nil
      end

      # reason 2 is an EXTERNAL undo: the operation has already been rolled back
      # and closed, so aborting it would raise.
      def onCancel(reason, view)
        effects = @machine.handle(:cancel, :external_undo => reason.to_i == 2)
        run(effects, :reason => :mode, :view => view)
        nil
      end

      # Feature #5's channel. onUserText fires on Enter and there is no
      # per-keystroke callback, so there is no live echo anywhere in the design.
      def enableVCB?
        true
      end

      # What the typed text MEANS depends on what is happening — a length while
      # a dimension is armed, a scale factor mid-drag. Interact::Vcb owns that
      # distinction; this method owns applying the answer.
      def onUserText(text, view)
        run(@machine.handle(:user_text, :text => text), :reason => :target,
            :text => text, :view => view)
        nil
      end

      # Two arities exist across versions, so swallow whatever else arrives.
      # x/y arrive in DEVICE pixels and only on SU2015+; older hosts call this
      # with the menu alone. Falling back to the last known cursor position is
      # correct either way — a right-click is always preceded by a move.
      def getMenu(menu, _flags = 0, x = nil, y = nil, _view = nil)
        point = x.nil? || y.nil? ? @session.cursor_lp : Px.in_xy(x, y)
        ContextMenu.build(menu, @session, point)
        true
      rescue StandardError => e
        Log.exception('ScaleTool.getMenu', e)
        false
      end

      # ------------------------------------------------------- selection sync

      # Called by App::ModelBinding from M7; called by nothing today, which is
      # why activate/resume still re-resolve by hand.
      def notify_selection_changed
        run(@machine.handle(:selection_change), :reason => :selection)
        @session.refresh_target!
        announce
        nil
      end

      private

      # ---------------------------------------------------------- the effects

      # The Tool's half of the contract with Machine::EFFECTS. Every symbol the
      # machine can emit has a branch; the ones whose feature has not landed say
      # so out loud rather than falling through a silent `else`.
      # ONE REPAINT PER EVENT, and this is where that is enforced.
      #
      # Most effects invalidate as a side effect of the state they write —
      # `dragging_handle_id=` and `hover_id=` both go through
      # Session#invalidate. If :repaint then invalidated again, every mouse-down
      # and every hover change would re-render the user's entire 3D scene
      # TWICE, because view.invalidate has no HUD-only path. So :repaint is a
      # backstop: it fires only when nothing else in this batch already asked.
      def run(effects, ctx = {})
        return if effects.nil? || effects.empty?

        ctx[:epoch0] = @session.epoch
        effects.each { |effect| apply_effect(effect, ctx) }
        nil
      end

      # rubocop:disable Metrics/CyclomaticComplexity, Metrics/MethodLength
      def apply_effect(effect, ctx)
        case effect
        when :drag_begin then start_gesture(ctx)
        when :drag_update then advance_gesture(ctx)
        when :drag_commit then finish_gesture
        when :drag_cancel then abandon_gesture(:cancel)
        when :drag_forget then abandon_gesture(:forget)
        when :drag_cancel_if_open then abandon_gesture(:cancel) if @gesture
        when :repaint then repaint(ctx)
        when :cursor then sync_hover
        when :tool_pop then pop_tool
        when :tooltip_arm then arm_dwell(ctx)
        when :vcb_arm then arm_vcb
        when :vcb_clear, :deselect_dim then clear_vcb
        when :apply_text then apply_text(ctx)
        when :beep then UI.beep
        when :action_invoke
          # No hit region of kind :button is registered by anything: the pet
          # toolbar was the only planned source and it is gone (D43). Kept
          # because Machine can still emit it and a silent `else` would hide a
          # future one.
          Log.debug('effect action_invoke has no button surface (D43)')
        else
          Log.warn("unknown effect #{effect.inspect}")
        end
      rescue StandardError => e
        Log.exception("ScaleTool effect #{effect}", e)
      end
      # rubocop:enable Metrics/CyclomaticComplexity, Metrics/MethodLength

      def repaint(ctx)
        return false unless @session.epoch == ctx[:epoch0]

        @session.invalidate(ctx[:reason] || :frame)
      end

      def start_gesture(ctx)
        handle = @machine.drag_handle
        # Every refusal goes through refuse_drag. Leaving the machine in
        # :dragging with nothing behind it would make every subsequent move try
        # to update a gesture that does not exist, and the release commit one.
        return refuse_drag if handle.nil? || !@session.target?

        abandon_gesture(:cancel) if @gesture
        gesture = Gesture.new(@session.target, handle, ctx[:view] || @session.active_view)
        lock, origin = effective_modes
        return refuse_drag unless gesture.begin!(ctx[:point] || @session.cursor_lp, lock, origin)

        @gesture = gesture
        @session.dragging_handle_id = handle.id
      end

      def refuse_drag
        @machine.handle(:cancel) if @machine.dragging?
        nil
      end

      def advance_gesture(ctx)
        return if @gesture.nil?

        @gesture.modes = effective_modes
        @gesture.update(ctx[:point] || @session.cursor_lp)
        announce_lengths
      end

      def finish_gesture
        return if @gesture.nil?

        @gesture.commit!
        @gesture = nil
        @session.dragging_handle_id = nil
        # The machine tracked the hover all through the drag while the session
        # deliberately did not (a highlight following the cursor mid-drag is
        # noise). Resync now, or the next move sees an unchanged id, emits no
        # :cursor effect, and the handle under the cursor never lights up.
        sync_hover
        announce
      end

      def abandon_gesture(how)
        return if @gesture.nil?

        how == :forget ? @gesture.forget! : @gesture.cancel!
        @gesture = nil
        @session.dragging_handle_id = nil
        sync_hover
        announce
      end

      def commit_open_gesture
        return if @gesture.nil?

        @gesture.commit!
        @gesture = nil
        @session.dragging_handle_id = nil
      end

      # ------------------------------------------------------------- feature 5

      def arm_vcb
        axis = @machine.active_dim
        return if axis.nil?

        Vcb.arm(axis, @session.target)
        @session.active_dim = axis
      end

      def clear_vcb
        Vcb.clear
        @session.active_dim = nil
        announce
      end

      # Enter was pressed with something typed.
      #
      # Which reading applies is decided by the machine's state, not by the
      # text: "2" is two inches when a dimension is armed and twice-as-big
      # mid-drag, and no amount of inspecting the string can tell them apart.
      def apply_text(ctx)
        text = ctx[:text]
        return if Vcb.blank?(text) || !@session.target?

        return apply_drag_text(text) if @machine.dragging?

        lengths = Vcb.lengths_from(text, @machine.active_dim || 0)
        return reject_text(text) if lengths.nil?

        apply_lengths(lengths)
      end

      # THE TYPED FACTOR REPLACES THE DRAG, it does not compound with it.
      #
      # The factor is measured against the PRE-DRAG size, exactly as the native
      # Scale tool does — the user dragged to see the shape and then typed the
      # number they actually wanted. So the drag is ABORTED rather than
      # committed, which also means the whole gesture is one undo entry instead
      # of "roughly this" followed by "no, exactly that".
      def apply_drag_text(text)
        lengths = Vcb.lengths_from_factor(text, @session.target, dragged_axes)
        return reject_text(text) if lengths.nil?

        abandon_gesture(:cancel)
        # keep_base: Gesture#begin! already snapshotted t0 as the pre-drag
        # matrix, and refreshing it now would read back whatever the drag left.
        apply_lengths(lengths, :keep_base)
      end

      def reject_text(text)
        UI.beep
        Sketchup.status_text = "#{PLUGIN_NAME}: #{text.to_s.strip.inspect} is not a length."
        false
      end

      def apply_lengths(lengths, base = nil)
        target = @session.target
        grip = Model::ParentFit.centre_grip(target)
        plan = Model::Solver.plan_from_lengths(grip, target.box, target.axis_lens, lengths)
        ok = Model::Applier.transaction(target.model, "#{PLUGIN_NAME} Set Size") do
          target.refresh_t0! if base.nil?
          Model::Baseline.remember(target.entity, target.t0)
          target.entity.transformation = Model::Applier.compose(target, plan)
          true
        end
        @session.invalidate(:target) if ok
        announce
        ok
      end

      def dragged_axes
        handle = @machine.drag_handle
        handle.nil? ? [0, 1, 2] : Array(handle.axes)
      end

      # ------------------------------------------------------------- tooltip

      # The dwell needs something to wake us: a repaint only happens when
      # something invalidates, and "the cursor stopped moving" invalidates
      # nothing. One non-repeating timer per hover change, cancelled by the
      # next — leaving them to pile up would fire a repaint per hover for the
      # rest of the session.
      def arm_dwell(ctx)
        return unless @session.arm_tooltip(@machine.hover)

        cancel_dwell
        return if @machine.hover.nil? || !Settings.tooltips_visible

        view = ctx[:view]
        @dwell_timer = UI.start_timer(Metrics::TOOLTIP_DWELL_S, false) do
          HtuScalePlusPlus.guard('tooltip dwell') do
            @dwell_timer = nil
            @session.invalidate(:tooltip) if view && @session.tool_active?
          end
        end
      end

      def cancel_dwell
        return if @dwell_timer.nil?

        UI.stop_timer(@dwell_timer)
        @dwell_timer = nil
      rescue StandardError
        @dwell_timer = nil
      end

      # ---------------------------------------------------------------- input

      def pick(point)
        registry = @session.layout.registry
        registry.hit(point[0], point[1])
      rescue StandardError => e
        Log.exception('ScaleTool.pick', e)
        nil
      end

      def hover_kind
        entry = @session.layout.registry.find(@machine.hover)
        entry && entry.kind
      rescue StandardError
        nil
      end

      def sync_hover
        @session.hover_id = @machine.hover
      end

      def update_modifiers(flags)
        mods = Modifiers.from_flags(flags)
        return false if mods == @mods

        @mods = mods
        true
      end

      # A modifier pressed WITHOUT moving the mouse still has to take effect
      # mid-drag, and the key callbacks are the only ones that fire for it. They
      # carry the same `flags` bitmask the mouse callbacks do, so the modifier
      # state is read the same way; only if it actually changed is the drag
      # re-run at the current cursor position.
      def refresh_modifier_state(flags, view)
        return unless update_modifiers(flags) && @gesture

        run(%i[drag_update repaint], :reason => :drag, :view => view)
      end

      def effective_modes
        Modifiers.apply(Settings.axis_lock, Settings.origin_mode, @mods)
      end

      def pop_tool
        Sketchup.active_model.select_tool(nil)
      rescue StandardError => e
        Log.exception('ScaleTool.pop_tool', e)
        nil
      end

      # ---------------------------------------------------------------- status

      def announce
        Sketchup.status_text = if @session.target?
                                 "#{PLUGIN_NAME}: #{@session.target.name} — " \
                                 'click a handle then move and click to scale, or drag it. ' \
                                 'Shift uniform, Ctrl from centre, Alt free.'
                               else
                                 @session.status_reason.to_s
                               end
      rescue StandardError => e
        Log.exception('ScaleTool.announce', e)
        nil
      end

      def announce_lengths
        return if @gesture.nil?

        Sketchup.status_text =
          "#{PLUGIN_NAME}: #{@gesture.lengths.map { |v| Units.format(v) }.join(' x ')} " \
          "(#{Modifiers.describe(@mods)})"
      rescue StandardError => e
        Log.exception('ScaleTool.announce_lengths', e)
        nil
      end
    end
  end
end

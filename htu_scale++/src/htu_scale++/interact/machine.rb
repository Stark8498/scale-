# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The gesture state machine. A pure object: no SketchUp types in or out, no
    # side effects of its own, fully Tier-1 testable.
    #
    # It exists because "what happens to an armed dimension when a drag starts"
    # is a question seven features all have an opinion about, and the only way
    # to keep those opinions consistent is to give the answer exactly once. The
    # machine decides; the Tool performs.
    #
    # States:
    #   :idle          nothing hovered
    #   :hover         a widget is under the cursor (handle / dimension / button)
    #   :dim_active    a dimension is armed for typing; the VCB owns the caret
    #   :dragging      a scale is LIVE and an operation is OPEN. Reached two ways
    #                  (D106): a press-drag (button held), or a click that armed
    #                  click-move-click (button up, pointer still steering). The
    #                  state does not distinguish them — only how it ENDS does: a
    #                  press-drag commits on release, a click-move-click commits
    #                  on the next click.
    #
    # :dim_active and :dragging are MUTUALLY EXCLUSIVE, and l_down on a handle
    # wins — a drag is unambiguous about intent in a way a caret is not.
    #
    # Escape is never handled in onKeyDown. Returning true there suppresses
    # onCancel(0), and onCancel is the only place Escape can be handled
    # correctly — it is also how an external undo (reason 2) reaches us.
    class Machine
      STATES = %i[idle hover dim_active dragging].freeze

      # Every effect the machine can ask for. Declared so the Tool's dispatch
      # table can be checked against it: an effect nobody implements is a
      # feature that silently does nothing, and a handler for an effect that is
      # never emitted is dead code that looks like coverage.
      EFFECTS = %i[
        drag_begin drag_update drag_commit drag_cancel drag_forget
        drag_cancel_if_open
        cursor repaint tooltip_arm
        vcb_arm vcb_clear deselect_dim apply_text action_invoke beep tool_pop
      ].freeze

      attr_reader :state, :hover, :active_dim, :drag_handle

      def initialize
        reset!
      end

      def reset!
        @state = :idle
        @hover = nil
        @active_dim = nil
        @drag_handle = nil
        self
      end

      def dragging?
        @state == :dragging
      end

      # @param event [Symbol]
      # @param ctx [Hash] :entry is a UI2D::HitRegions::Entry or nil
      # @return [Array<Symbol>] effects, in the order the Tool must run them
      def handle(event, ctx = {})
        case event
        when :mouse_move then on_move(ctx)
        when :l_down then on_down(ctx)
        when :l_up then on_up(ctx)
        when :key_return then on_return
        when :cancel then on_cancel(ctx)
        when :user_text then on_user_text
        when :selection_change, :target_lost, :deactivate then hard_reset
        else []
        end
      end

      private

      # A DRAG UPDATES ON EVERY MOVE, unconditionally.
      #
      # docs/PLAN.md §5.7 opens this method with
      #   `return [] if @state == :dragging && id == @hover`
      # which is wrong, and wrong in the most common case there is: during a
      # drag the cursor is usually over the same handle (or over nothing) from
      # one move to the next, so the hover id does not change, so the guard
      # fires and the drag never updates. The object would move only when the
      # pointer happened to cross a widget boundary. The hover comparison
      # belongs to the NOT-dragging path only (D46).
      def on_move(ctx)
        id = entry_id(ctx)
        if @state == :dragging
          @hover = id
          return %i[drag_update repaint]
        end

        return [] if id == @hover

        @hover = id
        @state = if @active_dim
                   :dim_active
                 else
                   id.nil? ? :idle : :hover
                 end
        %i[cursor repaint tooltip_arm]
      end

      def on_down(ctx)
        # A click while a scale is live is the CONFIRMING click of the
        # click-move-click model (D106): it commits wherever the pointer is,
        # exactly like the native Scale tool's second click. It wins over every
        # widget under the cursor — a click mid-scale means "done", not "grab
        # something else".
        return end_drag if @state == :dragging

        entry = ctx[:entry]
        return on_down_empty if entry.nil?

        case entry.kind
        when :handle then begin_drag(entry)
        when :dim_label then arm_dim(entry)
        when :button then %i[action_invoke repaint]
        else []
        end
      end

      # Clicking empty space disarms whatever was armed. It does NOT pop the
      # tool: that is Escape's job, and a mis-click that ejected the user from
      # the tool would be infuriating on a large model.
      def on_down_empty
        return [] if @active_dim.nil?

        @active_dim = nil
        @state = @hover ? :hover : :idle
        %i[deselect_dim repaint]
      end

      def begin_drag(entry)
        @active_dim = nil # a drag always wins
        @drag_handle = entry.payload
        @state = :dragging
        %i[drag_begin repaint]
      end

      def arm_dim(entry)
        @active_dim = entry.payload.axis
        @state = :dim_active
        %i[vcb_arm repaint]
      end

      # Release only COMMITS when the pointer actually dragged (D106). A press
      # that never travelled past the slop is a click, and a click arms
      # click-move-click: the scale stays live, the object keeps following the
      # cursor with the button up, and the next click (on_down above) commits.
      # The Tool measures the travel — the machine stays coordinate-free — and
      # reports it as ctx[:moved].
      def on_up(ctx = {})
        return [] unless @state == :dragging
        return [] unless ctx[:moved]

        end_drag
      end

      def end_drag
        @drag_handle = nil
        @state = @hover ? :hover : :idle
        %i[drag_commit repaint]
      end

      # Return with a dimension armed but nothing typed: advance to the next
      # axis. That is the only affordance the VCB permits — there is no
      # per-keystroke callback, so there is no live echo to advance instead.
      def on_return
        return [] unless @state == :dim_active

        @active_dim = (@active_dim + 1) % 3
        %i[vcb_arm repaint]
      end

      def on_cancel(ctx)
        return cancel_drag(ctx) if @state == :dragging
        return clear_dim if @active_dim

        %i[tool_pop]
      end

      # An external undo has already rolled the operation back and closed it.
      # Calling abort_operation on an operation that no longer exists raises, so
      # that path only forgets.
      def cancel_drag(ctx)
        @drag_handle = nil
        @state = @hover ? :hover : :idle
        ctx[:external_undo] ? %i[drag_forget repaint] : %i[drag_cancel repaint]
      end

      def clear_dim
        @active_dim = nil
        @state = @hover ? :hover : :idle
        %i[vcb_clear repaint]
      end

      def on_user_text
        return %i[apply_text repaint] if @active_dim || @state == :dragging

        %i[beep]
      end

      def hard_reset
        reset!
        %i[drag_cancel_if_open repaint]
      end

      def entry_id(ctx)
        entry = ctx[:entry]
        entry && entry.id
      end
    end
  end
end

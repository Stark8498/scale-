# frozen_string_literal: true

module HtuScalePlusPlus
  # Sole owner of the interaction state that more than one subsystem needs.
  #
  # Flat `HtuScalePlusPlus::Session`, not `App::Session`: it is a cross-cutting
  # singleton per model, in the same category as Px and Settings, and the file
  # lives under app/ only because that is the layer it belongs to.
  #
  # ONE INVALIDATION ENTRY POINT. #invalidate is the only thing in the
  # extension that both dirties the layout caches and asks for a repaint. The
  # tool, the observers, the settings subscriber and the applier all funnel
  # here. Two separate paths would mean a state change that dirties without
  # repainting (stale until the user jiggles the mouse) or repaints without
  # dirtying (the frame redraws identically and nothing appears to work).
  class Session
    STATES = %i[none active suspended].freeze

    # reason -> which layout tiers it invalidates.
    TIERS = {
      :selection => %i[target frame],
      :target => %i[target frame],
      :settings => %i[text frame],
      :theme => %i[theme frame],
      :units => %i[text frame],
      :hover => %i[frame],
      :cursor => %i[frame],
      :drag => %i[frame],
      :mode => %i[frame],
      :active_dim => %i[frame],
      :tooltip => %i[frame],
      :frame => %i[frame]
    }.freeze

    class << self
      # ONE SESSION PER MODEL, and a registry rather than a global.
      #
      # docs/PLAN.md §3 kills `Session.current` — a no-argument global that any
      # module could reach for, which is what made the renderer slice's layout
      # untestable. This is the opposite: you must say which model you mean, and
      # nothing below L7 is allowed to call it at all. The toolbar needs it
      # because a UI::Command outlives any particular model and has to resolve
      # the session at click time (see App::Commands).
      #
      # M7's App::ModelBinding takes ownership and adds the observers that keep
      # each entry in step; until then the entry is refreshed on tool activate.
      def for(model)
        return nil if model.nil?

        registry[model] ||= new(model)
      end

      def registry
        @registry ||= {}
      end

      def forget(model)
        registry.delete(model)
      end

      def reset_all!
        @registry = {}
      end
    end

    attr_reader :model, :layout, :breaker, :target, :on_change, :epoch,
                :tool_state, :hover_id, :active_dim, :cursor_lp,
                :dragging_handle_id, :status_reason, :degraded,
                :tooltip_deadline, :tooltip_id

    def initialize(model)
      @model = model
      @layout = Render::Layout.new
      @breaker = DrawBreaker.new
      @on_change = Signal.new('session')
      @epoch = 0
      @tool_state = :none
      @target = nil
      @status_reason = nil
      @hover_id = nil
      @active_dim = nil
      @dragging_handle_id = nil
      @cursor_lp = [0.0, 0.0]
      @degraded = {}
      @tooltip_deadline = nil
      @tooltip_id = nil
      @snap_ticks = nil
      @snap_epoch = nil
      @reference_rows = nil
      @reference_dirty = true
    end

    # ------------------------------------------------------------- lifecycle

    def tool_state=(state)
      raise ArgumentError, "unknown tool state #{state.inspect}" unless STATES.include?(state)

      @tool_state = state
    end

    def tool_active?
      @tool_state == :active
    end

    def active_view
      @model && @model.active_view
    rescue StandardError
      nil
    end

    # ---------------------------------------------------------------- target

    def target=(value)
      @target = value
      invalidate(:target)
      value
    end

    # Re-resolve from the selection. At M3 the tool calls this on activate and
    # resume; from M7 the observers own it, and this stays the one place that
    # turns a selection into a Target.
    def refresh_target!
      @target = Model::TargetResolver.from_selection(@model)
      @status_reason = Model::TargetResolver.reason
      @breaker.reset!
      invalidate(:selection)
      @target
    end

    def target?
      !@target.nil? && @target.valid?
    end

    # ------------------------------------------------------------- ui state

    # Each returns whether anything actually changed, so a caller can skip a
    # repaint it does not need.
    def hover_id=(value)
      return false if @hover_id == value

      @hover_id = value
      invalidate(:hover)
      true
    end

    def active_dim=(axis)
      return false if @active_dim == axis

      @active_dim = axis
      invalidate(:active_dim)
      true
    end

    def dragging_handle_id=(value)
      return false if @dragging_handle_id == value

      @dragging_handle_id = value
      invalidate(:drag)
      true
    end

    # Records the cursor WITHOUT repainting.
    #
    # The pet toolbar was the only thing that moved with the cursor, and with
    # it removed (D43) nothing on screen depends on the raw position: hover
    # highlighting repaints when the hovered ID changes, which is discrete and
    # rare. Repainting per mouse-move would re-render the user's entire 3D
    # scene sixty times a second to change nothing — which was risk #7.
    def cursor_lp=(pair)
      @cursor_lp = pair
    end

    # ------------------------------------------------------------- tooltip

    # Start the dwell for `id`, or clear it when `id` is nil.
    #
    # The DEADLINE lives here and the timer that wakes us lives in the Tool,
    # because arming a dwell is state and `UI.start_timer` is a side effect —
    # and because Session is the thing every surface can see.
    def arm_tooltip(id)
      return false if id == @tooltip_id

      @tooltip_id = id
      @tooltip_deadline = id.nil? ? nil : Render::Perf.now + Metrics::TOOLTIP_DWELL_S
      true
    end

    # @return [Boolean] the dwell has elapsed and the tooltip should be drawn
    def tooltip_due?
      return false unless Settings.tooltips_visible
      return false if @tooltip_deadline.nil? || @tooltip_id.nil?

      Render::Perf.now >= @tooltip_deadline
    end

    # ---------------------------------------------------------------- layout

    # Fields are populated as their milestone lands. Copying a Setting in
    # before anything reads it would make tc_settings_audit think the key has
    # a consumer, which is the one illusion that audit exists to prevent.
    def layout_input
      Render::Layout::Input.new(
        :target => @target,
        :machine_state => @tool_state,
        :hover_id => @hover_id,
        :active_dim => @active_dim,
        :dragging_handle_id => @dragging_handle_id,
        :cursor_lp => @cursor_lp,
        :show_dimensions => Settings.show_dimensions,
        :handles_visible => Settings.handles_visible,
        :handle_set => Settings.handle_set,
        :text_size => Metrics.text_size(Settings.dim_text_size),
        :snap_ticks => snap_ticks,
        :tooltips_visible => tooltip_due?,
        :reference_values => reference_values,
        :epoch => @epoch
        # axis_lock and origin_mode are deliberately NOT copied here. Nothing
        # the LAYOUT draws depends on them — Interact::Gesture reads them
        # straight from Settings, because the modifier keys override them for
        # the duration of one drag and the override must never be persisted.
      )
    end

    # The snap grid, memoised on the epoch.
    #
    # `layout_input` is built on EVERY frame, not only on the frames that
    # rebuild, so anything expensive in it is per-frame garbage — and a 400-tick
    # grid across three axes is twelve hundred Floats sixty times a second to
    # describe numbers that did not change. Every reason the grid could move
    # (a scale, a settings change, a new target) goes through #invalidate and
    # therefore bumps the epoch, so the memo cannot go stale.
    #
    # nil, not an empty hash, when snapping is off: the renderer must be able
    # to tell "no ticks on this axis" from "snapping is not on".
    def snap_ticks
      return @snap_ticks if @snap_epoch == @epoch

      @snap_epoch = @epoch
      @snap_ticks = Model::Snapping.tick_table(self)
    end

    # ------------------------------------------------------- reference dims

    # Marked dirty by ModelBinding, rescanned HERE and only when a frame asks.
    #
    # The distinction matters because the scan is the most expensive thing in
    # the extension — up to `REF_DIM_BUDGET_S` walking the active context — and
    # the events that dirty it (an entity added, a transaction committed) arrive
    # in bursts while the user may have no dimension on screen to show the
    # result on. So the observer sets a flag and the renderer pays the bill,
    # once, on the first frame that actually needs the numbers.
    def mark_reference_dirty!
      @reference_dirty = true
      @reference_values = nil
    end

    def reference_rows
      return @reference_rows if !@reference_dirty && @reference_rows

      @reference_dirty = false
      @reference_values = nil
      @reference_rows = Model::ReferenceDims.rows(@target)
    end

    # Snap candidates and ghost ticks read the same numbers, so a mark the user
    # aims at is a mark the drag lands on.
    #
    # Memoised alongside the rows for the same reason `snap_ticks` is memoised
    # on the epoch: `layout_input` is built on EVERY frame, and sorting and
    # de-duplicating two hundred Floats sixty times a second to arrive at the
    # same list is per-frame garbage describing numbers that did not change.
    def reference_values
      @reference_values ||= Model::ReferenceDims.values(reference_rows)
    end

    # THE single invalidation entry point.
    def invalidate(*reasons)
      reasons = [:frame] if reasons.empty?
      @epoch += 1
      tiers = reasons.flat_map { |reason| TIERS.fetch(reason, %i[frame]) }.uniq
      @layout.invalidate!(*tiers)
      view = active_view
      Render::Repaint.request(view, reasons.first) if view
      @on_change.emit(reasons)
      true
    rescue StandardError => e
      Log.exception('Session.invalidate', e)
      false
    end

    # --------------------------------------------------------- diagnostics

    # A subsystem gave up (the glyph asset would not load, the tessellator
    # raised). Recorded once per kind, reported in diagnostics, never shown as
    # a dialog — the feature has already degraded gracefully by the time this
    # is called.
    def note_degraded(kind, reason)
      return false if @degraded.key?(kind)

      @degraded[kind] = reason.to_s
      Log.warn("degraded #{kind}: #{reason}")
      true
    end

    def degraded?
      !@degraded.empty?
    end

    def diagnostics
      {
        :tool_state => @tool_state,
        :epoch => @epoch,
        :target => @target ? @target.to_s : nil,
        :status_reason => @status_reason,
        :hover_id => @hover_id,
        :layout_dirty => @layout.dirty_tiers,
        :hit_regions => @layout.registry.size,
        :breaker => @breaker.failures,
        :degraded => @degraded.dup,
        :perf_ms => Render::Perf.average.round(2)
      }
    end
  end
end

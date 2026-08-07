# frozen_string_literal: true

module HtuScalePlusPlus
  module App
    # ONE OWNER FOR EVERY OBSERVER, and the only thing that keeps a Session in
    # step with the model underneath it.
    #
    # A binding is created per model and holds the six observers, the coalescing
    # timer and the overlay. Nothing else in the extension calls `add_observer`.
    #
    # COALESCING IS THE WHOLE DESIGN. A single user action — select a group,
    # undo a scale, open a component — fires observers in bursts: a bulk change
    # plus an added plus a removed, or a transaction commit for every entity
    # touched. Each callback appends a reason and schedules ONE zero-delay
    # `UI.start_timer`, which fires after the stack has unwound and after any
    # enclosing transaction has committed. Doing the work in the callback
    # instead would mean re-resolving the target forty times for one click, from
    # inside somebody else's operation, where editing the model is forbidden.
    module ModelBinding
      REASONS = {
        :selection => %i[selection],
        :target => %i[target],
        :context => %i[target],
        :units => %i[units],
        :theme => %i[theme],
        :settings => %i[settings],
        :reference => %i[target]
      }.freeze

      class Entry
        attr_reader :model, :session

        def initialize(model)
          @model = model
          @session = Session.for(model)
          @pending = []
          @scheduled = false
          @observers = {}
          @taking_over = false
        end

        # ---------------------------------------------------------- observers

        def install
          watch(:selection, @model.selection, Observers::Selection.new(self))
          watch(:model, @model, Observers::Model.new(self))
          watch(:entities, @model.active_entities, Observers::Entities.new(self))
          watch(:units, options_provider('UnitsOptions'), Observers::Units.new(self))
          watch(:rendering, rendering_options, Observers::Rendering.new(self))
          watch(:tools, tools, Observers::Tools.new(self))
          self
        end

        # `model.entities` goes deaf the moment the user opens a group, so the
        # Entities observer is bound to `active_entities` and REBOUND whenever
        # the active path changes. Unconditionally, never early-returning on
        # "already installed": the collection object is different, and a binding
        # that skipped the rebind would leave the observer attached to the
        # collection the user just left.
        def rebind_entities
          drop(:entities)
          watch(:entities, @model.active_entities, Observers::Entities.new(self))
          target = @session.target
          target.refresh_edit_tf! if target && target.valid?
          true
        rescue StandardError => e
          Log.exception('ModelBinding.rebind_entities', e)
          false
        end

        def uninstall
          @observers.keys.each { |key| drop(key) }
          @observers = {}
          self
        end

        # ------------------------------------------------------------ refresh

        # Append a reason and make sure exactly one timer is in flight.
        def request_refresh(reason)
          @pending << reason unless @pending.include?(reason)
          return true if @scheduled

          @scheduled = true
          @timer = UI.start_timer(0, false) { flush }
          true
        rescue StandardError => e
          # A timer we could not schedule would leave @scheduled true forever
          # and the HUD frozen, so fall back to doing it now: worse for the
          # burst, survivable, and it never happens twice for the same reason.
          Log.exception('ModelBinding.request_refresh', e)
          @scheduled = false
          flush
        end

        def flush
          @scheduled = false
          reasons = @pending
          @pending = []
          return false if reasons.empty?

          HtuScalePlusPlus.guard('ModelBinding.flush', false) { refresh!(reasons) }
        end

        def refresh!(reasons)
          return false unless valid?

          # Our OWN gesture must not re-resolve the target mid-drag: Applier
          # clears the marker before commit_operation, so the post-commit
          # snapshot still fires and only the frames inside the drag are skipped.
          return false if Model::Applier.in_gesture?

          @session.breaker.reset! if reasons.include?(:selection)
          @session.refresh_target! if resolve?(reasons)
          # MARKED DIRTY, never rescanned here. The scan costs up to 100 ms and
          # the user may not have a dimension on screen to show it on; Session
          # runs it lazily the next time a frame actually asks.
          @session.mark_reference_dirty!
          @session.invalidate(*reasons.flat_map { |r| REASONS.fetch(r, [:frame]) }.uniq)
          push_to_dialogs(reasons)
          true
        end

        # ------------------------------------------------------- the takeover

        # SketchUp's own Scale tool has just become active (D74). Schedule the
        # swap; never perform it here.
        #
        # `select_tool` inside a ToolsObserver callback re-enters the tool stack
        # while SketchUp is in the middle of changing it, which is the same
        # class of mistake as editing the model from an observer. One zero-delay
        # timer, and the swap happens after the stack has unwound.
        def native_scale_activated
          return false unless Settings.replace_native_scale_tool
          # Already ours. Belt-and-braces against a host that reports a Ruby
          # tool under the native tool's name, which would otherwise be an
          # infinite ladder of tools each replacing the last.
          return false if @taking_over || @session.tool_state == :active

          @taking_over = true
          UI.start_timer(0, false) { take_over_native_scale }
          true
        rescue StandardError => e
          Log.exception('ModelBinding.native_scale_activated', e)
          @taking_over = false
          false
        end

        # WE DO NOT ALWAYS TAKE IT. The native tool can scale things we cannot —
        # loose faces and edges, several objects at once, geometry inside a
        # locked group. Hijacking the button for those would REMOVE a capability
        # the user already had, which is worse than not having ours. So the
        # takeover asks the resolver the same question the tool would, and steps
        # aside when the answer is no.
        def take_over_native_scale
          @taking_over = false
          return false unless valid?
          return false unless Settings.replace_native_scale_tool
          return false if @session.tool_state == :active

          if Model::TargetResolver.from_selection(@model).nil?
            Log.debug("native scale kept: #{Model::TargetResolver.reason}")
            return false
          end

          @model.select_tool(Interact::ScaleTool.new(@session))
          true
        rescue StandardError => e
          Log.exception('ModelBinding.take_over_native_scale', e)
          false
        end

        # An entity id, not an entity: by the time onElementRemoved fires the
        # object is gone. Target caches its id at acquisition for exactly this.
        def element_removed(entity_id)
          target = @session.target
          if target && target.entity_id == entity_id
            @session.target = nil
            request_refresh(:selection)
          else
            request_refresh(:reference)
          end
          true
        rescue StandardError
          request_refresh(:selection)
        end

        def valid?
          !@model.nil? && @model.valid?
        rescue StandardError
          false
        end

        private

        def resolve?(reasons)
          reasons.include?(:selection) || reasons.include?(:context)
        end

        # A dialog showing a stale target is worse than one showing none: the
        # user reads a size, types against it, and applies to something else.
        def push_to_dialogs(reasons)
          return false unless Dialogs::Host.dialogs.any? { |_k, d| !d.nil? }

          Dialogs::Host.broadcast('target', Dialogs::Host.send(:target_state))
          Dialogs::Host.broadcast('settings', Dialogs::SettingsDialog.snapshot) if
            reasons.include?(:settings)
          true
        rescue StandardError
          false
        end

        def watch(key, subject, observer)
          return false if subject.nil?

          subject.add_observer(observer)
          @observers[key] = [subject, observer]
          true
        rescue StandardError => e
          Log.warn("observer #{key} failed: #{e.class}: #{e.message}")
          false
        end

        def drop(key)
          subject, observer = @observers.delete(key)
          return false if subject.nil?

          subject.remove_observer(observer)
          true
        rescue StandardError
          false
        end

        def options_provider(name)
          @model.options[name]
        rescue StandardError
          nil
        end

        def rendering_options
          @model.rendering_options
        rescue StandardError
          nil
        end

        def tools
          @model.tools
        rescue StandardError
          nil
        end
      end

      class << self
        def entries
          @entries ||= {}
        end

        def [](model)
          entries[model]
        end

        # Idempotent, and called from five places for that reason: three
        # AppObserver callbacks, onExtensionsLoaded, and an explicit call in
        # boot — because `onOpenModel` does NOT fire for a model opened by
        # double-click or from the command line, which is how most sessions
        # start (§6.3).
        def attach(model)
          return nil if model.nil?

          existing = entries[model]
          if existing && existing.valid?
            reattach(existing)
            return existing
          end

          entry = Entry.new(model)
          entries[model] = entry
          entry.install
          Interact::OverlayInstaller.ensure(model, entry.session)
          entry.request_refresh(:selection)
          entry
        rescue StandardError => e
          Log.exception('ModelBinding.attach', e)
          nil
        end

        # On Windows, File ▸ New and File ▸ Open reuse the SAME Sketchup::Model
        # object while resetting `model.overlays` and swapping the entities
        # collection underneath us. So a second attach to a model we already
        # know is not a no-op: the overlay has to go back on and the Entities
        # observer has to be rebound, or the extension is silently dead for the
        # rest of the session.
        def reattach(entry)
          entry.rebind_entities
          Interact::OverlayInstaller.ensure(entry.model, entry.session)
          entry.request_refresh(:selection)
          entry
        end

        def detach(model)
          entry = entries.delete(model)
          return false if entry.nil?

          Interact::OverlayInstaller.sample_enabled(model)
          entry.uninstall
          Session.forget(model)
          true
        end

        # Every bound model, on a settings change. One subscriber, installed by
        # App::Boot, rather than one per model: Settings is process-wide and a
        # per-model subscriber would fire N times for one checkbox.
        def refresh_all(reason = :settings)
          entries.each_value { |entry| entry.request_refresh(reason) }
          true
        end

        def shutdown
          entries.keys.each { |model| Interact::OverlayInstaller.sample_enabled(model) }
          entries.each_value(&:uninstall)
          @entries = {}
          true
        rescue StandardError => e
          Log.exception('ModelBinding.shutdown', e)
          false
        end

        # Test seam and development reload.
        def forget!
          @entries = {}
          self
        end
      end
    end
  end
end

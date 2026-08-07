# frozen_string_literal: true

module HtuScalePlusPlus
  module App
    # Every observer in the extension, and every one of them is four lines.
    #
    # NO CALLBACK EVER DOES WORK. Each one calls `binding.request_refresh(reason)`
    # and returns. Three API facts force this and all three are load-bearing:
    # observer events raised inside a transaction are queued until
    # `commit_operation`, so we may be arbitrarily deep inside somebody else's
    # operation when one arrives; editing the model from an observer is
    # documented as forbidden; and several of these fire in bursts of dozens for
    # a single user action. `request_refresh` coalesces the burst into one
    # zero-delay timer, which runs after the stack has unwound.
    #
    # The Tool holds NO observers. A SelectionObserver holding a dead Tool is a
    # crash on the next click, and it is the reason `Interact::SelectionWatcher`
    # and `DragContext` were deleted from the design rather than ported.
    module Observers
      # A `Sketchup::*Observer` base class only exists to be subclassed; the API
      # duck-types the object it is handed. Subclassing where the constant
      # exists keeps the SketchUp cops happy and costs nothing where it does not.
      def self.base(name)
        Sketchup.const_defined?(name) ? Sketchup.const_get(name) : Object
      end

      # THE SELECTION RULES, implemented literally.
      #
      # `onSelectionBulkChange` and `onSelectionCleared` are the PRIMARY pair:
      # the native Select tool fires bulk-change even when the user clicks one
      # entity, and Added/Removed may never fire at all. All six funnel to the
      # same place, so it does not matter which arrives.
      class Selection < base(:SelectionObserver)
        def initialize(binding)
          super()
          @binding = binding
        end

        def onSelectionBulkChange(_selection) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:selection)
        end

        def onSelectionCleared(_selection) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:selection)
        end

        def onSelectionAdded(_selection, _entity) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:selection)
        end

        def onSelectionRemoved(_selection, _entity) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:selection)
        end

        # The API dispatches this misspelling on some versions and the correct
        # spelling on others. Aliasing both is cheaper than finding out which.
        alias onSelectedRemoved onSelectionRemoved
      end

      class Model < base(:ModelObserver)
        def initialize(binding)
          super()
          @binding = binding
        end

        # The user opened or closed a group. Our transformation is relative to
        # the context, so the whole projection has moved — and `model.entities`
        # has just gone deaf, which is what `rebind_entities` is for.
        def onActivePathChanged(_model) # rubocop:disable Naming/MethodName
          @binding.rebind_entities
          @binding.request_refresh(:context)
        end

        def onTransactionCommit(_model) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:target)
        end

        def onTransactionUndo(_model) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:target)
        end

        def onTransactionRedo(_model) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:target)
        end

        def onPreSaveModel(_model) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:target)
        end
      end

      # Bound to `model.active_entities`, NOT `model.entities` — and rebound on
      # `onActivePathChanged`, because the collection object changes the moment
      # the user opens a group, and nested scaling is exactly where this matters.
      class Entities < base(:EntitiesObserver)
        def initialize(binding)
          super()
          @binding = binding
        end

        # This yields an entity_id and nothing else: by the time it fires the
        # entity is gone and `entity.entityID` raises. Target caches its id at
        # acquisition so the comparison is Integer to Integer.
        def onElementRemoved(_entities, entity_id) # rubocop:disable Naming/MethodName
          @binding.element_removed(entity_id)
        end

        def onElementModified(_entities, _entity) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:target)
        end

        def onElementAdded(_entities, _entity) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:reference)
        end
      end

      # THE ENTRY POINT (D74). The user pressed Scale — the native toolbar
      # button, the S key, or Tools ▸ Scale — and we take the tool over.
      #
      # This is the only observer whose callback is not a refresh, and it obeys
      # the same law for the same reason: `select_tool` from inside a
      # ToolsObserver callback re-enters the tool stack while SketchUp is
      # halfway through changing it. The binding defers it to a timer.
      #
      # The name is matched against a CONSTANT rather than a pattern, and every
      # tool change is logged at debug level. If a host ever reports the native
      # scale tool under another name, the takeover silently stops working —
      # and the only way to find out is to be able to read what it actually
      # said. `Actions[:diagnostics]` prints the log path.
      class Tools < base(:ToolsObserver)
        NATIVE_SCALE = 'ScaleTool'

        def initialize(binding)
          super()
          @binding = binding
        end

        def onActiveToolChanged(_tools, tool_name, *_rest) # rubocop:disable Naming/MethodName
          Log.debug("tool activated: #{tool_name.inspect}")
          return true unless tool_name.to_s == NATIVE_SCALE

          @binding.native_scale_activated
        end
      end

      # The model's display units changed, so every label in the extension is
      # now wrong. Nothing needs recomputing — only reformatting — which is why
      # this is its own reason rather than folded into :settings.
      class Units < base(:OptionsProviderObserver)
        def initialize(binding)
          super()
          @binding = binding
        end

        def onOptionsProviderChanged(_provider, _name) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:units)
        end
      end

      # A dark style leaves a white halo on white, so the two-pass stroke has to
      # be re-decided when the background changes.
      class Rendering < base(:RenderingOptionsObserver)
        def initialize(binding)
          super()
          @binding = binding
        end

        def onRenderingOptionsChanged(_options, _type) # rubocop:disable Naming/MethodName
          @binding.request_refresh(:theme)
        end
      end

      # ONE of these, process-wide, owned by App::Boot.
      class App < base(:AppObserver)
        # `onOpenModel` does NOT fire for a model opened by double-clicking a
        # .skp or from the command line, so this is not optional: without it the
        # very first model of a session is the one we never bind to.
        def expectsStartupModelNotifications # rubocop:disable Naming/MethodName
          true
        end

        def onNewModel(model) # rubocop:disable Naming/MethodName
          ModelBinding.attach(model)
        end

        def onOpenModel(model) # rubocop:disable Naming/MethodName
          ModelBinding.attach(model)
        end

        def onActivateModel(model) # rubocop:disable Naming/MethodName
          ModelBinding.attach(model)
        end

        def onExtensionsLoaded # rubocop:disable Naming/MethodName
          ModelBinding.attach(Sketchup.active_model)
        end

        # Last chance to record whether the user left our overlay switched on.
        def onQuit
          ModelBinding.shutdown
        end
      end
    end
  end
end

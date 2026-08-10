# frozen_string_literal: true

module HtuScalePlusPlus
  # Everything that happens ONCE, per SketchUp session.
  #
  # It lives in app/ at L7 rather than in main.rb because it names the whole
  # application layer — menus, toolbar, observers, dialogs — and main.rb is the
  # load chain and nothing else. Two files with one job each beats one file that
  # both orders the requires and decides what a session is.
  #
  # NOTHING HERE MAY RAISE INTO SKETCHUP'S EXTENSION LOAD PASS. A raise there
  # aborts the pass and can take unrelated extensions down with it: a HtuScalePlusPlus
  # that does not appear is bad, and a session missing five other vendors'
  # extensions because of us is worse.
  #
  # EVERY INSTALL IS IDEMPOTENT AND INDEPENDENT. SketchUp offers no way to
  # remove a menu item, a toolbar or a context-menu handler, so a development
  # reload that installed twice would leave two of everything until restart.
  # And each surface is guarded on its own: a toolbar that will not build must
  # not take the menu down with it.
  module Boot
    # The settings whose change has to be PUSHED into the logger, which cannot
    # read them itself — `Settings.get` logs on its error path, so a Log that
    # read Settings would recurse the first time a preference failed to decode.
    LOG_KEYS = %i[log_level log_to_file].freeze
  end

  class << self
    def booted?
      @booted ? true : false
    end

    def boot
      return false if @booted

      # Safe defaults FIRST: reading a preference can itself log, so the logger
      # has to be usable before Settings is touched.
      Log.start(:level => Log::DEFAULT_LEVEL, :to_file => false)
      Settings.load!
      apply_log_settings
      watch_settings
      install_ui
      install_app_observer
      bind_active_model
      Log.info("boot #{PLUGIN_NAME} #{PLUGIN_VERSION} — #{Platform.describe}")
      @booted = true
    rescue StandardError => e
      Log.exception('HtuScalePlusPlus.boot', e)
      false
    end

    # Called from AppObserver#onQuit and by a development reload. Detaching is
    # not housekeeping: `sample_enabled` runs here, and it is the last chance to
    # record whether the user left our overlay switched on (§6.3).
    def shutdown
      Dialogs::Host.close_all
      App::ModelBinding.shutdown
      Log.info('shutdown')
      true
    rescue StandardError => e
      Log.exception('HtuScalePlusPlus.shutdown', e)
      false
    end

    def apply_log_settings
      Log.configure(:level => Settings.log_level, :to_file => Settings.log_to_file)
    end

    # The one direction Settings and Log are allowed to be coupled in: pushed,
    # never pulled. One subscriber, process-wide — Settings is not per-model, so
    # a per-model subscriber would fire N times for one checkbox.
    def watch_settings
      Settings.on_change.subscribe do |name, _value|
        apply_log_settings if Boot::LOG_KEYS.include?(name)
        App::ModelBinding.refresh_all(:settings)
        Dialogs::Host.broadcast('settings', Dialogs::SettingsDialog.snapshot)
      end
    end

    # The three command surfaces plus the two dialogs, installed ONCE.
    #
    # Since D43 removed the pet toolbar, the command surfaces are the ONLY route
    # to axis lock, origin mode, reset and scale-to-parent.
    def install_ui
      return false if @ui_installed

      wire_hooks
      guard('Menus.install') { App::Menus.install }
      guard('ContextMenu.install') do
        Interact::ContextMenu.install { Session.for(Sketchup.active_model) }
      end
      @ui_installed = true
    end

    def ui_installed?
      @ui_installed ? true : false
    end

    # The injected seams, SEPARATE from install_ui because a reload has to redo
    # them and must not redo the menu. `Actions.forget!` drops the dialog hook
    # along with the registry, so a reload that skipped this would leave
    # `Add...` opening nothing at all — silently, since the default hook
    # returns false rather than raising.
    def wire_hooks
      Dialogs::Host.resolver = -> { Session.for(Sketchup.active_model) }
      Interact::Actions.dialogs = {
        # The context is how a dialog opened FROM a gesture learns what the
        # gesture was about — which dimension was right-clicked (D99). L5 has
        # the answer and may not name L6, so it travels through here.
        :open => ->(kind, context = nil) { Dialogs::Host.open(kind, context) },
        :open? => ->(kind) { Dialogs::Host.open?(kind) }
      }
      true
    end

    # RELOAD THE WHOLE EXTENSION IN PLACE (D103).
    #
    # Development only, and it exists because the alternative is restarting
    # SketchUp — which means reopening the model, reselecting the object and
    # re-entering the state that showed the bug.
    #
    # WHAT IT MUST NOT DO IS REINSTALL THE UI. SketchUp cannot remove a menu
    # item or a context-menu handler, so two installs leave two of every menu
    # entry until restart — and three after the next reload.
    #
    # That is defended TWICE, which the trip proved: forcing `install_ui` to run
    # again changed nothing, because `App::Menus.install` and
    # `ContextMenu.install` are each idempotent on their own memo. So the real
    # rule is not "do not call install_ui" — it is that `forget_memos` must
    # never clear THOSE two memos. They do not record a cache; they record that
    # something was installed which cannot be uninstalled.
    #
    # The menu items themselves keep working because every one of them calls
    # through a CONSTANT — `Actions.invoke(id, session)` — resolved at click
    # time. A block that had captured an Action object would go on running the
    # code you just replaced.
    #
    # @return [Integer, false] how many files were reloaded
    def reload!
      guard('reload.tool') { Sketchup.active_model.select_tool(nil) }
      shutdown
      count = reload_files
      forget_memos
      wire_hooks
      App::ModelBinding.attach(Sketchup.active_model)
      Log.info("reload #{PLUGIN_VERSION} — #{count} files")
      count
    rescue StandardError => e
      Log.exception('HtuScalePlusPlus.reload!', e)
      false
    end

    # `load`, not `Sketchup.require`: require remembers what it has seen and a
    # second call is a no-op, which is the exact opposite of what is wanted
    # here.
    #
    # THIS PRINTS "already initialized constant" — once per frozen constant in
    # the extension, which is a lot. That is expected and it is not silenced:
    # the only switch that would silence it is `$VERBOSE`, `rake verify` and
    # `tc_syntax_27` both reject a global variable anywhere in src/ because a
    # Warehouse reviewer greps for exactly that, and a developer convenience is
    # not worth a rule that exists to keep the extension shippable. Scroll past
    # them; the line that matters is the one that is not a warning.
    def reload_files
      FILES.each { |name| load "#{File.join(PATH, name)}.rb" }
      FILES.size
    end

    # Every memo in the extension, because a memo built by the old code is the
    # one thing a reload cannot see. NOT `ContextMenu.forget!` and NOT
    # `@ui_installed`: those two record that something was installed which
    # cannot be uninstalled, and clearing them is how you get two of it.
    def forget_memos
      Settings.forget_cache!
      Settings.load!
      Session.reset_all!
      App::Commands.forget!
      App::ModelBinding.forget!
      Interact::Actions.forget!
      Interact::Cursors.forget!
      Interact::Modifiers.forget!
      Dialogs::Host.forget!
      Dialogs::AddSizesDialog.forget!
      Model::Baseline.clear_memo!
      Model::Applier.forget_all!
      Model::Favorites.forget!
      Render::Text::Renderer.forget!
      Render::Repaint.reset!
      true
    end

    def install_app_observer
      return false if @app_observer

      @app_observer = App::Observers::App.new
      Sketchup.add_observer(@app_observer)
      true
    rescue StandardError => e
      Log.exception('HtuScalePlusPlus.install_app_observer', e)
      @app_observer = nil
      false
    end

    # `onOpenModel` does NOT fire for a model opened by double-clicking a .skp
    # or from the command line, and `onExtensionsLoaded` arrives only if the
    # AppObserver was installed in time. This is the belt to those braces, and
    # without it the very first model of a session is the one we never bind to.
    def bind_active_model
      App::ModelBinding.attach(Sketchup.active_model)
      true
    rescue StandardError => e
      Log.exception('HtuScalePlusPlus.bind_active_model', e)
      false
    end
  end
end

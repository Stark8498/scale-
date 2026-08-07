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

      Dialogs::Host.resolver = -> { Session.for(Sketchup.active_model) }
      Interact::Actions.dialogs = { :open => ->(kind) { Dialogs::Host.open(kind) },
                                    :open? => ->(kind) { Dialogs::Host.open?(kind) } }
      guard('Menus.install') { App::Menus.install }
      guard('Toolbar.install') { App::Toolbar.install }
      guard('ContextMenu.install') do
        Interact::ContextMenu.install { Session.for(Sketchup.active_model) }
      end
      @ui_installed = true
    end

    def ui_installed?
      @ui_installed ? true : false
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

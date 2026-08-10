# frozen_string_literal: true

require_relative '../support/su_stub'

# The whole chain loads, boots, and installs its three command surfaces.
#
# main.rb is required HERE, at file scope, because requiring it runs the load
# pass and boot exactly as SketchUp would. What boot built is captured
# immediately, before any test resets the UI double — and it cannot simply be
# rebuilt afterwards, because installing twice is precisely what boot refuses
# to do.
HtuTest.reset!
require HtuTest.src('main')

class TcBoot < Minitest::Test
  BOOT_MENU = UI.menus['Extensions']
  BOOT_TOOLBARS = UI.toolbars.dup
  BOOT_CONTEXT_HANDLERS = UI.context_menu_handlers.size
  BOOT_SUBSCRIBERS = HtuScalePlusPlus::Settings.on_change.count
  BOOT_APP_OBSERVERS = Sketchup.app_observers.dup
  BOOT_BOUND = HtuScalePlusPlus::App::ModelBinding.entries.size

  def setup
    Sketchup.reset_test_state!
    HtuScalePlusPlus::Settings.forget_cache!
    HtuScalePlusPlus::Settings.on_change.clear!
    HtuScalePlusPlus::Log.start(:level => 'error', :to_file => false)
    # boot registered this at load; restore it so the propagation test does not
    # depend on which suite minitest happened to run first.
    HtuScalePlusPlus.watch_settings
  end

  def test_boot_completed
    assert(HtuScalePlusPlus.booted?)
  end

  # A development reload requires main.rb again; a second boot must not add a
  # second menu item or a second settings subscriber.
  def test_boot_is_idempotent
    refute(HtuScalePlusPlus.boot)
  end

  def test_the_load_chain_published_every_constant
    %w[
      Error StateError Platform Px Metrics Palette Signal Log DrawBreaker
      Settings JsonStore
      Geo::Vec2 Geo::OrientedBox
      Model::Baseline Model::Target Model::TargetResolver Model::Solver
      Model::Applier Model::ReferenceDims Model::Favorites Model::FavoritesCsv
      Render::Text::Flatten Render::Text::Tess Render::Text::Cache
      Interact::OverlayInstaller Interact::ScaleOverlay
      Dialogs::Host Dialogs::SettingsDialog Dialogs::FavoritesDialog
      App::Observers App::ModelBinding
    ].each do |name|
      assert(HtuScalePlusPlus.const_defined?(name), "HtuScalePlusPlus::#{name} did not load")
    end
  end

  def test_files_and_the_source_tree_agree
    on_disk = Dir.glob(File.join(HtuScalePlusPlus::PATH, '**', '*.rb'))
                 .map { |f| f.sub("#{HtuScalePlusPlus::PATH}/", '').sub(/\.rb\z/, '') } - ['main']
    assert_equal(on_disk.sort, HtuScalePlusPlus::FILES.sort)
  end

  # ---------------------------------------------------------- the surfaces

  # Since D43 removed the pet toolbar these three are the ONLY route to axis
  # lock, origin mode, reset and scale-to-parent. If any of them fails to
  # install, the extension loads and does nothing the user can reach.

  def test_the_extensions_menu_carries_every_menu_action
    refute_nil(BOOT_MENU, 'nothing was added to the Extensions menu')
    submenu = BOOT_MENU.submenus[HtuScalePlusPlus::PLUGIN_NAME]
    refute_nil(submenu, "no #{HtuScalePlusPlus::PLUGIN_NAME} submenu")
    wanted = HtuScalePlusPlus::Interact::Actions::MENU.compact
                                               .map { |id| HtuScalePlusPlus::Interact::Actions[id].label }
    assert_equal(wanted, submenu.titles)
  end

  # ------------------------------------------------------- reload (D103)

  # THE THING A RELOAD MUST NOT DO. SketchUp cannot remove a menu item or a
  # context-menu handler, so reinstalling either leaves two of everything until
  # restart — and three after the next reload.
  #
  # It survives because `@ui_installed` is an instance variable of the module
  # OBJECT and `load` re-executes a file's body without touching them. That is
  # load-bearing rather than lucky, so it is asserted.
  def test_a_reload_does_not_install_the_menu_a_second_time
    # Installed HERE rather than read off the boot-time snapshot: HtuTest.reset!
    # clears UI state between cases, so the menu boot built is long gone by the
    # time this runs in the full suite.
    submenu = HtuScalePlusPlus::App::Menus.install
    HtuScalePlusPlus::Interact::ContextMenu.install { nil }
    before = submenu.items.size
    handlers = UI.context_menu_handlers.size
    assert(HtuScalePlusPlus.reload!)
    assert(HtuScalePlusPlus.ui_installed?, 'the reload forgot that the UI is up')
    after = UI.menu('Extensions').submenus[HtuScalePlusPlus::PLUGIN_NAME].items.size
    assert_equal(before, after, 'the menu was installed twice')
    assert_equal(handlers, UI.context_menu_handlers.size, 'a second context-menu handler')
    # THE RULE UNDER IT, asserted directly. Forcing `install_ui` to run again
    # changes nothing — both installs are idempotent on their own memo — so
    # what actually protects the menu is that the reload leaves those two memos
    # alone. A memo cleared here is a duplicate menu on the next install.
    assert_same(submenu, HtuScalePlusPlus::App::Menus.install,
                'the reload dropped the memo that stops a second menu')
    assert(HtuScalePlusPlus::Interact::ContextMenu.installed?,
           'the reload forgot that the context-menu handler is already attached')
  end

  # `Actions.forget!` drops the dialog hook along with the registry, and the
  # default hook returns false rather than raising — so a reload that did not
  # rewire would leave `Add...` opening nothing, silently.
  def test_a_reload_rewires_the_injected_hooks
    HtuScalePlusPlus::Interact::Actions.forget!
    assert(HtuScalePlusPlus.reload!)
    opened = HtuScalePlusPlus::Interact::Actions.dialogs[:open].call(:add_sizes, :axis => 1)
    assert(opened, 'the dialog hook was not rewired')
    refute_nil(HtuScalePlusPlus::Dialogs::Host.session, 'the session resolver was not rewired')
  end

  # A memo built by the old code is the one thing a reload cannot see through.
  def test_a_reload_drops_the_memos
    registry = HtuScalePlusPlus::Interact::Actions.registry
    assert(HtuScalePlusPlus.reload!)
    refute_same(registry, HtuScalePlusPlus::Interact::Actions.registry,
                'the action registry is still the one the old code built')
  end

  def test_a_reload_reloads_every_file_and_says_how_many
    assert_equal(HtuScalePlusPlus::FILES.size, HtuScalePlusPlus.reload!)
  end

  # ...and the count is not the gate. `Sketchup.require` would return the same
  # number and reload NOTHING, because require remembers what it has seen. This
  # proves the source was actually re-read: a method replaced in memory is gone
  # again afterwards.
  def test_a_reload_really_re_reads_the_source
    HtuScalePlusPlus::Units.define_singleton_method(:format) { |_inches| 'PATCHED' }
    assert_equal('PATCHED', HtuScalePlusPlus::Units.format(1.0))
    HtuScalePlusPlus.reload!
    refute_equal('PATCHED', HtuScalePlusPlus::Units.format(1.0),
                 'the files were never re-read')
  end

  # The active model has to come back bound, or the HUD is dead until the user
  # switches models.
  def test_a_reload_leaves_the_active_model_bound
    assert(HtuScalePlusPlus.reload!)
    refute_nil(HtuScalePlusPlus::Session.for(Sketchup.active_model))
  end

  # D101. Boot must not create one — asserted against the toolbars that existed
  # AT BOOT, because that is the moment the button would have appeared and no
  # later state can tell you whether it did.
  def test_boot_built_no_toolbar
    assert_empty(BOOT_TOOLBARS.select { |t| t.name == HtuScalePlusPlus::PLUGIN_NAME },
                 'the toolbar is back')
  end

  # ONE AppObserver, process-wide. A second would bind every model twice, which
  # means two of every observer and two refreshes for one click.
  def test_boot_installed_exactly_one_app_observer
    assert_equal(1, BOOT_APP_OBSERVERS.size)
    assert(BOOT_APP_OBSERVERS.first.expectsStartupModelNotifications)
  end

  # onOpenModel does NOT fire for a model opened by double-click or from the
  # command line, so boot binds the active model explicitly. Without it, the
  # very first model of a session is the one we never bind to.
  def test_boot_bound_the_model_that_was_already_open
    assert_equal(1, BOOT_BOUND)
  end

  # A dialog is L6 and the registry that opens it is L5, so boot injects the
  # hook. If it forgot, a dialog menu item would be there and do nothing.
  #
  # Still asserted while the two dialog actions are WITHDRAWN (D85), because
  # the injection is what has to survive the withdrawal intact — the day the
  # ids go back into `Actions::WITHDRAWN`'s empty array, this is the wiring
  # they land on, and a plumbing regression in between would be invisible.
  def test_boot_wired_the_dialogs_to_the_command_registry
    refute(HtuScalePlusPlus::Interact::Actions.dialogs[:open?].call(:settings))
    assert(HtuScalePlusPlus::Dialogs::Host.respond_to?(:open))
  end

  # WITHDRAWN has to mean unreachable, not just unlisted. An id left in the
  # registry is still `Actions.invoke`-able from a shortcut, from the Ruby
  # console, and from any surface added later.
  def test_the_withdrawn_dialog_actions_are_reachable_from_nowhere
    actions = HtuScalePlusPlus::Interact::Actions
    refute_empty(actions::WITHDRAWN)
    actions::WITHDRAWN.each do |id|
      assert_nil(actions[id], "#{id} is still in the registry")
      refute(actions.invoke(id, nil), "#{id} still runs")
      actions.surfaces.each do |surface, list|
        refute_includes(list, id, "#{id} is still on the #{surface}")
      end
      assert_nil(HtuScalePlusPlus::App::Commands.command(id), "#{id} still has a command")
    end
  end

  # Withdrawing an id leaves a hole where a separator used to make sense. The
  # install loops swallow the artefacts, so this can only ever be caught by
  # looking at the data itself.
  def test_no_surface_carries_a_stray_separator
    HtuScalePlusPlus::Interact::Actions.surfaces.each do |name, list|
      refute_nil(list.first, "#{name} starts with a separator")
      refute_nil(list.last, "#{name} ends with a separator")
      list.each_cons(2) do |a, b|
        refute(a.nil? && b.nil?, "#{name} has two separators in a row")
      end
    end
  end

  # The code is withdrawn, not deleted — that is what makes it one line to
  # restore. If someone "cleans up" by deleting the dialogs, this fails and
  # they have to make that a decision instead of a side effect.
  def test_the_withdrawn_dialogs_are_still_built_and_still_shipped
    assert(HtuScalePlusPlus::FILES.include?('dialogs/settings_dialog'))
    assert(HtuScalePlusPlus::FILES.include?('dialogs/favorites_dialog'))
    assert(HtuScalePlusPlus::Dialogs.const_defined?(:SettingsDialog))
    assert(HtuScalePlusPlus::Dialogs.const_defined?(:FavoritesDialog))
    %w[settings.html favorites.html].each do |page|
      assert(File.exist?(File.join(HtuScalePlusPlus::PATH, 'assets', 'html', page)), page)
    end
  end

  def test_one_context_menu_handler_and_only_one
    # SketchUp offers no way to REMOVE a context-menu handler, so a second
    # registration means every item appears twice for the rest of the session.
    # Captured at load. HtuTest.reset! clears the module's own flag so other
    # suites can exercise install/forget — that pair is tc_actions' job.
    assert_equal(1, BOOT_CONTEXT_HANDLERS)
  end

  def test_installing_a_surface_again_returns_the_existing_one
    refute_nil(HtuScalePlusPlus::App::Menus.install)
    assert_equal(1, UI.menus['Extensions'].submenus.size)
  end

  # Built from the constants rather than spelled out. The product name has
  # already changed once (D84) and a diagnostics banner is exactly the sort of
  # string that gets left behind saying the old one.
  def banner
    Regexp.new(Regexp.escape("#{HtuScalePlusPlus::PLUGIN_NAME} " \
                             "#{HtuScalePlusPlus::PLUGIN_VERSION}"))
  end

  # At log_level 'off' a gated write would record nothing while the status
  # line claimed otherwise. The user asked for this output, so it is a report,
  # not a log line.
  def test_diagnostics_appear_even_at_log_level_off
    HtuScalePlusPlus::Log.start(:level => 'off', :to_file => false)
    invoke_diagnostics
    refute_empty(HtuScalePlusPlus::Log.tail)
    assert_match(banner, HtuScalePlusPlus::Log.tail.join("\n"))
  end

  def test_diagnostics_report_the_facts_a_support_request_needs
    HtuScalePlusPlus::Log.start(:level => 'error', :to_file => false)
    invoke_diagnostics

    logged = HtuScalePlusPlus::Log.tail.join("\n")
    assert_match(banner, logged)
    assert_match(/Platform:/, logged)
    assert_match(/Px: host=SU/, logged)
    assert_match(/data_dir=/, logged)
    assert_match(/snap: off/, logged)
    assert_match(/axis_lock="free"/, logged)
    assert_match(Regexp.new(Regexp.escape(HtuScalePlusPlus::PLUGIN_NAME)), Sketchup.status_text.to_s)
  end

  # UI.messagebox appears exactly twice in the shipped extension — the
  # unsupported-version notice and a failed CSV import. Diagnostics is neither.
  def test_diagnostics_does_not_open_a_messagebox
    invoke_diagnostics
    assert_empty(UI.messageboxes)
  end

  def invoke_diagnostics
    session = HtuScalePlusPlus::Session.for(Sketchup.active_model)
    HtuScalePlusPlus::Interact::Actions.invoke(:diagnostics, session)
  end

  # ------------------------------------------------------------- log wiring

  def test_boot_subscribed_the_logger_to_settings
    assert_operator(BOOT_SUBSCRIBERS, :>=, 1)
  end

  def test_changing_the_log_level_setting_reconfigures_the_logger
    assert_equal('error', HtuScalePlusPlus::Log.level)
    HtuScalePlusPlus::Settings.log_level = 'debug'
    assert_equal('debug', HtuScalePlusPlus::Log.level)
    HtuScalePlusPlus::Settings.log_level = 'off'
    assert_equal('off', HtuScalePlusPlus::Log.level)
  end

  def test_changing_an_unrelated_setting_does_not_touch_the_logger
    HtuScalePlusPlus::Log.start(:level => 'debug', :to_file => false)
    HtuScalePlusPlus::Settings.axis_lock = 'z'
    assert_equal('debug', HtuScalePlusPlus::Log.level)
  end

  # A raise during SketchUp's extension load pass can abort the pass and take
  # unrelated extensions down with it. Boot swallows and logs instead.
  def test_boot_survives_an_unreadable_registry
    HtuScalePlusPlus.instance_variable_set(:@booted, false)
    Sketchup.raise_on_read_default = true
    HtuScalePlusPlus::Settings.forget_cache!

    assert_silent { HtuScalePlusPlus.boot }
    # Every key degraded to its declared default rather than to nil, so the
    # rest of the extension still has valid values to work with.
    assert_equal('free', HtuScalePlusPlus::Settings.axis_lock)
    assert_equal('small', HtuScalePlusPlus::Settings.dim_text_size)
  ensure
    Sketchup.raise_on_read_default = false
    HtuScalePlusPlus.instance_variable_set(:@booted, true)
    HtuScalePlusPlus::Settings.forget_cache!
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# App::ModelBinding and App::Observers — feature #18.
#
# THE THING UNDER TEST IS THE COALESCING, not the callbacks. Each observer is
# four lines and could not be much else; what can be wrong is everything around
# them — a burst of forty events doing forty target resolutions, a refresh
# firing inside somebody else's transaction, an Entities observer left bound to
# the collection the user just closed, a Session that outlives its model.
class TcObservers < Minitest::Test
  ModelBinding = HtuScalePlusPlus::App::ModelBinding
  Observers = HtuScalePlusPlus::App::Observers
  Session = HtuScalePlusPlus::Session

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new
  end

  def teardown
    ModelBinding.forget!
  end

  # ------------------------------------------------------------- fixtures

  def build_model(size = [10, 4, 2])
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(*size))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    entity = Sketchup::Group.new(definition, Geom::Transformation.new)
    model = Sketchup::Model.new
    model.active_view = @view
    model.entities = Sketchup::Entities.new([entity])
    model.selection = Sketchup::Selection.new([entity])
    [model, entity]
  end

  def attach
    model, entity = build_model
    entry = ModelBinding.attach(model)
    UI.fire_timers
    [entry, model, entity]
  end

  # -------------------------------------------------------------- attaching

  def test_attaching_installs_every_observer_and_resolves_the_target
    entry, model, = attach
    refute_nil(entry)
    assert_equal(1, model.selection.observers.size)
    assert_equal(1, model.observers.size)
    assert_equal(1, model.active_entities.observers.size)
    assert_equal(1, model.options['UnitsOptions'].observers.size)
    assert_equal(1, model.rendering_options.observers.size)
    assert(entry.session.target?)
  end

  def test_attaching_twice_does_not_install_twice
    _entry, model, = attach
    ModelBinding.attach(model)
    UI.fire_timers
    assert_equal(1, model.selection.observers.size)
    assert_equal(1, model.observers.size)
  end

  def test_one_binding_per_model
    entry, model, = attach
    assert_same(entry, ModelBinding[model])
    assert_same(entry.session, Session.for(model))
  end

  def test_detaching_removes_every_observer_and_forgets_the_session
    _entry, model, = attach
    assert(ModelBinding.detach(model))
    assert_empty(model.selection.observers)
    assert_empty(model.observers)
    assert_nil(ModelBinding[model])
    refute(Session.registry.key?(model), 'the session outlived its model')
  end

  # ------------------------------------------------------------- coalescing

  # A single click on the native Select tool fires bulk-change plus added plus
  # removed. Resolving the target three times for that would be three full
  # projections and three repaints for one user action.
  def test_a_burst_of_events_is_one_refresh
    entry, model, = attach
    resolves = count_resolves(entry) do
      model.selection.notify(:onSelectionBulkChange, model.selection)
      model.selection.notify(:onSelectionAdded, model.selection, nil)
      model.selection.notify(:onSelectionRemoved, model.selection, nil)
      model.selection.notify(:onSelectionCleared, model.selection)
      UI.fire_timers
    end
    assert_equal(1, resolves)
  end

  def test_no_callback_does_the_work_itself
    entry, model, = attach
    resolves = count_resolves(entry) do
      model.selection.notify(:onSelectionBulkChange, model.selection)
    end
    assert_equal(0, resolves, 'the callback resolved the target instead of scheduling')
    assert_equal(1, count_resolves(entry) { UI.fire_timers })
  end

  def count_resolves(entry, &block)
    session = entry.session
    count = 0
    original = session.method(:refresh_target!)
    session.define_singleton_method(:refresh_target!) do
      count += 1
      original.call
    end
    block.call
    session.singleton_class.send(:remove_method, :refresh_target!)
    count
  end

  # The misspelling really is dispatched on some versions.
  def test_the_misspelled_callback_is_aliased
    observer = Observers::Selection.new(fake_binding)
    assert_respond_to(observer, :onSelectedRemoved)
  end

  def fake_binding
    Object.new.tap do |o|
      o.define_singleton_method(:request_refresh) { |_r| true }
      o.define_singleton_method(:rebind_entities) { true }
    end
  end

  # ---------------------------------------------------------------- rules

  # Our OWN drag must not re-resolve mid-gesture. Applier clears the marker
  # BEFORE commit_operation, so the post-commit snapshot still lands.
  def test_our_own_gesture_is_not_interrupted
    entry, model, entity = attach
    HtuScalePlusPlus::Model::Applier.begin_gesture(entry.session.target, 'Scale')
    resolves = count_resolves(entry) do
      model.notify(:onTransactionCommit, model)
      UI.fire_timers
    end
    assert_equal(0, resolves)
    HtuScalePlusPlus::Model::Applier.cancel_gesture
    _ = entity
  end

  # onElementRemoved yields an id and nothing else — by the time it fires,
  # entity.entityID raises.
  # The target is dropped IMMEDIATELY, not on the timer. The frame between the
  # deletion and the coalesced refresh must not project an entity that is gone.
  def test_removing_the_target_clears_it_at_once
    entry, model, entity = attach
    entity.deleted = true
    model.selection.clear
    model.active_entities.notify(:onElementRemoved, model.active_entities, entity.entityID)
    refute(entry.session.target?, 'a deleted entity survived until the timer ran')
    UI.fire_timers
    refute(entry.session.target?)
  end

  def test_removing_something_else_leaves_the_target_alone
    entry, model, = attach
    model.active_entities.notify(:onElementRemoved, model.active_entities, 999_999)
    UI.fire_timers
    assert(entry.session.target?)
  end

  # model.entities goes deaf the moment the user opens a group, and nested
  # scaling is exactly where this matters.
  def test_opening_a_group_rebinds_the_entities_observer
    entry, model, = attach
    inner = Sketchup::Entities.new([])
    model.active_entities = inner
    model.notify(:onActivePathChanged, model)
    UI.fire_timers
    assert_equal(1, inner.observers.size, 'the observer did not follow the user into the group')
    assert_empty(model.entities.observers, 'and it did not stay on the collection they left')
    assert(entry.valid?)
  end

  # On Windows, File > New reuses the same Sketchup::Model while resetting
  # model.overlays. A reattach that early-returned would leave us silently dead.
  def test_reattaching_puts_the_overlay_back
    _entry, model, = attach
    installer = HtuScalePlusPlus::Interact::OverlayInstaller
    assert(installer.find(model), 'the first attach did not install one')
    model.overlays.each { |o| model.overlays.remove(o) }
    assert_nil(installer.find(model))
    ModelBinding.attach(model)
    UI.fire_timers
    refute_nil(installer.find(model), 'reattach treated a known model as a no-op')
  end

  def test_a_units_change_repaints_without_re_resolving
    entry, model, = attach
    before = entry.session.epoch
    provider = model.options['UnitsOptions']
    resolves = count_resolves(entry) do
      provider.notify(:onOptionsProviderChanged, provider, 'LengthUnit')
      UI.fire_timers
    end
    assert_equal(0, resolves, 'a relabel is not a re-resolve')
    assert_operator(entry.session.epoch, :>, before)
  end

  def test_a_style_change_reaches_the_session
    entry, model, = attach
    before = entry.session.epoch
    model.rendering_options.notify(:onRenderingOptionsChanged, model.rendering_options, 1)
    UI.fire_timers
    assert_operator(entry.session.epoch, :>, before)
  end

  # -------------------------------------------------------- reference dims

  # The scan costs up to 100 ms and the user may have no dimension on screen to
  # show it on, so the observer marks and the renderer pays.
  def test_a_refresh_marks_reference_dims_dirty_without_scanning
    entry, model, = attach
    scans = 0
    HtuScalePlusPlus::Model::ReferenceDims.stub(:rows, ->(_t) { scans += 1; [] }) do
      model.active_entities.notify(:onElementAdded, model.active_entities, nil)
      UI.fire_timers
      assert_equal(0, scans, 'the observer scanned instead of marking')
      entry.session.reference_rows
      assert_equal(1, scans)
      # And the derived value list is memoised with it — layout_input is built
      # on every frame and would otherwise re-sort the same numbers 60 times a
      # second.
      3.times { entry.session.reference_values }
      assert_equal(1, scans)
    end
  end

  # -------------------------------------------------- the takeover (D74)

  # Pressing Scale must open OUR tool. This is the entry point for every other
  # feature in the extension, so if it silently stops working the product is a
  # menu of commands and nothing else.
  def test_pressing_the_native_scale_button_opens_our_tool
    _entry, model, = attach
    model.tools.activate_native('ScaleTool')
    assert_nil(model.active_tool, 'the observer swapped the tool from inside its own callback')
    UI.fire_timers
    assert_kind_of(HtuScalePlusPlus::Interact::ScaleTool, model.active_tool)
  end

  # `select_tool` from inside a ToolsObserver re-enters the tool stack while
  # SketchUp is halfway through changing it — the same class of mistake as
  # editing the model from an observer. The assertion above pins the deferral;
  # this one pins that a burst does not produce a ladder of tools.
  def test_the_takeover_happens_once_per_press
    entry, model, = attach
    3.times { model.tools.activate_native('ScaleTool') }
    UI.fire_timers
    assert_kind_of(HtuScalePlusPlus::Interact::ScaleTool, model.active_tool)
    assert_equal(:active, entry.session.tool_state)
  end

  # Our own tool reports through the same observer on some hosts. If its name
  # ever collides with the native one, the guard is what stops an infinite
  # ladder of tools each replacing the last.
  def test_a_tool_already_ours_is_not_taken_over_again
    entry, model, = attach
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    first = model.active_tool
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    assert_same(first, model.active_tool, 'the takeover replaced our own tool')
    _ = entry
  end

  def test_any_other_tool_is_left_alone
    _entry, model, = attach
    %w[SelectionTool RotateTool PushPullTool].each do |name|
      model.tools.activate_native(name)
    end
    UI.fire_timers
    assert_nil(model.active_tool)
  end

  def test_the_setting_switches_the_takeover_off
    _entry, model, = attach
    HtuScalePlusPlus::Settings.replace_native_scale_tool = false
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    assert_nil(model.active_tool, 'we took the Scale tool over after being told not to')
  end

  # WE DO NOT ALWAYS TAKE IT, and this is the whole reason the rule exists: the
  # native tool scales loose faces, several objects at once, and geometry we
  # refuse. Hijacking the button for those REMOVES a capability the user had.
  def test_a_selection_we_cannot_scale_keeps_the_native_tool
    _entry, model, = attach
    model.selection.clear
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    assert_nil(model.active_tool, 'we hijacked Scale for a selection we cannot scale')
  end

  def test_several_objects_keep_the_native_tool
    _entry, model, entity = attach
    model.selection.add(entity.dup)
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    assert_nil(model.active_tool, 'multi-selection is exactly what the native tool is for')
  end

  def test_a_locked_object_keeps_the_native_tool
    _entry, model, entity = attach
    entity.locked = true
    model.tools.activate_native('ScaleTool')
    UI.fire_timers
    assert_nil(model.active_tool)
  end

  def test_the_tools_observer_is_installed_and_removed_with_the_rest
    _entry, model, = attach
    assert_equal(1, model.tools.observers.size)
    ModelBinding.detach(model)
    assert_empty(model.tools.observers)
  end

  # ------------------------------------------------------------- the app

  def test_the_app_observer_wants_startup_notifications
    # onOpenModel does NOT fire for a model opened by double-click, so without
    # this the first model of a session is the one we never bind to.
    assert(Observers::App.new.expectsStartupModelNotifications)
  end

  def test_the_app_observer_binds_every_arrival
    app = Observers::App.new
    model, = build_model
    app.onNewModel(model)
    UI.fire_timers
    refute_nil(ModelBinding[model])
  end

  def test_shutdown_samples_the_overlay_state_and_detaches
    _entry, model, = attach
    overlay = HtuScalePlusPlus::Interact::OverlayInstaller.find(model)
    overlay.enabled = false
    HtuScalePlusPlus::Settings.overlay_enabled_default = true
    ModelBinding.shutdown
    refute(HtuScalePlusPlus::Settings.overlay_enabled_default,
           'the user unchecked us and we forgot')
    assert_empty(model.selection.observers)
  end

  def test_refresh_all_reaches_every_bound_model
    entries = Array.new(3) { attach.first }
    epochs = entries.map { |e| e.session.epoch }
    ModelBinding.refresh_all(:settings)
    UI.fire_timers
    entries.each_with_index do |entry, i|
      assert_operator(entry.session.epoch, :>, epochs[i])
    end
  end

  # A binding whose model has gone is not an error, it is a stale entry.
  def test_a_refresh_on_a_dead_model_is_not_an_error
    entry, model, = attach
    model.define_singleton_method(:valid?) { false }
    refute(entry.refresh!([:selection]))
  end
end

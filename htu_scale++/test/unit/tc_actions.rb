# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# The command layer: one registry, three surfaces.
#
# Since D43 removed the pet toolbar, these are the ONLY route to axis lock,
# origin mode, reset and scale-to-parent — so "the menu carries what the
# registry says" stopped being a tidiness check and became a feature test.
class TcActions < Minitest::Test
  Actions = HtuScalePlusPlus::Interact::Actions
  Commands = HtuScalePlusPlus::App::Commands
  Menus = HtuScalePlusPlus::App::Menus
  ContextMenu = HtuScalePlusPlus::Interact::ContextMenu
  Settings = HtuScalePlusPlus::Settings

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    Actions.forget!
    @view = FakeView.new.axonometric!
    @model = Sketchup::Model.new
    @model.active_view = @view
    Sketchup.instance_variable_set(:@active_model, @model)
    @session = HtuScalePlusPlus::Session.for(@model)
  end

  def select_group(min: [0, 0, 0], max: [10, 4, 2], parent: nil)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Cabinet', bounds)
    group = Sketchup::Group.new(definition, Geom::Transformation.new)
    group.parent = parent
    @model.selection = Sketchup::Selection.new([group])
    @session.refresh_target!
    group
  end

  # -------------------------------------------------------------- the registry

  # A typo in TOOLBAR is otherwise a button that is silently not there.
  def test_every_surface_names_only_real_actions
    Actions.surfaces.each do |name, list|
      unknown = list.compact.reject { |id| Actions[id] }
      assert_empty(unknown, "#{name} names #{unknown.inspect}")
    end
  end

  def test_every_action_has_a_label_a_status_and_something_to_run
    Actions.registry.each do |id, action|
      refute_nil(action.label, id)
      refute_empty(action.label, id)
      assert_match(Regexp.new(Regexp.escape(HtuScalePlusPlus::PLUGIN_NAME)), action.status, id)
      refute_nil(action.run, id)
      assert_includes(%i[command toggle radio], action.kind, id)
    end
  end

  # The toolbar went at D101, so nothing shows an icon on a button any more —
  # but UI::Command still carries them, and a menu built from commands with a
  # missing icon is a support call about a broken install. Asserted over the
  # registry now, which is a wider net than TOOLBAR ever was.
  def test_every_action_that_claims_an_icon_has_a_real_one
    bases = Actions.registry.values.map(&:icon).compact
    refute_empty(bases)
    bases.each do |base|
      refute_nil(HtuScalePlusPlus::Render::Icons.small(base), base)
    end
  end

  # Icon bases become filenames and are asserted present by the packaging
  # gate, so they have to be file-safe and they have to be unique — two
  # actions sharing a base is two buttons wearing the same picture.
  def test_icon_bases_are_unique_and_file_safe
    bases = Actions.registry.values.map(&:icon).compact
    assert_equal(bases.uniq, bases)
    bases.each { |base| assert_match(/\A[a-z][a-z0-9_]*\z/, base) }
  end

  def test_the_radio_groups_are_complete_and_exclusive
    %i[axis_lock origin_mode].each do |group|
      members = Actions.registry.values.select { |a| a.group == group }
      refute_empty(members)
      checked = members.count { |a| Actions.checked?(a.id, @session) }
      assert_equal(1, checked, "#{group}: exactly one member must be checked, got #{checked}")
    end
  end

  def test_an_unknown_action_is_refused_rather_than_raising
    assert_nil(Actions[:no_such_thing])
    refute(Actions.invoke(:no_such_thing, @session))
    refute(Actions.enabled?(:no_such_thing, @session))
    refute(Actions.checked?(:no_such_thing, @session))
  end

  # A raising predicate would grey a command out permanently with no
  # diagnostic, or worse, escape into SketchUp's own menu code.
  def test_a_raising_predicate_is_contained
    Actions.registry[:boom] = Actions::Action.new(
      :id => :boom, :label => 'Boom', :status => 'HTU Scale++: boom', :kind => :command,
      :enabled => ->(_s) { raise 'no' }, :checked => ->(_s) { raise 'no' },
      :run => ->(_s) { raise 'no' }
    )
    refute(Actions.enabled?(:boom, @session))
    refute(Actions.checked?(:boom, @session))
    refute(Actions.invoke(:boom, @session))
  end

  # ----------------------------------------------------------------- effects

  def test_the_axis_radios_write_the_setting
    assert(Actions.invoke(:axis_z, @session))
    assert_equal('z', Settings.axis_lock)
    assert(Actions.checked?(:axis_z, @session))
    refute(Actions.checked?(:axis_free, @session))
  end

  def test_the_origin_radios_write_the_setting
    assert(Actions.invoke(:origin_center, @session))
    assert_equal('center', Settings.origin_mode)
  end

  def test_the_toggles_flip_their_setting_both_ways
    [[:toggle_dimensions, :show_dimensions], [:toggle_handles, :handles_visible],
     [:toggle_tooltips, :tooltips_visible], [:toggle_snap, :snap_enabled]].each do |id, key|
      before = Settings.send(key)
      Actions.invoke(id, @session)
      refute_equal(before, Settings.send(key), id)
      Actions.invoke(id, @session)
      assert_equal(before, Settings.send(key), id)
    end
  end

  def test_activate_selects_the_tool
    select_group
    assert(Actions.invoke(:activate, @session))
    assert_kind_of(HtuScalePlusPlus::Interact::ScaleTool, @model.active_tool)
    assert(Actions.checked?(:activate, @session), 'the button shows as pressed')
  end

  # --------------------------------------------------------------- feature 16

  def test_reset_is_greyed_until_there_is_something_to_reset
    select_group
    refute(Actions.enabled?(:reset, @session))
  end

  def test_reset_restores_the_baseline_in_one_operation
    group = select_group
    original = group.transformation.to_a.dup
    HtuScalePlusPlus::Model::Baseline.remember(group, group.transformation)
    group.transformation = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                        3.0, 3.0, 3.0)

    assert(Actions.enabled?(:reset, @session))
    assert(Actions.invoke(:reset, @session))
    assert_equal(1, @model.operations.size)
    original.each_with_index do |v, i|
      assert_in_delta(v, group.transformation.to_a[i], 1.0e-9, "element #{i}")
    end
  end

  # --------------------------------------------------------------- feature 15

  def test_scale_to_parent_needs_a_target
    refute(Actions.enabled?(:scale_to_parent, @session))
  end

  def test_scale_to_parent_resizes_and_says_so_when_it_cannot
    parent_bounds = Geom::BoundingBox.new
    parent_bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(100, 40, 20))
    parent = Sketchup::ComponentDefinition.new('Carcass', parent_bounds)
    group = select_group(:parent => parent)
    assert(Actions.invoke(:scale_to_parent, @session))
    assert_in_delta(10.0, group.transformation.to_a[0])

    # ...and a refusal is a sentence, not a silence.
    select_group(:parent => nil)
    refute(Actions.invoke(:scale_to_parent, @session))
    assert_match(/not inside a group or component/, Sketchup.status_text)
  end

  # ---------------------------------------------------------------- commands

  def test_a_command_carries_the_label_status_and_icons
    cmd = Commands.command(:activate)
    refute_nil(cmd)
    assert_equal('Scale', cmd.title)
    assert_match(Regexp.new(Regexp.escape(HtuScalePlusPlus::PLUGIN_NAME)), cmd.status_bar_text)
    assert(cmd.small_icon.end_with?('.24.png'), cmd.small_icon.to_s)
    refute_equal(cmd.small_icon, cmd.large_icon,
                 'one path in both slots is the blurry-downscale bug')
  end

  # Two commands for one id give two objects that disagree about which is
  # ticked, and SketchUp keeps whichever it was handed.
  def test_a_command_is_built_once_and_shared
    assert_same(Commands.command(:reset), Commands.command(:reset))
  end

  def test_a_commands_validation_proc_answers_for_the_current_model
    select_group
    Commands.resolver = -> { @session }
    assert_equal(MF_GRAYED, Commands.command(:reset).validate, 'nothing to reset yet')
    HtuScalePlusPlus::Model::Baseline.remember(@session.target.entity,
                                        @session.target.entity.transformation)
    assert_equal(MF_UNCHECKED, Commands.command(:reset).validate)
  end

  def test_a_radio_command_validates_as_checked
    Commands.resolver = -> { @session }
    Settings.axis_lock = 'y'
    assert_equal(MF_CHECKED, Commands.command(:axis_y).validate)
    assert_equal(MF_UNCHECKED, Commands.command(:axis_x).validate)
  end

  # A UI::Command outlives any particular model — SketchUp keeps the toolbar
  # across File ▸ New — so a Session captured at build time would leave every
  # button driving a model the user closed an hour ago.
  def test_a_command_resolves_its_session_at_click_time
    seen = []
    Commands.resolver = lambda {
      seen << :asked
      @session
    }
    cmd = Commands.command(:axis_x)
    assert_empty(seen, 'building must not resolve')
    cmd.validate
    cmd.invoke
    assert_operator(seen.size, :>=, 2)
  end

  def test_a_command_with_no_session_greys_out_rather_than_raising
    Commands.resolver = -> { nil }
    assert_equal(MF_GRAYED, Commands.command(:reset).validate)
    refute(Commands.invoke(:reset))
  end

  # ----------------------------------------------------------------- toolbar

  # D101 REMOVED IT. Asserted as an absence, and at the level that matters: not
  # "the module is gone" — which a `defined?` would say and a reinstated call
  # site would not disturb — but "nothing in the extension can build one".
  def test_there_is_no_toolbar_to_build
    refute(HtuScalePlusPlus::App.const_defined?(:Toolbar), 'App::Toolbar is back')
    refute(Actions.const_defined?(:TOOLBAR), 'the TOOLBAR surface is back')
    refute_includes(Actions.surfaces.keys, :toolbar)
  end

  # -------------------------------------------------------------------- menu

  def test_the_menu_holds_every_menu_action
    submenu = Menus.install
    refute_nil(submenu)
    assert_equal(Actions::MENU.compact.map { |id| Actions[id].label }, submenu.titles)
  end

  def test_the_menu_has_separators_but_never_a_leading_one
    submenu = Menus.install
    refute(submenu.items.first[:separator], 'a menu must not open with a rule')
  end

  # ------------------------------------------------------------ context menu

  def test_the_context_menu_carries_the_in_place_actions
    group = select_group
    HtuScalePlusPlus::Model::Baseline.remember(group, group.transformation)
    menu = UI::Menu.new('context')
    added = ContextMenu.build(menu, @session)
    assert_operator(added, :>, 0)
    assert_includes(menu.titles, Actions[:axis_x].label)
    assert_includes(menu.titles, Actions[:reset].label)
  end

  def test_the_context_menu_omits_what_is_disabled
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session) # no target at all
    refute_includes(menu.titles, Actions[:scale_to_parent].label)
    refute_includes(menu.titles, Actions[:reset].label)
  end

  def test_a_context_item_validates_live_rather_than_baking_in_a_tick
    select_group
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session)
    item = menu.items.index { |i| i[:title] == Actions[:axis_z].label } + 1
    Settings.axis_lock = 'z'
    assert_equal(MF_CHECKED, menu.validations[item].call)
    Settings.axis_lock = 'free'
    assert_equal(MF_UNCHECKED, menu.validations[item].call)
  end

  # ------------------------------------------------- dimension menu (D96)

  # A layout, and the LP position of the label for one axis, so the menu can be
  # opened on it exactly as a right-click would.
  def dim_point(axis = 0)
    select_group(:max => [40, 30, 20])
    @session.layout.ensure!(@view, @session.layout_input)
    dim = @session.layout.dims.find { |d| d.axis == axis }
    refute_nil(dim, "no dimension on axis #{axis}")
    [dim, dim.mid_lp]
  end

  def test_the_favourites_appear_only_when_the_click_lands_on_a_number
    dim, point = dim_point
    HtuScalePlusPlus::Model::Favorites.upsert(nil, 'a name nobody sees', 0, dim.length_in)
    # An item is titled by the row's LABEL, which is derived from the stored
    # inches at read time. The store is unit-agnostic and the menu inherits
    # that: change the model's units and every item re-labels itself.
    label = HtuScalePlusPlus::Model::Favorites.rows.first.label
    refute_equal('a name nobody sees', label)

    on_label = UI::Menu.new('context')
    ContextMenu.build(on_label, @session, point)
    assert_includes(on_label.titles, label)

    elsewhere = UI::Menu.new('context')
    ContextMenu.build(elsewhere, @session, [1.0, 1.0])
    refute_includes(elsewhere.titles, label, 'a list that applies to no number')

    no_point = UI::Menu.new('context')
    ContextMenu.build(no_point, @session)
    refute_includes(no_point.titles, label)
  end

  # THE POINT OF PUTTING IT HERE: a favourite is a LENGTH, and the gesture has
  # already chosen which dimension it goes on. A 550 saved against X applies to
  # Y when the user right-clicks the Y number.
  def test_a_favourite_applies_to_the_axis_that_was_right_clicked
    HtuScalePlusPlus::Model::Favorites.upsert(nil, 'saved on X', 0, 25.0)
    _dim, point = dim_point(1)
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    entry = menu.items.find { |i| i[:title] == '25"' || i[:title].to_s.start_with?('25') }
    refute_nil(entry, "no favourite item in #{menu.titles.inspect}")
    entry[:block].call
    assert_in_delta(25.0, @session.target.live_length(1), 1.0e-6,
                    'the favourite went to the axis it was saved on')
  end

  def open_item(title, point)
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    entry = menu.items.find { |i| i[:title] == title }
    refute_nil(entry, "no #{title} in #{menu.titles.inspect}")
    entry
  end

  # D99. `Add...` opens a window, and the context menu's only job is to open it
  # with the axis that was right-clicked. Everything the window does is
  # AddSizesDialog's, and tested there.
  def test_add_opens_the_window_for_the_axis_that_was_right_clicked
    opened = []
    Actions.dialogs = { :open => ->(kind, context = nil) { opened << [kind, context]; true } }
    _dim, point = dim_point(1)
    open_item('Add...', point)[:block].call
    assert_equal([[:add_sizes, { :axis => 1 }]], opened)
    assert_equal(0, HtuScalePlusPlus::Model::Favorites.count,
                 'the menu itself must save nothing')
  end

  def test_add_is_offered_even_when_there_is_nothing_saved
    _dim, point = dim_point
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    assert_includes(menu.titles, 'Add...')
  end

  # One row per favourite, each a Keep/Delete dropdown, so several go at once.
  def test_del_deletes_every_row_marked_for_it_and_keeps_the_rest
    _dim, point = dim_point
    ['10mm', '20mm', '30mm'].each_with_index do |label, i|
      HtuScalePlusPlus::Model::Favorites.upsert(nil, label, 0, 10.0 + i)
    end
    UI.inputbox_result = %w[Delete Keep Delete]
    open_item('Del...', point)[:block].call
    assert_equal(1, HtuScalePlusPlus::Model::Favorites.count)
    assert_in_delta(11.0, HtuScalePlusPlus::Model::Favorites.rows.first.inches, 1.0e-6)
  end

  def test_the_del_dialog_offers_keep_and_delete_for_every_row
    _dim, point = dim_point
    2.times { |i| HtuScalePlusPlus::Model::Favorites.upsert(nil, "f#{i}", 0, 10.0 + i) }
    open_item('Del...', point)[:block].call
    call = UI.inputbox_calls.last
    assert_equal(2, call[:prompts].size)
    assert_equal(%w[Keep Keep], call[:defaults])
    assert_equal(['Keep|Delete', 'Keep|Delete'], call[:list])
  end

  # Pressing OK without touching anything must be a no-op, not a massacre.
  def test_the_del_dialog_defaults_to_keeping_everything
    _dim, point = dim_point
    3.times { |i| HtuScalePlusPlus::Model::Favorites.upsert(nil, "f#{i}", 0, 10.0 + i) }
    open_item('Del...', point)[:block].call
    assert_equal(3, HtuScalePlusPlus::Model::Favorites.count)
  end

  def test_del_is_not_offered_when_there_is_nothing_to_delete
    _dim, point = dim_point
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    refute_includes(menu.titles, 'Del...')
    assert_includes(menu.titles, 'Add...')
  end

  # A 500-row inputbox is not a dialog. The cap is stated in the TITLE, and
  # deleting what is shown reveals the next batch — nothing is unreachable.
  def test_the_del_dialog_says_so_when_it_cannot_show_everything
    _dim, point = dim_point
    25.times { |i| HtuScalePlusPlus::Model::Favorites.upsert(nil, "f#{i}", 0, 10.0 + i) }
    open_item('Del...', point)[:block].call
    call = UI.inputbox_calls.last
    assert_equal(ContextMenu::DEL_FIELDS, call[:prompts].size)
    assert_includes(call[:title], '25')
    assert_includes(call[:title], ContextMenu::DEL_FIELDS.to_s)
  end

  # With the dialog withdrawn this menu is the only surface the store has, so a
  # row that did not fit would be a row the user could never see or delete
  # again. Past MENU_INLINE the shape changes; the reach does not.
  def test_every_favourite_stays_reachable_however_many_there_are
    _dim, point = dim_point
    20.times { |i| HtuScalePlusPlus::Model::Favorites.upsert(nil, "f#{i}", 0, 10.0 + i) }
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    labels = HtuScalePlusPlus::Model::Favorites.rows.map(&:label)
    refute_includes(menu.titles, labels.first, 'twenty rows were poured into the top level')
    sub = menu.submenus['Favourite sizes']
    refute_nil(sub, 'the overflow submenu is missing')
    assert_equal(20, sub.items.size)
  end

  # dim_text_size lost its only surface at D85 and this is where it came back.
  def test_text_size_is_a_live_radio_on_the_dimension_menu
    _dim, point = dim_point
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    sub = menu.submenus['Text size']
    refute_nil(sub)
    assert_equal(%w[Small Medium Large], sub.items.map { |i| i[:title] })

    Settings.dim_text_size = 'large'
    assert_equal(MF_CHECKED, sub.validations[3].call)
    assert_equal(MF_UNCHECKED, sub.validations[1].call)
    sub.items.first[:block].call
    assert_equal('small', Settings.dim_text_size)
  end

  # D97. A right-click on a number is about THAT NUMBER. The object's own
  # actions — axis lock, origin mode, reset — are one click away in any
  # direction, and a menu that answered both questions answered neither first.
  def test_a_click_on_a_number_shows_the_number_and_nothing_else
    _dim, point = dim_point
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, point)
    refute_includes(menu.titles, Actions[:axis_x].label)
    refute_includes(menu.titles, Actions[:reset].label)
    refute_includes(menu.titles, Actions[:toggle_snap].label)
    assert(menu.submenus.key?('Text size'))
    refute(menu.items.first[:separator], 'a menu must not open with a rule')
  end

  # ...and a click anywhere else is still the object's menu, unchanged.
  def test_a_click_off_the_numbers_is_still_the_ordinary_menu
    _dim, _point = dim_point
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session, [1.0, 1.0])
    assert_includes(menu.titles, Actions[:axis_x].label)
    refute(menu.submenus.key?('Text size'), 'the label menu leaked onto the object menu')
  end

  def test_a_context_item_runs_its_action
    select_group
    menu = UI::Menu.new('context')
    ContextMenu.build(menu, @session)
    entry = menu.items.find { |i| i[:title] == Actions[:axis_y].label }
    entry[:block].call
    assert_equal('y', Settings.axis_lock)
  end

  # SketchUp's context menu belongs to whatever tool the user is using. An
  # extension that dumps fifteen items into it is why that menu is three
  # screens long on a loaded install.
  def test_the_out_of_tool_context_menu_is_one_item
    select_group
    menu = UI::Menu.new('context')
    assert_equal(1, ContextMenu.build_global(menu, @session))
    assert_equal([Actions[:activate].label], menu.titles)
  end

  def test_the_out_of_tool_context_menu_is_silent_with_nothing_selected
    menu = UI::Menu.new('context')
    assert_equal(0, ContextMenu.build_global(menu, @session))
    assert_empty(menu.titles)
  end

  # There is no way to REMOVE a context-menu handler, so a second registration
  # means every item appears twice for the rest of the session.
  def test_the_context_handler_installs_exactly_once
    before = UI.context_menu_handlers.size
    ContextMenu.install { @session }
    ContextMenu.install { @session }
    assert_equal(before + 1, UI.context_menu_handlers.size)
    assert(ContextMenu.installed?)
  end

  # ----------------------------------------------------------------- session

  def test_one_session_per_model
    assert_same(@session, HtuScalePlusPlus::Session.for(@model))
    refute_same(@session, HtuScalePlusPlus::Session.for(Sketchup::Model.new))
    assert_nil(HtuScalePlusPlus::Session.for(nil))
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'

# Interact::Machine and Interact::Modifiers. Pure objects, so this is the
# cheapest place in the extension to prove interaction behaviour — and the only
# place it can be proved at all without a mouse.
class TcMachine < Minitest::Test
  Machine = HtuScalePlusPlus::Interact::Machine
  Modifiers = HtuScalePlusPlus::Interact::Modifiers
  Cursors = HtuScalePlusPlus::Interact::Cursors
  Entry = HtuScalePlusPlus::UI2D::HitRegions::Entry

  def setup
    HtuTest.reset!
    @machine = Machine.new
  end

  def entry(kind, id, payload = nil)
    Entry.new(:kind => kind, :id => id, :payload => payload, :z => 60,
              :shape => [:circle, 0.0, 0.0, 1.0], :enabled => true)
  end

  def handle_entry(id = :c0)
    entry(:handle, id, Struct.new(:id).new(id))
  end

  def dim_entry(axis)
    entry(:dim_label, :"dim#{axis}", Struct.new(:axis).new(axis))
  end

  # --------------------------------------------------------------- hovering

  def test_it_starts_idle
    assert_equal(:idle, @machine.state)
    assert_nil(@machine.hover)
  end

  def test_moving_onto_a_widget_hovers_it
    effects = @machine.handle(:mouse_move, :entry => handle_entry)
    assert_equal(:hover, @machine.state)
    assert_equal(:c0, @machine.hover)
    assert_equal(%i[cursor repaint tooltip_arm], effects)
  end

  # Repainting re-renders the user's whole 3D scene, so an unchanged hover must
  # cost nothing at all.
  def test_an_unchanged_hover_asks_for_nothing
    @machine.handle(:mouse_move, :entry => handle_entry)
    assert_empty(@machine.handle(:mouse_move, :entry => handle_entry))
  end

  def test_moving_off_returns_to_idle
    @machine.handle(:mouse_move, :entry => handle_entry)
    @machine.handle(:mouse_move, :entry => nil)
    assert_equal(:idle, @machine.state)
    assert_nil(@machine.hover)
  end

  # ---------------------------------------------------------------- dragging

  def test_pressing_on_a_handle_starts_a_drag
    effects = @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(:dragging, @machine.state)
    assert(@machine.dragging?)
    assert_equal(:c0, @machine.drag_handle.id)
    assert_equal(%i[drag_begin repaint], effects)
  end

  # THE regression that docs/PLAN.md §5.7 shipped. Its version of on_move
  # returns early when the hover id has not changed — which, during a drag, is
  # the NORMAL case. The object would then move only when the cursor happened
  # to cross a widget boundary.
  def test_a_drag_updates_on_every_move_even_when_the_hover_never_changes
    @machine.handle(:l_down, :entry => handle_entry)
    3.times do
      assert_equal(%i[drag_update repaint], @machine.handle(:mouse_move, :entry => handle_entry))
    end
  end

  def test_a_drag_updates_while_the_cursor_is_over_nothing
    @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(%i[drag_update repaint], @machine.handle(:mouse_move, :entry => nil))
    assert_equal(%i[drag_update repaint], @machine.handle(:mouse_move, :entry => nil))
  end

  # A press-drag: the pointer travelled, so release commits (D106).
  def test_releasing_after_a_drag_commits
    @machine.handle(:l_down, :entry => handle_entry)
    effects = @machine.handle(:l_up, :moved => true)
    assert_equal(%i[drag_commit repaint], effects)
    assert_nil(@machine.drag_handle)
    refute(@machine.dragging?)
  end

  # A click that did not travel does NOT commit on release: it arms
  # click-move-click. The scale stays live, the object keeps following the
  # cursor with the button up, and the NEXT click commits (D106).
  def test_a_click_arms_click_move_click_and_the_next_click_commits
    @machine.handle(:l_down, :entry => handle_entry)
    assert(@machine.dragging?)

    assert_empty(@machine.handle(:l_up, :moved => false))
    assert(@machine.dragging?, 'a click keeps the scale live')

    # steering with the button up still updates on every move
    assert_equal(%i[drag_update repaint], @machine.handle(:mouse_move, :entry => nil))

    effects = @machine.handle(:l_down, :entry => nil)
    assert_equal(%i[drag_commit repaint], effects, 'the second click commits')
    refute(@machine.dragging?)
    assert_nil(@machine.drag_handle)
  end

  def test_releasing_lands_on_hover_when_the_cursor_is_still_over_a_widget
    @machine.handle(:l_down, :entry => handle_entry)
    @machine.handle(:mouse_move, :entry => handle_entry)
    @machine.handle(:l_up, :moved => true)
    assert_equal(:hover, @machine.state)
  end

  def test_releasing_without_a_drag_does_nothing
    assert_empty(@machine.handle(:l_up))
    assert_empty(@machine.handle(:l_up, :moved => true))
  end

  # ---------------------------------------------------- dimensions and drags

  def test_clicking_a_dimension_arms_it
    effects = @machine.handle(:l_down, :entry => dim_entry(1))
    assert_equal(:dim_active, @machine.state)
    assert_equal(1, @machine.active_dim)
    assert_equal(%i[vcb_arm repaint], effects)
  end

  # :dim_active and :dragging are mutually exclusive, and a drag is unambiguous
  # about intent in a way a caret is not.
  def test_a_drag_cancels_an_armed_dimension
    @machine.handle(:l_down, :entry => dim_entry(0))
    @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(:dragging, @machine.state)
    assert_nil(@machine.active_dim)
  end

  def test_clicking_empty_space_disarms_but_does_not_pop_the_tool
    @machine.handle(:l_down, :entry => dim_entry(0))
    effects = @machine.handle(:l_down, :entry => nil)
    assert_equal(%i[deselect_dim repaint], effects)
    assert_nil(@machine.active_dim)
    assert_equal(:idle, @machine.state)
  end

  def test_clicking_empty_space_with_nothing_armed_does_nothing
    assert_empty(@machine.handle(:l_down, :entry => nil))
  end

  def test_return_advances_to_the_next_axis_and_wraps
    @machine.handle(:l_down, :entry => dim_entry(1))
    @machine.handle(:key_return)
    assert_equal(2, @machine.active_dim)
    @machine.handle(:key_return)
    assert_equal(0, @machine.active_dim)
  end

  def test_return_with_nothing_armed_does_nothing
    assert_empty(@machine.handle(:key_return))
  end

  def test_hovering_while_armed_keeps_the_dimension_armed
    @machine.handle(:l_down, :entry => dim_entry(0))
    @machine.handle(:mouse_move, :entry => handle_entry)
    assert_equal(:dim_active, @machine.state)
    assert_equal(0, @machine.active_dim)
  end

  # ----------------------------------------------------------------- cancel

  def test_escape_during_a_drag_aborts_it
    @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(%i[drag_cancel repaint], @machine.handle(:cancel))
    assert_nil(@machine.drag_handle)
  end

  # An external undo has already rolled the operation back and closed it.
  # abort_operation on an operation that no longer exists raises.
  def test_an_external_undo_forgets_rather_than_aborting
    @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(%i[drag_forget repaint], @machine.handle(:cancel, :external_undo => true))
  end

  def test_escape_with_a_dimension_armed_clears_it_first
    @machine.handle(:l_down, :entry => dim_entry(2))
    assert_equal(%i[vcb_clear repaint], @machine.handle(:cancel))
    assert_nil(@machine.active_dim)
  end

  def test_escape_with_nothing_going_on_pops_the_tool
    assert_equal(%i[tool_pop], @machine.handle(:cancel))
  end

  def test_a_selection_change_resets_everything_and_closes_any_operation
    @machine.handle(:l_down, :entry => handle_entry)
    assert_equal(%i[drag_cancel_if_open repaint], @machine.handle(:selection_change))
    assert_equal(:idle, @machine.state)
    assert_nil(@machine.drag_handle)
    assert_nil(@machine.hover)
  end

  def test_deactivate_resets
    @machine.handle(:mouse_move, :entry => handle_entry)
    @machine.handle(:deactivate)
    assert_equal(:idle, @machine.state)
  end

  def test_an_unknown_event_is_ignored_rather_than_raising
    assert_empty(@machine.handle(:carrier_pigeon))
  end

  def test_typed_text_with_nothing_to_apply_it_to_beeps
    assert_equal(%i[beep], @machine.handle(:user_text))
    @machine.handle(:l_down, :entry => dim_entry(0))
    assert_equal(%i[apply_text repaint], @machine.handle(:user_text))
  end

  # Every effect the machine can emit has a branch in the tool, and every
  # branch in the tool corresponds to an effect. Otherwise a feature silently
  # does nothing, or dead code looks like coverage.
  def test_the_declared_effect_list_covers_everything_the_machine_emits
    emitted = []
    [[:mouse_move, { :entry => handle_entry }], [:l_down, { :entry => handle_entry }],
     [:l_up, {}], [:l_down, { :entry => dim_entry(0) }], [:key_return, {}],
     [:user_text, {}], [:cancel, {}], [:cancel, { :external_undo => true }],
     [:l_down, { :entry => entry(:button, :b1) }], [:l_down, { :entry => nil }],
     [:selection_change, {}], [:deactivate, {}]].each do |event, ctx|
      emitted.concat(Machine.new.handle(event, ctx))
      emitted.concat(@machine.handle(event, ctx))
    end
    unknown = emitted.uniq - Machine::EFFECTS
    assert_empty(unknown, "emitted but not declared: #{unknown.inspect}")
  end

  # -------------------------------------------------------------- modifiers

  def test_no_flags_means_no_modifiers
    mods = Modifiers.from_flags(0)
    refute(Modifiers.any?(mods))
    assert_equal(%w[free opposite], Modifiers.apply('free', 'opposite', mods))
  end

  def test_shift_forces_uniform
    mods = Modifiers.from_flags(CONSTRAIN_MODIFIER_MASK)
    assert(mods[:uniform])
    assert_equal(%w[xyz opposite], Modifiers.apply('free', 'opposite', mods))
  end

  def test_ctrl_scales_from_the_centre
    mods = Modifiers.from_flags(COPY_MODIFIER_MASK)
    assert(mods[:center])
    assert_equal(%w[free center], Modifiers.apply('free', 'opposite', mods))
  end

  def test_alt_releases_the_axis_lock
    mods = Modifiers.from_flags(ALT_MODIFIER_MASK)
    assert_equal(%w[free opposite], Modifiers.apply('x', 'opposite', mods))
  end

  # 'free' means "whatever the handle implies", and a corner handle in free
  # already scales uniformly — so the pair is redundant, not contradictory.
  def test_alt_beats_shift
    mods = Modifiers.from_flags(ALT_MODIFIER_MASK | CONSTRAIN_MODIFIER_MASK)
    assert_equal('free', Modifiers.apply('x', 'opposite', mods).first)
  end

  def test_modifiers_combine
    mods = Modifiers.from_flags(CONSTRAIN_MODIFIER_MASK | COPY_MODIFIER_MASK)
    assert_equal(%w[xyz center], Modifiers.apply('free', 'opposite', mods))
    assert_equal('uniform+centre', Modifiers.describe(mods))
  end

  # The mouse-button bits share the integer and are documented as 1 on Windows
  # and 2 on Mac for the same left-drag. Reading them is the bug this module
  # exists to prevent, and the masks happen to overlap those values — so the
  # test that matters is that the modifier reading is exact, not a subset test
  # that a stray bit could satisfy.
  def test_an_unrelated_bit_sets_no_modifier
    refute(Modifiers.any?(Modifiers.from_flags(1024)))
  end

  def test_modifiers_are_frozen_so_a_caller_cannot_corrupt_the_shared_default
    assert(Modifiers.from_flags(0).frozen?)
    assert(Modifiers.from_flags(CONSTRAIN_MODIFIER_MASK).frozen?)
  end

  # ---------------------------------------------------------------- cursors

  def test_every_role_resolves_to_something
    Cursors::ROLES.each { |role| refute_nil(Cursors.ids[role], role) }
  end

  def test_the_role_follows_the_state
    assert_equal(:dragging, Cursors.role_for(:dragging, :handle))
    assert_equal(:hover_handle, Cursors.role_for(:hover, :handle))
    assert_equal(:hover_dim, Cursors.role_for(:hover, :dim_label))
    assert_equal(:default, Cursors.role_for(:idle, nil))
  end

  def test_an_unknown_role_is_refused_rather_than_stored
    assert_raises(ArgumentError) { Cursors.ids = { :nonsense => 5 } }
    assert_raises(ArgumentError) { Cursors.register(:nonsense, 'x.png') }
  end

  def test_setting_a_cursor_reaches_the_host
    Cursors.ids = { :dragging => 641 }
    assert(Cursors.set(:dragging))
    assert_equal(641, UI.cursor)
  end

  def test_registering_a_cursor_that_is_not_on_disk_yields_nil
    assert_nil(Cursors.register(:dragging, 'no_such_cursor.png'))
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Tool lifecycle and the session state it drives.
#
# What is being protected here is mostly the API's own traps: onKeyDown must
# return false or Escape never reaches onCancel; getExtents must never return
# an empty box; deactivate must leave no status text behind; and exactly one
# thing may draw per frame.
class TcScaleTool < Minitest::Test
  ScaleTool = HtuScalePlusPlus::Interact::ScaleTool
  Session = HtuScalePlusPlus::Session
  Repaint = HtuScalePlusPlus::Render::Repaint

  def setup
    HtuTest.reset!
    Repaint.reset!
    @view = FakeView.new
    @model = Sketchup::Model.new
    @model.active_view = @view
    @session = Session.new(@model)
    @tool = ScaleTool.new(@session)
  end

  def select_group(min: [0, 0, 0], max: [10, 4, 2], name: 'Cabinet')
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new(name, bounds)
    group = Sketchup::Group.new(definition, Geom::Transformation.new)
    @model.selection = Sketchup::Selection.new([group])
    group
  end

  # ---------------------------------------------------------- getMenu (D96)

  # THE WIRING, end to end. getMenu is handed the cursor in DEVICE pixels and
  # has to convert and pass it on, or the dimension section never appears in
  # SketchUp however well ContextMenu works in isolation. Trip: dropping the
  # argument left all 832 green — the same hole as D91, D93 and D95.
  def test_getmenu_passes_the_click_position_through_to_the_menu
    @view.axonometric!
    select_group(:max => [40, 30, 20])
    @tool.activate
    @session.layout.ensure!(@view, @session.layout_input)
    dim = @session.layout.dims.first
    refute_nil(dim)
    HtuScalePlusPlus::Model::Favorites.upsert(nil, 'saved', dim.axis, dim.length_in)
    label = HtuScalePlusPlus::Model::Favorites.rows.first.label

    px = HtuScalePlusPlus::Px
    menu = UI::Menu.new('context')
    assert(@tool.getMenu(menu, 0, px.device(dim.mid_lp[0]), px.device(dim.mid_lp[1]), @view))
    assert_includes(menu.titles, label, 'the click position never reached the builder')

    away = UI::Menu.new('context')
    @tool.getMenu(away, 0, px.device(2.0), px.device(2.0), @view)
    refute_includes(away.titles, label)
  end

  # Older hosts call getMenu with the menu alone. Falling back to the last
  # known cursor position is correct either way — a right-click is always
  # preceded by a move.
  def test_getmenu_without_coordinates_falls_back_to_the_cursor
    @view.axonometric!
    select_group(:max => [40, 30, 20])
    @tool.activate
    @session.layout.ensure!(@view, @session.layout_input)
    dim = @session.layout.dims.first
    HtuScalePlusPlus::Model::Favorites.upsert(nil, 'saved', dim.axis, dim.length_in)
    label = HtuScalePlusPlus::Model::Favorites.rows.first.label

    @session.cursor_lp = dim.mid_lp
    menu = UI::Menu.new('context')
    assert(@tool.getMenu(menu))
    assert_includes(menu.titles, label)
  end

  # ------------------------------------------------------------- lifecycle

  def test_activate_resolves_the_target_and_paints
    select_group
    @tool.activate
    assert_equal(:active, @session.tool_state)
    assert(@session.target?)
    assert_equal(1, @view.invalidations, 'activation must not wait for the throttle')
  end

  def test_activate_with_nothing_selected_explains_why
    @tool.activate
    refute(@session.target?)
    assert_match(/select one group or component/i, Sketchup.status_text)
  end

  def test_activate_names_the_target_in_the_status_bar
    select_group(:name => 'Left cabinet')
    @tool.activate
    assert_match(/Left cabinet/, Sketchup.status_text)
  end

  def test_deactivate_clears_the_state_and_the_status_bar
    select_group
    @tool.activate
    @tool.deactivate(@view)
    assert_equal(:none, @session.tool_state)
    assert_equal('', Sketchup.status_text)
    refute(@session.tool_active?)
  end

  # An orbit mid-gesture is routine. The Overlay keeps drawing while suspended
  # (that is the tri-state), so the HUD stays continuously visible — which is
  # exactly when the user is judging the scale they just applied.
  def test_suspend_and_resume_move_through_the_tri_state
    select_group
    @tool.activate
    @tool.suspend(@view)
    assert_equal(:suspended, @session.tool_state)
    refute(@session.tool_active?)

    @tool.resume(@view)
    assert_equal(:active, @session.tool_state)
    assert(@session.tool_active?)
  end

  def test_resume_re_resolves_the_target
    @tool.activate
    refute(@session.target?)
    select_group
    @tool.resume(@view)
    assert(@session.target?)
  end

  # --------------------------------------------------------------- input

  def test_a_mouse_move_records_the_cursor_in_logical_pixels
    select_group
    @tool.activate
    @tool.onMouseMove(0, 400, 300, @view)
    expected = HtuScalePlusPlus::Px.in_xy(400, 300)
    assert_equal(expected, @session.cursor_lp)
  end

  # Returning true from onKeyDown suppresses onCancel(0), and onCancel is the
  # ONLY place Escape can be handled — it is also how an external undo
  # (reason 2) reaches the tool.
  def test_on_key_down_always_returns_false
    assert_equal(false, @tool.onKeyDown(27, 1, 0, @view))
    assert_equal(false, @tool.onKeyDown(65, 1, 0, @view))
  end

  def test_cancel_pops_the_tool
    select_group
    @tool.activate
    @tool.onCancel(0, @view)
    assert_nil(Sketchup.active_model.active_tool)
  end

  # Feature #5's only channel. onUserText fires on Enter; there is no
  # per-keystroke callback and therefore no live echo anywhere in the design.
  def test_the_vcb_is_claimed
    assert(@tool.enableVCB?)
  end

  # ------------------------------------------------------------- drawing

  # The silhouette is painted FIRST and still costs two calls; what follows it
  # is M4's handles and dimensions. Order is the assertion that matters, because
  # draw2d composites in call order with no depth test.
  def test_draw_paints_the_silhouette_first
    select_group
    @tool.activate
    @view.reset_calls!
    @tool.draw(@view)
    assert_equal(HtuScalePlusPlus::Palette.color(:selection).to_a,
                 @view.draws.first.color.to_a)
    assert_operator(@view.draws.size, :>, 2, 'handles and dimensions follow')
  end

  def test_draw_paints_only_the_silhouette_when_the_rest_is_switched_off
    HtuScalePlusPlus::Settings.handles_visible = false
    HtuScalePlusPlus::Settings.show_dimensions = false
    select_group
    @tool.activate
    @view.reset_calls!
    @tool.draw(@view)
    assert_equal(1, @view.draws.size)
  end

  def test_draw_with_no_target_paints_nothing_and_does_not_raise
    @tool.activate
    @view.reset_calls!
    @tool.draw(@view)
    assert_empty(@view.draws)
  end

  def test_get_extents_is_never_empty
    refute(@tool.getExtents.empty?, 'no target')
    select_group
    @tool.activate
    refute(@tool.getExtents.empty?, 'with a target')
  end

  # --------------------------------------------------------------- session

  def test_the_session_bumps_its_epoch_on_every_invalidation
    before = @session.epoch
    @session.invalidate(:hover)
    assert_operator(@session.epoch, :>, before)
  end

  def test_hover_changes_are_deduplicated
    select_group
    @tool.activate
    assert(@session.hover_id = :c_111)
    epoch = @session.epoch
    @session.hover_id = :c_111
    assert_equal(epoch, @session.epoch, 'setting the same hover twice must not repaint')
  end

  def test_an_unknown_tool_state_is_refused
    assert_raises(ArgumentError) { @session.tool_state = :whatever }
  end

  def test_degradation_is_recorded_once
    assert(@session.note_degraded(:glyphs, 'asset missing'))
    refute(@session.note_degraded(:glyphs, 'asset missing again'))
    assert(@session.degraded?)
    assert_equal('asset missing', @session.diagnostics[:degraded][:glyphs])
  end

  def test_diagnostics_report_the_live_state
    select_group
    @tool.activate
    diagnostics = @session.diagnostics
    assert_equal(:active, diagnostics[:tool_state])
    assert_match(/Cabinet/, diagnostics[:target])
    assert_equal(0, diagnostics[:hit_regions])
  end

  def test_invalidate_survives_a_model_with_no_view
    @model.active_view = nil
    assert(@session.invalidate(:selection))
  end
end

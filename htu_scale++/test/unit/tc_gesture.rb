# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# A whole drag, through the real Tool, the real Machine, the real Solver and
# the real Applier. Everything M1 to M4 built, exercised the way a user
# exercises it: press on a handle, move, release.
#
# This is the test that says "the extension scales things". The unit tests
# below it prove the pieces; this one proves they were wired together.
class TcGesture < Minitest::Test
  ScaleTool = HtuScalePlusPlus::Interact::ScaleTool
  Gesture = HtuScalePlusPlus::Interact::Gesture
  Session = HtuScalePlusPlus::Session
  Applier = HtuScalePlusPlus::Model::Applier
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new.axonometric!
    @model = Sketchup::Model.new
    @model.active_view = @view
    @session = Session.new(@model)
    @tool = ScaleTool.new(@session)
  end

  def select_group(min: [0, 0, 0], max: [10, 4, 2], t0: nil)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Cabinet', bounds)
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    @model.selection = Sketchup::Selection.new([group])
    group
  end

  # Activate, draw once so the hit registry is populated, and return the
  # screen position of a handle by id.
  def arm!(handle_set = 'corners')
    HtuScalePlusPlus::Settings.handle_set = handle_set
    @tool.activate
    @tool.draw(@view)
    @session.layout.handles
  end

  # By id, never by position: the de-overlap pass sorts the array by screen x,
  # so `handles.first` is whichever corner happens to be leftmost and changes
  # with the geometry under test.
  def handle_by(id)
    found = @session.layout.handles.find { |h| h.id == id }
    refute_nil(found, "no handle #{id}")
    found
  end

  def press(handle, flags = 0)
    @tool.onLButtonDown(flags, *out(handle.draw_lp), @view)
  end

  def out(point)
    HtuScalePlusPlus::Px.out_xy(point[0], point[1])
  end

  def move_by(handle, dx, dy, flags = 0)
    @tool.onMouseMove(flags, *out([handle.draw_lp[0] + dx, handle.draw_lp[1] + dy]), @view)
  end

  def release(handle, dx = 0.0, dy = 0.0)
    @tool.onLButtonUp(0, *out([handle.draw_lp[0] + dx, handle.draw_lp[1] + dy]), @view)
  end

  def spans(group)
    matrix = group.transformation.to_a
    w = matrix[15].abs < 1.0e-12 ? 1.0 : matrix[15]
    [0, 1, 2].map do |i|
      base = i * 4
      Math.sqrt((matrix[base]**2) + (matrix[base + 1]**2) + (matrix[base + 2]**2)) / w
    end
  end

  # ---------------------------------------------------------- the whole loop

  def test_pressing_moving_and_releasing_scales_the_object
    group = select_group
    arm!
    handle = handle_by(:c0)

    press(handle)
    assert(Applier.busy?, 'an operation must be open for the whole gesture')
    assert_equal(handle.id, @session.dragging_handle_id)

    move_by(handle, 60.0, 0.0)
    refute_equal([1.0, 1.0, 1.0], spans(group).map { |v| v.round(6) },
                 'the object did not change')

    release(handle, 60.0, 0.0)
    refute(Applier.busy?, 'the operation must be committed on release')
    assert_nil(@session.dragging_handle_id)
    assert_equal(1, @model.operations.size, 'ONE undo entry for one gesture')
  end

  # The native Scale tool's model, end to end (D106): click a handle, RELEASE,
  # move with the button up, click again to commit. The whole thing is still one
  # open operation and one undo entry.
  def test_click_move_click_scales_the_object
    group = select_group
    arm!
    handle = handle_by(:c0)

    # Click 1 — press and release at the same point: a click, not a drag.
    press(handle)
    release(handle)
    assert(Applier.busy?, 'the scale stays live after the first click')
    assert(@tool.machine.dragging?, 'still steering with the button up')
    assert_equal(handle.id, @session.dragging_handle_id)

    # Steer with the button UP — the object follows the cursor.
    move_by(handle, 60.0, 0.0)
    refute_equal([1.0, 1.0, 1.0], spans(group).map { |v| v.round(6) },
                 'the object did not follow the cursor between the two clicks')

    # Click 2 — commit wherever the pointer is.
    at = out([handle.draw_lp[0] + 60.0, handle.draw_lp[1]])
    @tool.onLButtonDown(0, *at, @view)
    @tool.onLButtonUp(0, *at, @view)
    refute(Applier.busy?, 'the second click commits')
    assert_nil(@session.dragging_handle_id)
    assert_equal(1, @model.operations.size, 'ONE undo entry for a click-move-click scale')
  end

  def test_a_gesture_is_exactly_one_undo_entry_however_many_moves
    group = select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    10.times { |i| move_by(handle, 6.0 * (i + 1), 0.0) }
    release(handle, 60.0, 0.0)
    assert_equal(1, @model.operations.size)
    assert_equal(:committed, @model.operations.first[:state])
    refute_nil(group.transformation)
  end

  # Every move recomputes from the PRE-DRAG matrix. Accumulating onto the live
  # one compounds float error visibly across a long drag (D24), and would make
  # a drag that returns to its start point not return to its start size.
  def test_returning_the_cursor_returns_the_size
    group = select_group
    arm!
    handle = handle_by(:c0)
    before = group.transformation.to_a.dup
    press(handle)
    move_by(handle, 80.0, 40.0)
    move_by(handle, 0.0, 0.0)
    release(handle)
    after = group.transformation.to_a
    before.each_with_index { |v, i| assert_in_delta(v, after[i], 1.0e-9, "element #{i}") }
  end

  def test_escape_mid_drag_aborts_the_operation
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 50.0, 0.0)
    @tool.onCancel(0, @view)
    refute(Applier.busy?)
    assert_equal(:aborted, @model.operations.first[:state])
  end

  # An external undo has already closed the operation. abort_operation on one
  # that no longer exists raises.
  def test_an_external_undo_does_not_try_to_abort
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 50.0, 0.0)
    # SketchUp's own undo already rolled the operation back and closed it.
    # Calling abort_operation on it now would raise 'no operation open'.
    @model.instance_variable_set(:@open, nil)
    @tool.onCancel(2, @view)
    refute(Applier.busy?)
    assert_empty(@model.operations, 'nothing tried to re-close it')
  end

  # An orbit mid-drag is routine, and any other extension's start_operation
  # would implicitly commit our half-finished one — leaving us holding a handle
  # on an operation that is no longer open.
  def test_suspend_closes_the_operation_on_our_own_terms
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 40.0, 0.0)
    @tool.suspend(@view)
    refute(Applier.busy?)
    assert_equal(:committed, @model.operations.first[:state])
    assert_equal(:suspended, @session.tool_state)
  end

  def test_deactivating_mid_drag_leaves_nothing_open
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 40.0, 0.0)
    @tool.deactivate(@view)
    refute(Applier.busy?)
    refute(Applier.in_gesture?)
  end

  # ----------------------------------------------------------------- feature 16

  # Risk #10. The baseline has to be the matrix from BEFORE the first gesture,
  # captured at begin_gesture and first-write-wins — capturing at commit time
  # records the already-scaled matrix and makes Reset a permanent no-op that
  # survives save and reload.
  # The fixture is DELIBERATELY large: a 70 px drag on the 10x4x2 box leaves it
  # 22 x 9 x 4 pixels on screen, at which size D100 correctly collapses the set
  # to two handles and `c7` no longer exists to grab.
  def test_the_baseline_is_captured_before_the_first_drag
    group = select_group(:max => [100, 40, 20])
    original = group.transformation.to_a.dup
    arm!
    handle = handle_by(:c0)

    press(handle)
    move_by(handle, 70.0, 0.0)
    release(handle, 70.0, 0.0)

    arm!
    second = handle_by(:c7)
    press(second)
    move_by(second, 40.0, 30.0)
    release(second, 40.0, 30.0)

    stored = HtuScalePlusPlus::Model::Baseline.read(group)
    refute_nil(stored)
    original.each_with_index { |v, i| assert_in_delta(v, stored.to_a[i], 1.0e-9, "element #{i}") }
  end

  # -------------------------------------------------------------- modifiers

  def test_shift_makes_the_drag_uniform
    group = select_group
    handle = arm!('corners_faces').find { |h| h.role == :face && h.axes == [0] }
    press(handle, CONSTRAIN_MODIFIER_MASK)
    move_by(handle, 60.0, 0.0, CONSTRAIN_MODIFIER_MASK)
    release(handle, 60.0, 0.0)
    x, y, z = spans(group)
    assert_in_delta(x, y, 1.0e-6, 'shift on a face handle must move all three axes')
    assert_in_delta(x, z, 1.0e-6)
    refute_in_delta(1.0, x, 1.0e-6)
  end

  def test_a_face_handle_without_shift_moves_one_axis_only
    group = select_group
    handle = arm!('corners_faces').find { |h| h.role == :face && h.axes == [0] }
    press(handle)
    move_by(handle, 60.0, 0.0)
    release(handle, 60.0, 0.0)
    x, y, z = spans(group)
    refute_in_delta(1.0, x, 1.0e-6)
    assert_in_delta(1.0, y, 1.0e-6)
    assert_in_delta(1.0, z, 1.0e-6)
  end

  # Ctrl switches to centre-origin MID-DRAG, and the grip is re-derived from
  # the same mouse-down state — so it behaves as though it had been
  # centre-origin all along rather than jumping by whatever had already moved.
  def test_ctrl_switches_the_origin_mid_drag_without_jumping
    select_group
    arm!
    handle = handle_by(:c0)
    gesture = Gesture.new(@session.target, handle, @view)
    assert(gesture.begin!(handle.draw_lp, 'free', 'opposite'))
    from_opposite = gesture.update([handle.draw_lp[0] + 48.0, handle.draw_lp[1]]).factors.dup
    gesture.modes = %w[free center]
    from_centre = gesture.update([handle.draw_lp[0] + 48.0, handle.draw_lp[1]]).factors
    gesture.cancel!
    # 'center' measures half the span, so the same travel is twice as strong.
    # This is the k factor falling out of the gain with no branch in the maths.
    assert_in_delta((from_opposite[0] - 1.0) * 2.0, from_centre[0] - 1.0, 1.0e-9)
  end

  def test_the_modifier_never_writes_to_the_persisted_setting
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle, CONSTRAIN_MODIFIER_MASK | COPY_MODIFIER_MASK)
    move_by(handle, 30.0, 0.0, CONSTRAIN_MODIFIER_MASK | COPY_MODIFIER_MASK)
    release(handle, 30.0, 0.0)
    assert_equal('free', HtuScalePlusPlus::Settings.axis_lock)
    assert_equal('opposite', HtuScalePlusPlus::Settings.origin_mode)
  end

  # ------------------------------------------------------------------ gains

  # D21, and the reason the sensitivity formula is screen-space at all.
  #
  # `f = 1 + du_model / span_model` on a 0.01" panel gives 24 / 0.01 = 2400 for
  # a 24-pixel drag: the feature designed for thin objects would be unusable on
  # them. Screen-space gain with a MIN_SPAN_PX floor bounds the worst case at
  # roughly one doubling per floor-width of travel, whatever the model measures.
  def test_a_thin_panel_does_not_explode
    group = select_group(:max => [10, 4, 0.01])
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, Metrics::MIN_SPAN_PX, 0.0)
    release(handle, Metrics::MIN_SPAN_PX, 0.0)
    spans(group).each_with_index do |s, i|
      assert(s.finite?, "axis #{i}")
      assert_operator(s.abs, :<, 3.0, "axis #{i} moved by #{s} for one floor-width of travel")
      assert_operator(s.abs, :>, 0.1, "axis #{i}")
    end
  end

  # The floor is what bounds it. Below MIN_SPAN_PX of projected span the gain
  # stops shrinking, so the factor stops growing.
  def test_the_gain_floor_is_what_bounds_it
    dirs = { 0 => [1.0, 0.0] }
    tiny = HtuScalePlusPlus::Model::Solver.gains([100.0, 100.0], [100.01, 100.0], dirs)
    assert_in_delta(Metrics::MIN_SPAN_PX, tiny[0])
    wide = HtuScalePlusPlus::Model::Solver.gains([100.0, 100.0], [400.0, 100.0], dirs)
    assert_in_delta(300.0, wide[0])
  end

  # An edge-on axis has near-zero projected span; without the floor it divides
  # by nothing and jumps to a factor of hundreds on the first pixel.
  def test_an_edge_on_axis_stays_draggable_instead_of_exploding
    group = select_group
    @view.projection = lambda do |point|
      Geom::Point3d.new((point[0] * 10.0) + 800.0, 450.0, 0)
    end
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 24.0, 0.0)
    release(handle, 24.0, 0.0)
    spans(group).each { |s| assert_operator(s, :<, 10.0, 'a 24 px drag must stay sane') }
  end

  # --------------------------------------------------------------- degenerate

  # A zero factor is unrecoverable on SU2023-2025 (silently flattened) and an
  # ArgumentError on SU2026. During a drag the user WILL sweep through zero, so
  # it clamps rather than raising sixty times a second.
  def test_dragging_through_zero_clamps_instead_of_flattening
    group = select_group
    handle = arm!('corners_faces').find { |h| h.role == :face && h.axes == [0] }
    press(handle)
    # Far enough past the fixed point to demand a factor near zero and beyond.
    [-40.0, -80.0, -120.0, -200.0].each { |dx| move_by(handle, dx, 0.0) }
    release(handle, -200.0, 0.0)
    spans(group).each_with_index do |s, i|
      assert_operator(s.abs, :>, 0.0, "axis #{i} was flattened")
      assert(s.finite?)
    end
  end

  def test_a_gesture_on_a_dead_target_does_not_open_an_operation
    select_group
    arm!
    handle = handle_by(:c0)
    @session.target.entity.deleted = true
    press(handle)
    refute(Applier.busy?)
    # And the machine must not be left in :dragging with nothing behind it —
    # every subsequent move would try to update a gesture that does not exist.
    refute(@tool.machine.dragging?)
    move_by(handle, 40.0, 0.0)
    release(handle, 40.0, 0.0)
    assert_empty(@model.operations)
  end

  # ------------------------------------------------------------ tool wiring

  def test_hovering_a_handle_highlights_exactly_one
    select_group
    handles = arm!
    handle = handles[3]
    @tool.onMouseMove(0, *out(handle.draw_lp), @view)
    @tool.draw(@view)
    states = @session.layout.handles.group_by(&:state)
    assert_equal(1, states[:hover].size)
    assert_equal(handle.id, states[:hover].first.id)
  end

  # view.invalidate has no HUD-only path, so every repaint re-renders the
  # user's entire 3D scene. One event must never cost two of them.
  def test_one_event_is_one_repaint
    select_group
    arm!
    handle = handle_by(:c0)
    @view.instance_variable_set(:@invalidations, 0)
    @tool.onMouseMove(0, *out(handle.draw_lp), @view)
    assert_equal(1, @view.invalidations, 'hover change')

    @view.instance_variable_set(:@invalidations, 0)
    press(handle)
    assert_equal(1, @view.invalidations, 'drag begin')

    @view.instance_variable_set(:@invalidations, 0)
    move_by(handle, 20.0, 0.0)
    assert_equal(1, @view.invalidations, 'drag update')
  end

  def test_moving_over_nothing_after_hovering_repaints_once_then_stops
    select_group
    arm!
    handle = handle_by(:c0)
    @tool.onMouseMove(0, *out(handle.draw_lp), @view)
    @view.instance_variable_set(:@invalidations, 0)
    @tool.onMouseMove(0, 10, 10, @view)
    assert_equal(1, @view.invalidations)
    @tool.onMouseMove(0, 11, 11, @view)
    assert_equal(1, @view.invalidations, 'nothing changed, so nothing repaints')
  end

  def test_the_status_line_reports_the_live_size_during_a_drag
    select_group
    arm!
    handle = handle_by(:c0)
    press(handle)
    move_by(handle, 40.0, 0.0)
    assert_match(/x/, Sketchup.status_text)
    release(handle, 40.0, 0.0)
    assert_match(/click a handle/, Sketchup.status_text)
  end

  def test_deactivate_puts_the_cursor_back
    select_group
    arm!
    @tool.deactivate(@view)
    assert_equal(HtuScalePlusPlus::Interact::Cursors::DEFAULT, UI.cursor)
  end

  def test_clicking_empty_space_starts_nothing
    select_group
    arm!
    @tool.onLButtonDown(0, 5, 5, @view)
    refute(Applier.busy?)
    assert_nil(@session.dragging_handle_id)
  end
end

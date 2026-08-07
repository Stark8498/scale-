# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Features #14 and #15, and the sentinel that is the whole reason the first of
# them is not four lines.
class TcSnapping < Minitest::Test
  Snapping = HtuScalePlusPlus::Model::Snapping
  ParentFit = HtuScalePlusPlus::Model::ParentFit
  Settings = HtuScalePlusPlus::Settings
  Metrics = HtuScalePlusPlus::Metrics
  MM = 1.0 / 25.4

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new.axonometric!
    @model = Sketchup::Model.new
    @model.active_view = @view
  end

  def box(min: [0, 0, 0], max: [10, 4, 2], name: 'Widget')
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    Sketchup::ComponentDefinition.new(name, bounds)
  end

  def target(definition = box, t0 = nil)
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    @model.selection = Sketchup::Selection.new([group])
    HtuScalePlusPlus::Model::Target.new(group, @model)
  end

  # Selects a group AND resolves it, so a tick test cannot silently be a test
  # about having no target.
  def session(definition = box, t0 = nil)
    target(definition, t0)
    s = HtuScalePlusPlus::Session.new(@model)
    s.refresh_target!
    assert(s.target?, 'the fixture did not resolve')
    s
  end

  def units!(code)
    @model.options['UnitsOptions']['LengthUnit'] = code
  end

  # ------------------------------------------------------------- the sentinel

  # 0.0 does not mean "snap to nothing". It means "derive it from the model's
  # own units", which is the default because a joiner in millimetres and a
  # joiner in sixteenths want different grids and neither should have to say so.
  def test_zero_derives_the_increment_from_the_model_units
    Settings.snap_increment = 0.0
    units!(Snapping::MILLIMETRES)
    assert_in_delta(MM, Snapping.increment(@model))
    units!(Snapping::INCHES)
    assert_in_delta(1.0 / 16.0, Snapping.increment(@model))
    units!(Snapping::METRES)
    assert_in_delta(10.0 * MM, Snapping.increment(@model))
  end

  # A centimetre grid is far too coarse to snap furniture to.
  def test_centimetres_still_derive_a_millimetre
    Settings.snap_increment = 0.0
    units!(Snapping::CENTIMETRES)
    assert_in_delta(MM, Snapping.increment(@model))
  end

  def test_a_stored_increment_wins_over_the_sentinel
    Settings.snap_increment = 0.5
    units!(Snapping::MILLIMETRES)
    assert_in_delta(0.5, Snapping.increment(@model))
  end

  def test_unreadable_units_fall_back_rather_than_raising
    Settings.snap_increment = 0.0
    @model.options = nil
    assert_in_delta(Snapping::FALLBACK, Snapping.increment(@model))
  end

  def test_an_unknown_unit_code_falls_back
    Settings.snap_increment = 0.0
    units!(99)
    assert_in_delta(Snapping::FALLBACK, Snapping.increment(@model))
  end

  # --------------------------------------------------------------- the maths

  def test_snap_goes_to_the_nearest_multiple
    assert_in_delta(1.0, Snapping.snap(1.2, 0.5))
    assert_in_delta(1.5, Snapping.snap(1.3, 0.5))
    assert_in_delta(0.0, Snapping.snap(0.2, 0.5))
  end

  # A negative length is a mirrored axis, which is a legitimate state (D22).
  # Snapping it from the wrong side would flip the object back.
  def test_snap_preserves_sign
    assert_in_delta(-1.5, Snapping.snap(-1.3, 0.5))
    assert_operator(Snapping.snap(-0.4, 0.5), :<=, 0.0)
  end

  def test_snap_refuses_a_nonsense_step_rather_than_dividing_by_it
    assert_in_delta(1.234, Snapping.snap(1.234, 0.0))
    assert_in_delta(1.234, Snapping.snap(1.234, -1.0))
    assert(Snapping.snap(Float::NAN, 0.5).nan?)
  end

  def test_apply_is_a_no_op_while_snapping_is_off
    Settings.snap_enabled = false
    assert_in_delta(1.234, Snapping.apply(1.234, session))
    Settings.snap_enabled = true
    Settings.snap_increment = 0.5
    assert_in_delta(1.0, Snapping.apply(1.234, session))
  end

  # ---------------------------------------------------------------- the ticks

  def test_no_ticks_while_snapping_is_off
    Settings.snap_enabled = false
    s = session
    assert_empty(Snapping.ticks(0, s))
    assert_nil(Snapping.tick_table(s), 'nil, not empty — the renderer must tell them apart')
  end

  def test_the_ticks_are_the_increment_grid_along_the_axis
    Settings.snap_enabled = true
    Settings.snap_increment = 2.0
    values = Snapping.ticks(0, session) # the X span is 10"
    assert_equal([0.0, 2.0, 4.0, 6.0, 8.0, 10.0], values)
  end

  def test_the_ticks_stop_at_the_end_of_the_object
    Settings.snap_enabled = true
    Settings.snap_increment = 3.0
    assert_equal([0.0, 3.0, 6.0, 9.0], Snapping.ticks(0, session))
  end

  # At a millimetre grid on a wall-sized object this is 25 000 segments
  # composited into a grey smear that hides the shaft it annotates.
  def test_an_absurd_tick_count_is_refused_outright
    Settings.snap_enabled = true
    Settings.snap_increment = MM
    assert_empty(Snapping.ticks(0, session(box(:max => [1000, 4, 2]))),
                 "cap is #{Snapping::TICK_CAP}")
  end

  def test_a_flat_axis_has_no_grid
    Settings.snap_enabled = true
    Settings.snap_increment = 1.0
    assert_empty(Snapping.ticks(2, session(box(:max => [10, 4, 0]))))
  end

  def test_the_table_covers_all_three_axes
    Settings.snap_enabled = true
    Settings.snap_increment = 1.0
    table = Snapping.tick_table(session)
    assert_equal([0, 1, 2], table.keys)
    assert_equal(11, table[0].size)
  end

  # layout_input is built on EVERY frame, not only the ones that rebuild, so a
  # 400-tick grid recomputed there is twelve hundred Floats a frame describing
  # numbers that did not change.
  def test_the_grid_is_memoised_until_something_invalidates
    Settings.snap_enabled = true
    Settings.snap_increment = 1.0
    s = session
    first = s.snap_ticks
    assert_same(first, s.snap_ticks, 'recomputed for an unchanged frame')

    s.invalidate(:target)
    refute_same(first, s.snap_ticks, 'a scale must move the grid')
    assert_equal(first, s.snap_ticks)
  end

  def test_switching_snapping_off_clears_the_grid
    Settings.snap_enabled = true
    Settings.snap_increment = 1.0
    s = session
    refute_nil(s.snap_ticks)
    Settings.snap_enabled = false
    s.invalidate(:settings)
    assert_nil(s.snap_ticks)
  end

  # --------------------------------------------------------- drawn ticks

  def test_ticks_are_one_batched_call_and_every_fifth_is_longer
    Settings.snap_enabled = true
    Settings.snap_increment = 1.0
    s = session
    s.layout.ensure!(@view, s.layout_input)
    segments = s.layout.snap_segments
    refute_empty(segments)
    assert_equal(0, segments.size % 4, 'GL_LINES pairs')

    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    HtuScalePlusPlus::Render::Parts::SnapTicks.paint(canvas, segments)
    assert_equal(1, @view.draws.size)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  # Below a few pixels apart there is no grid you could aim at, so drawing one
  # is a lie told in grey.
  def test_ticks_closer_than_the_eye_can_separate_are_dropped
    Settings.snap_enabled = true
    Settings.snap_increment = 0.02 # 10" span -> 500 ticks along ~100 px
    s = session
    dense = HtuScalePlusPlus::Render::Parts::SnapTicks.build(
      s.layout.tap { |l| l.ensure!(@view, s.layout_input) }.dims,
      { 0 => (0..500).map { |i| i * 0.02 }, 1 => [], 2 => [] }
    )
    assert_empty(dense)
  end

  # --------------------------------------------------------------- parent fit

  # The parent's definition bounds and the child's transformation are already
  # expressed in ONE frame, so the whole feature is a division — and
  # instance.bounds, which would over-report for anything rotated, never enters.
  def test_stretch_fills_each_selected_axis_independently
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]))
    child.entity.parent = parent
    assert_equal([10.0, 10.0, 10.0], ParentFit.factors(child, 'stretch', 'xyz'))
  end

  def test_stretch_respects_the_axis_subset
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]))
    child.entity.parent = parent
    assert_equal([10.0, 1.0, 1.0], ParentFit.factors(child, 'stretch', 'x'))
    assert_equal([10.0, 10.0, 1.0], ParentFit.factors(child, 'stretch', 'xy'))
  end

  # fit stays INSIDE, so it takes the smallest ratio; fill covers, so the
  # largest. One uniform factor either way — that is what makes them uniform.
  def test_fit_takes_the_smallest_ratio_and_fill_the_largest
    parent = box(:max => [100, 40, 60], :name => 'Carcass')
    child = target(box(:max => [10, 10, 10]))
    child.entity.parent = parent
    assert_equal([4.0, 4.0, 4.0], ParentFit.factors(child, 'fit', 'xyz'))
    assert_equal([10.0, 10.0, 10.0], ParentFit.factors(child, 'fill', 'xyz'))
  end

  def test_fit_only_considers_the_selected_axes
    parent = box(:max => [100, 40, 60], :name => 'Carcass')
    child = target(box(:max => [10, 10, 10]))
    child.entity.parent = parent
    # z is excluded, so the 6x ratio does not enter the minimum, and z is left
    # alone rather than being scaled by the answer.
    assert_equal([4.0, 4.0, 1.0], ParentFit.factors(child, 'fit', 'xy'))
  end

  # The child's own transformation is part of the measurement: an already
  # doubled child needs half the factor to reach the same parent.
  def test_the_childs_existing_scale_is_accounted_for
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    scaled = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0), 2.0, 1.0, 1.0)
    child = target(box(:max => [10, 4, 2]), scaled)
    child.entity.parent = parent
    assert_in_delta(5.0, ParentFit.factors(child, 'stretch', 'xyz')[0])
  end

  # SketchUp parks a uniform scale in element 15, not on the diagonal.
  def test_a_uniform_scale_parked_in_element_15_is_divided_out
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]), Geom::Transformation.scaling(2.0))
    child.entity.parent = parent
    assert_in_delta(5.0, ParentFit.factors(child, 'stretch', 'xyz')[0])
  end

  # Scaling a top-level object to "the model's extents" would be a spectacular
  # and unrecoverable surprise.
  def test_a_top_level_object_is_refused_with_a_sentence
    child = target
    child.entity.parent = nil
    assert_nil(ParentFit.factors(child))
    assert_match(/not inside a group or component/, ParentFit.reason)
  end

  def test_the_model_itself_is_not_a_parent
    child = target
    child.entity.parent = @model
    assert_nil(ParentFit.factors(child))
    assert_match(/not inside a group or component/, ParentFit.reason)
  end

  def test_an_empty_parent_is_refused
    child = target
    child.entity.parent = Sketchup::ComponentDefinition.new('Hollow', Geom::BoundingBox.new)
    assert_nil(ParentFit.factors(child))
    assert_match(/no size/, ParentFit.reason)
  end

  def test_a_flat_child_is_refused_on_the_axis_it_is_flat_on
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 0]))
    child.entity.parent = parent
    assert_nil(ParentFit.factors(child, 'stretch', 'xyz'))
    assert_match(/flat/, ParentFit.reason)
    # ...but not on an axis it has.
    assert_equal([10.0, 1.0, 1.0], ParentFit.factors(child, 'stretch', 'x'))
  end

  def test_applying_it_is_one_operation_and_scales_in_place
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]))
    child.entity.parent = parent
    centre_before = Geom::Point3d.new(*child.box.center_a).transform(child.entity.transformation)

    assert(ParentFit.apply(child, ParentFit.centre_grip(child)))
    assert_equal(1, @model.operations.size)
    assert_equal(:committed, @model.operations.first[:state])

    centre_after = Geom::Point3d.new(*child.box.center_a).transform(child.entity.transformation)
    assert_in_delta(centre_before.x, centre_after.x, 1.0e-9, 'it must not move')
    assert_in_delta(centre_before.y, centre_after.y, 1.0e-9)
    assert_in_delta(centre_before.z, centre_after.z, 1.0e-9)
  end

  # Risk #10 again, from the other entry point: a command that resizes without
  # a baseline makes Reset a permanent no-op for that object.
  def test_applying_it_records_a_baseline_first
    parent = box(:max => [100, 40, 20], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]))
    child.entity.parent = parent
    original = child.entity.transformation.to_a.dup

    ParentFit.apply(child, ParentFit.centre_grip(child))
    stored = HtuScalePlusPlus::Model::Baseline.read(child.entity)
    refute_nil(stored)
    original.each_with_index { |v, i| assert_in_delta(v, stored.to_a[i], 1.0e-9) }
  end

  def test_an_object_that_already_fits_is_left_alone
    parent = box(:max => [10, 4, 2], :name => 'Carcass')
    child = target(box(:max => [10, 4, 2]))
    child.entity.parent = parent
    refute(ParentFit.apply(child, ParentFit.centre_grip(child)))
    assert_empty(@model.operations, 'no undo entry for doing nothing')
    assert_match(/already fits/, ParentFit.reason)
  end

  def test_the_centre_grip_holds_the_centre_still
    child = target
    grip = ParentFit.centre_grip(child)
    assert_equal(child.box.center_a, grip[:fixed_def])
    assert_equal([0, 1, 2], grip[:axes])
  end

  # ------------------------------------------------- snapping to a neighbour

  # A nearby object's size is a FACT about what the user is matching; the grid
  # is a guess about what round number they want. When the fact is closer, it
  # wins.
  def with_references(values)
    s = session
    s.define_singleton_method(:reference_values) { values }
    s
  end

  def test_a_nearby_size_beats_the_grid_when_it_is_closer
    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = true
    HtuScalePlusPlus::Settings.snap_increment = 1.0
    s = with_references([10.4])
    assert_in_delta(10.4, Snapping.apply(10.42, s), 1.0e-9)
  end

  def test_the_grid_wins_when_it_is_closer
    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = true
    HtuScalePlusPlus::Settings.snap_increment = 1.0
    s = with_references([10.4])
    assert_in_delta(10.0, Snapping.apply(10.05, s), 1.0e-9)
  end

  # A reference far outside the grid's own reach is not something the user is
  # aiming at — it is just the nearest number in a list, and pulling the drag
  # to it would feel like the tool fighting back.
  def test_a_distant_reference_does_not_pull_the_drag
    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = true
    HtuScalePlusPlus::Settings.snap_increment = 1.0
    s = with_references([40.0])
    assert_in_delta(10.0, Snapping.apply(10.2, s), 1.0e-9)
  end

  def test_switching_reference_snapping_off_leaves_the_grid
    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = false
    HtuScalePlusPlus::Settings.snap_increment = 1.0
    s = with_references([10.4])
    assert_in_delta(10.0, Snapping.apply(10.42, s), 1.0e-9)
    assert_empty(Snapping.reference_candidates(s))
  end

  def test_snapping_off_entirely_ignores_references_too
    HtuScalePlusPlus::Settings.snap_enabled = false
    HtuScalePlusPlus::Settings.snap_to_reference = true
    s = with_references([10.4])
    assert_in_delta(10.42, Snapping.apply(10.42, s), 1.0e-9)
  end

  # Snapping is L3 and Session is L7, so the session arrives duck-typed. One
  # that predates the feature must not take the drag down with it.
  def test_a_session_that_cannot_answer_is_not_an_error
    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = true
    HtuScalePlusPlus::Settings.snap_increment = 1.0
    bare = Object.new
    bare.define_singleton_method(:model) { Sketchup::Model.new }
    assert_empty(Snapping.reference_candidates(bare))
    assert_in_delta(10.0, Snapping.apply(10.2, bare), 1.0e-9)
  end
end

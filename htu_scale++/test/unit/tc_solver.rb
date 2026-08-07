# frozen_string_literal: true

require_relative '../support/su_stub'

# Risk #1: wrong multiplication side / wrong fixed point.
#
# It is non-commutative, and it passes the first smoke test on an axis-aligned
# box at the top level while being wrong on every rotated or nested group. Two
# independent design passes asserted opposite answers, each calling the other
# the #1 bug. This file settles it against hand-computed corner coordinates,
# with no SketchUp involved.
class TcSolver < Minitest::Test
  Solver = HtuScalePlusPlus::Model::Solver
  Applier = HtuScalePlusPlus::Model::Applier
  Target = HtuScalePlusPlus::Model::Target
  OrientedBox = HtuScalePlusPlus::Geo::OrientedBox
  Metrics = HtuScalePlusPlus::Metrics

  Handle = Struct.new(:id, :role, :index, :axes, :anchor_def, :opposite_def,
                      keyword_init: true)

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Settings.uniform_from_corner = true
  end

  # ------------------------------------------------------------- fixtures

  def bounds(min, max)
    b = Geom::BoundingBox.new
    b.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    b
  end

  def make_box(min = [0, 0, 0], max = [10, 4, 2])
    OrientedBox.new(bounds(min, max))
  end

  def make_target(min: [0, 0, 0], max: [10, 4, 2], t0: nil, edit_tf: nil)
    definition = Sketchup::ComponentDefinition.new('Widget', bounds(min, max))
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    model = Sketchup::Model.new
    model.edit_transform = edit_tf || Geom::Transformation.new
    Target.new(group, model)
  end

  # A corner handle, with the opposite point computed by the box itself so the
  # test cannot quietly encode a different convention than the code.
  def corner_handle(box, ix, iy, iz)
    anchor = box.corner_a(ix, iy, iz)
    Handle.new(:id => :"c_#{ix}#{iy}#{iz}", :role => :corner,
               :index => ix | (iy << 1) | (iz << 2), :axes => [0, 1, 2],
               :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
  end

  def face_handle(box, axis, side)
    anchor = box.face_center_a(axis, side)
    Handle.new(:id => :"f_#{axis}#{side}", :role => :face,
               :index => 8 + (axis * 2) + side, :axes => [axis],
               :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
  end

  # +90 degrees about Z, then a translation. Chosen because the rotation maps
  # (x, y) -> (-y, x), which makes every expected coordinate below computable
  # by hand rather than by running the code under test.
  def rotated_t0
    rotation = Geom::Transformation.rotation(Geom::Point3d.new(0, 0, 0),
                                             Geom::Vector3d.new(0, 0, 1),
                                             Math::PI / 2.0)
    Geom::Transformation.translation([100, 50, 0]) * rotation
  end

  def assert_point(expected, actual, message = nil)
    3.times do |i|
      assert_in_delta(expected[i], actual.to_a[i], 1.0e-9,
                      "#{message} component #{i}: #{actual.inspect}")
    end
  end

  # ------------------------------------------------------------------ grip

  def test_opposite_is_the_default_origin_and_fixes_the_far_corner
    box = make_box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'free', 'opposite', box)
    assert_equal([0.0, 0.0, 0.0], grip[:fixed_def])
    assert_equal([10.0, 4.0, 2.0], grip[:anchor_def])
    assert_equal([10.0, 4.0, 2.0], grip[:ref_def])
  end

  def test_center_origin_fixes_the_centre
    box = make_box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'free', 'center', box)
    assert_equal([5.0, 2.0, 1.0], grip[:fixed_def])
  end

  # In 'handle' mode the grabbed point is the fixed one, so gain has to be
  # measured to the OPPOSITE corner instead — otherwise it is measured to
  # itself, which is zero, which is the 24 LP floor, which is a factor of 5 per
  # pixel.
  def test_handle_origin_fixes_the_grab_and_measures_to_the_opposite
    box = make_box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'free', 'handle', box)
    assert_equal([10.0, 4.0, 2.0], grip[:fixed_def])
    assert_equal([0.0, 0.0, 0.0], grip[:ref_def])
  end

  def test_axis_lock_selects_the_axes
    box = make_box
    handle = corner_handle(box, 1, 1, 1)
    assert_equal([0], Solver.grip(handle, 'x', 'opposite', box)[:axes])
    assert_equal([1], Solver.grip(handle, 'y', 'opposite', box)[:axes])
    assert_equal([2], Solver.grip(handle, 'z', 'opposite', box)[:axes])
    assert_equal([0, 1, 2], Solver.grip(handle, 'xyz', 'opposite', box)[:axes])
    assert_equal([0, 1, 2], Solver.grip(handle, 'free', 'opposite', box)[:axes])
  end

  def test_a_face_handle_drives_only_its_own_axis_in_free_lock
    box = make_box
    grip = Solver.grip(face_handle(box, 1, 1), 'free', 'opposite', box)
    assert_equal([1], grip[:axes])
    refute(grip[:uniform])
  end

  def test_uniform_is_xyz_always_and_free_corner_only_when_enabled
    box = make_box
    corner = corner_handle(box, 1, 1, 1)
    face = face_handle(box, 0, 1)
    assert(Solver.grip(corner, 'xyz', 'opposite', box)[:uniform])
    assert(Solver.grip(face, 'xyz', 'opposite', box)[:uniform])
    assert(Solver.grip(corner, 'free', 'opposite', box)[:uniform])
    HtuScalePlusPlus::Settings.uniform_from_corner = false
    refute(Solver.grip(corner, 'free', 'opposite', box)[:uniform])
  end

  def test_outward_signs_point_away_from_the_centre
    box = make_box
    assert_equal([1.0, 1.0, 1.0], Solver.grip(corner_handle(box, 1, 1, 1),
                                              'free', 'opposite', box)[:signs])
    assert_equal([-1.0, -1.0, -1.0], Solver.grip(corner_handle(box, 0, 0, 0),
                                                 'free', 'opposite', box)[:signs])
    # A face handle is centred on the other two axes, so those signs are zero
    # rather than an arbitrary +1.
    assert_equal([0.0, 1.0, 0.0], Solver.grip(face_handle(box, 1, 1),
                                              'free', 'opposite', box)[:signs])
  end

  # ------------------------------------------------------------------ gains

  def test_gain_is_the_projected_screen_span
    dirs = { 0 => [1.0, 0.0] }
    gains = Solver.gains([100.0, 100.0], [300.0, 100.0], dirs)
    assert_in_delta(200.0, gains[0])
  end

  def test_gain_floors_at_min_span_so_an_edge_on_axis_stays_draggable
    dirs = { 0 => [1.0, 0.0] }
    gains = Solver.gains([100.0, 100.0], [100.5, 100.0], dirs)
    assert_in_delta(Metrics::MIN_SPAN_PX, gains[0])
  end

  # The per-mode k factor is supposed to fall out of the gain rather than be
  # branched on: 'center' measures half the span, so the same cursor travel
  # produces twice the change in factor.
  def test_center_mode_is_twice_as_sensitive_without_a_mode_branch
    box = make_box
    dirs = { 0 => [1.0, 0.0], 1 => [0.0, -1.0], 2 => [0.0, 1.0] }
    axis_lens = [1.0, 1.0, 1.0]

    opposite = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    centre = Solver.grip(face_handle(box, 0, 1), 'x', 'center', box)

    far = Solver.plan_from_drag(opposite, box, axis_lens,
                                { 0 => 200.0 }, dirs, [100.0, 0.0])
    near = Solver.plan_from_drag(centre, box, axis_lens,
                                 { 0 => 100.0 }, dirs, [100.0, 0.0])
    assert_in_delta(1.5, far.factors[0])
    assert_in_delta(2.0, near.factors[0])
    assert_in_delta(far.factors[0] - 1.0, (near.factors[0] - 1.0) / 2.0)
  end

  # ------------------------------------------------------------- drag plans

  def test_dragging_one_full_span_outward_doubles_that_axis
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    dirs = { 0 => [1.0, 0.0] }
    plan = Solver.plan_from_drag(grip, box, [1.0, 1.0, 1.0], { 0 => 100.0 },
                                 dirs, [100.0, 0.0])
    assert_in_delta(2.0, plan.factors[0])
    assert_in_delta(1.0, plan.factors[1])
    assert_in_delta(1.0, plan.factors[2])
    assert_in_delta(20.0, plan.lengths[0])
    assert_in_delta(4.0, plan.lengths[1])
  end

  def test_dragging_inward_shrinks
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_drag(grip, box, [1.0, 1.0, 1.0], { 0 => 100.0 },
                                 { 0 => [1.0, 0.0] }, [-50.0, 0.0])
    assert_in_delta(0.5, plan.factors[0])
    assert_in_delta(5.0, plan.lengths[0])
  end

  def test_uniform_drag_moves_all_three_axes_by_the_same_factor
    box = make_box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'xyz', 'opposite', box)
    dirs = { 0 => [1.0, 0.0], 1 => [0.0, -1.0], 2 => [0.0, 1.0] }
    gain = { 0 => 100.0, 1 => 40.0, 2 => 20.0 }
    plan = Solver.plan_from_drag(grip, box, [1.0, 1.0, 1.0], gain, dirs, [50.0, 0.0])
    assert_in_delta(plan.factors[0], plan.factors[1])
    assert_in_delta(plan.factors[1], plan.factors[2])
    # The driver is the axis with the LARGEST gain (the one the cursor tracks
    # most legibly), not simply the first — axis 0 here, gain 100.
    assert_in_delta(1.5, plan.factors[0])
  end

  # D21: gain comes from SCREEN travel, so the same drag produces the same
  # factor on a 0.01" panel and a 1000" box. The formula the design rejected
  # (1 + du_model/span_model) fails this by five orders of magnitude.
  def test_sensitivity_is_independent_of_model_scale
    dirs = { 0 => [1.0, 0.0] }
    results = [make_box([0, 0, 0], [0.01, 0.004, 0.002]),
               make_box([0, 0, 0], [1.0, 0.4, 0.2]),
               make_box([0, 0, 0], [1000.0, 400.0, 200.0])].map do |box|
      grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
      Solver.plan_from_drag(grip, box, [1.0, 1.0, 1.0], { 0 => 120.0 },
                            dirs, [60.0, 0.0]).factors[0]
    end
    assert_equal(1, results.map { |f| f.round(9) }.uniq.size,
                 "factors diverged with model scale: #{results.inspect}")
    assert_in_delta(1.5, results.first)
  end

  # ----------------------------------------------------------- typed plans

  def test_plan_from_lengths_hits_the_requested_world_length
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, [1.0, 1.0, 1.0], [25.0, nil, nil])
    assert_in_delta(2.5, plan.factors[0])
    assert_in_delta(1.0, plan.factors[1])
    assert_in_delta(25.0, plan.lengths[0])
  end

  def test_plan_from_lengths_accounts_for_the_instances_own_scale
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    # The instance is already scaled 3x, so 10 DEF units are 30 world inches
    # and reaching 60 needs a factor of 2, not 6.
    plan = Solver.plan_from_lengths(grip, box, [3.0, 1.0, 1.0], [60.0, nil, nil])
    assert_in_delta(2.0, plan.factors[0])
    assert_in_delta(60.0, plan.lengths[0])
  end

  def test_plan_from_lengths_drives_all_axes_when_uniform
    box = make_box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'xyz', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, [1.0, 1.0, 1.0], [20.0, nil, nil])
    assert_in_delta(2.0, plan.factors[0])
    assert_in_delta(2.0, plan.factors[1])
    assert_in_delta(2.0, plan.factors[2])
  end

  # ----------------------------------------------------------------- clamp

  def test_clamp_never_lets_an_extent_reach_zero
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, [1.0, 1.0, 1.0], [0.0, nil, nil])
    refute_in_delta(0.0, plan.factors[0], 1.0e-12)
    assert_operator(plan.lengths[0].abs, :>=, Metrics::MIN_EXTENT_IN * 0.999)
  end

  # Negative scale is intentional mirroring and is API-equivalent to the native
  # Flip tool, so the clamp is on |f| and never on f.
  def test_mirroring_is_preserved
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, [1.0, 1.0, 1.0], [-20.0, nil, nil])
    assert_in_delta(-2.0, plan.factors[0])
    assert_operator(plan.factors[0], :<, 0.0)
  end

  def test_a_tiny_negative_factor_keeps_its_sign_when_clamped
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.clamp(Solver.build(grip, box, [1.0, 1.0, 1.0], [-1.0e-30, 1.0, 1.0]),
                        box, [1.0, 1.0, 1.0])
    assert_operator(plan.factors[0], :<, 0.0)
    assert_operator(plan.lengths[0].abs, :>=, Metrics::MIN_EXTENT_IN * 0.999)
  end

  # A NaN factor does not merely produce a wrong size: it reaches
  # view.draw2d, raises every frame, and trips the breaker that draws
  # EVERYTHING. It has to die here.
  def test_non_finite_factors_are_neutralised
    box = make_box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    [Float::NAN, Float::INFINITY, -Float::INFINITY].each do |bad|
      plan = Solver.clamp(Solver.build(grip, box, [1.0, 1.0, 1.0], [bad, 1.0, 1.0]),
                          box, [1.0, 1.0, 1.0])
      assert(plan.factors[0].finite?, "#{bad} survived the clamp")
      assert_in_delta(1.0, plan.factors[0])
    end
  end

  def test_clamp_tolerates_a_zero_thickness_axis
    box = make_box([0, 0, 5], [10, 4, 5])
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_drag(grip, box, [1.0, 1.0, 1.0], { 0 => 100.0 },
                                 { 0 => [1.0, 0.0] }, [50.0, 0.0])
    assert(plan.factors.all? { |f| f.finite? })
    assert_in_delta(0.0, plan.lengths[2])
  end

  # ------------------------------------------------- THE composition proof

  def test_right_multiply_reproduces_hand_computed_world_corners
    target = make_target(:t0 => rotated_t0)
    box = target.box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, target.axis_lens, [20.0, nil, nil])
    assert_in_delta(2.0, plan.factors[0])

    composed = Applier.compose(target, plan)

    # By hand: DEF (10,4,2) scales about (0,0,0) by (2,1,1) to (20,4,2); the
    # +90 degree Z rotation maps (x,y) -> (-y,x) giving (-4,20,2); the
    # translation adds (100,50,0) giving (96,70,2).
    assert_point([96.0, 70.0, 2.0],
                 Geom::Point3d.new(10, 4, 2).transform(composed),
                 'far corner under t0 * S')

    # The fixed point must not move at all.
    assert_point([100.0, 50.0, 0.0],
                 Geom::Point3d.new(0, 0, 0).transform(composed),
                 'fixed point under t0 * S')
  end

  def test_left_multiply_is_demonstrably_wrong_on_a_rotated_instance
    target = make_target(:t0 => rotated_t0)
    box = target.box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, target.axis_lens, [20.0, nil, nil])

    scaling = Geom::Transformation.scaling(Geom::Point3d.new(*plan.fixed_def),
                                           *plan.factors)
    wrong = scaling * target.t0

    # Same DEF point, the other multiplication order: (10,4,2) -> t0 ->
    # (96,60,2) -> S -> (192,60,2). The fixed point moves too, from (100,50,0)
    # to (200,50,0) — which is the "scales about the wrong point" symptom, and
    # it grows with distance from the origin, so it is invisible on a test
    # model sitting at the origin and glaring on a real one.
    assert_point([192.0, 60.0, 2.0], Geom::Point3d.new(10, 4, 2).transform(wrong))
    assert_point([200.0, 50.0, 0.0], Geom::Point3d.new(0, 0, 0).transform(wrong))

    right = Applier.compose(target, plan)
    refute_equal(right.to_a.map { |v| v.round(9) }, wrong.to_a.map { |v| v.round(9) },
                 'the two multiplication orders agreed — the fixture is not rotated')
  end

  def test_the_grabbed_handles_opposite_corner_stays_fixed_in_world_space
    target = make_target(:t0 => rotated_t0)
    box = target.box
    [[1, 1, 1], [0, 1, 0], [1, 0, 1]].each do |ix, iy, iz|
      handle = corner_handle(box, ix, iy, iz)
      grip = Solver.grip(handle, 'xyz', 'opposite', box)
      plan = Solver.plan_from_drag(grip, box, target.axis_lens, { 0 => 80.0 },
                                   { 0 => [1.0, 0.0] }, [40.0, 0.0])
      composed = Applier.compose(target, plan)
      before = Geom::Point3d.new(*handle.opposite_def).transform(target.t0)
      after = Geom::Point3d.new(*handle.opposite_def).transform(composed)
      assert_point(before.to_a, after, "corner #{ix}#{iy}#{iz} opposite moved")
    end
  end

  def test_center_mode_keeps_the_world_centre_fixed
    target = make_target(:t0 => rotated_t0)
    box = target.box
    grip = Solver.grip(corner_handle(box, 1, 1, 1), 'xyz', 'center', box)
    plan = Solver.plan_from_drag(grip, box, target.axis_lens, { 0 => 80.0 },
                                 { 0 => [1.0, 0.0] }, [40.0, 0.0])
    composed = Applier.compose(target, plan)
    centre = box.center_def
    assert_point(centre.transform(target.t0).to_a, centre.transform(composed),
                 'centre moved in center origin mode')
  end

  def test_composition_holds_on_a_mirrored_instance
    mirrored = rotated_t0 * Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                         -1.0, 1.0, 1.0)
    target = make_target(:t0 => mirrored)
    box = target.box
    # Mirroring does not change a length: axis_len takes the column magnitude.
    assert_in_delta(1.0, target.axis_len(0))
    assert_in_delta(10.0, target.length(0))

    handle = corner_handle(box, 1, 1, 1)
    grip = Solver.grip(handle, 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, target.axis_lens, [20.0, nil, nil])
    composed = Applier.compose(target, plan)

    before = Geom::Point3d.new(*handle.opposite_def).transform(target.t0)
    after = Geom::Point3d.new(*handle.opposite_def).transform(composed)
    assert_point(before.to_a, after, 'fixed corner moved on a mirrored instance')

    # Only axis 0 is scaled, so the grabbed corner travels exactly the length
    # the axis gained — 10" — even though the instance is mirrored. Asserting
    # the whole diagonal doubled would be wrong: the other two components did
    # not change.
    grabbed_before = Geom::Point3d.new(*handle.anchor_def).transform(target.t0)
    grabbed_after = Geom::Point3d.new(*handle.anchor_def).transform(composed)
    assert_in_delta(10.0, grabbed_before.distance(grabbed_after))
    assert_in_delta(20.0, plan.lengths[0])
  end

  # Nested under a scaled parent: the instance transformation is relative to
  # its CONTEXT, so the solve is unchanged, but every world length doubles.
  # Reading instance.bounds instead of definition.bounds is what breaks here.
  def test_a_nested_target_reports_world_lengths_through_the_edit_transform
    parent = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0), 2.0, 2.0, 2.0)
    target = make_target(:t0 => rotated_t0, :edit_tf => parent)

    assert_in_delta(2.0, target.axis_len(0))
    assert_in_delta(20.0, target.length(0))

    box = target.box
    grip = Solver.grip(face_handle(box, 0, 1), 'x', 'opposite', box)
    plan = Solver.plan_from_lengths(grip, box, target.axis_lens, [40.0, nil, nil])
    # 20 world inches now, 40 wanted, so the factor is 2 — not 4.
    assert_in_delta(2.0, plan.factors[0])
    assert_in_delta(40.0, plan.lengths[0])

    # And the matrix we assign is still in the CONTEXT frame, so it must not
    # contain the parent scale.
    composed = Applier.compose(target, plan)
    assert_point([96.0, 70.0, 2.0], Geom::Point3d.new(10, 4, 2).transform(composed))
  end

  def test_uniform_scale_parked_in_element_15_is_not_missed
    # Geom::Transformation.scaling(2) expresses itself as 1/2 in element 15
    # rather than 2 on the diagonal. A naive column magnitude reports 1.0 and
    # every length in the UI is then half of the truth.
    uniform = Geom::Transformation.scaling(2.0)
    assert_in_delta(0.5, uniform.to_a[15])
    target = make_target(:t0 => uniform)
    assert_in_delta(2.0, target.axis_len(0))
    assert_in_delta(20.0, target.length(0))
    assert_in_delta(8.0, target.length(1))
  end
end

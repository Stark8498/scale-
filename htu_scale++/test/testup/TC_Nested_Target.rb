# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — risk #1's field test, and the frame-error class D19 exists to kill.
#
# Every coordinate in this extension lives in one of four frames: DEFINITION,
# the EDIT context, WORLD, and LOGICAL PIXELS. The maths is proved in Tier 1
# against hand-computed corners. What Tier 1 cannot do is check our answer
# against SketchUp's OWN answer — and SketchUp is the authority on where a point
# in a rotated, non-uniformly scaled, three-deep instance actually lands.
#
# The fixture is deliberately hostile:
#
#     model
#      └─ outer      rotated 31° about Z, scaled 1.7 / 0.6 / 1.0
#         └─ middle  rotated 17° about X, translated
#            └─ inner  the target, itself rotated and mirrored in X
#
# A left-multiply bug, a forgotten `edit_tf`, or `instance.bounds` instead of
# `definition.bounds` all pass on a top-level axis-aligned box and all fail here.
class TC_Nested_Target < TestUp::TestCase

  ROT_Z = 31.0
  ROT_X = 17.0

  # `Solver.grip` duck-types its handle on `role`, `axes`, `anchor_def` and
  # `opposite_def` — deliberately, because the real Handle lives two layers above
  # the solver and naming it there would make the graph cyclic. So a stand-in is
  # the intended way to call it, not a shortcut.
  FakeHandle = Struct.new(:role, :axes, :anchor_def, :opposite_def)

  def setup
    @model = Sketchup.active_model
    @model.start_operation('TC_Nested_Target', true)
    build_fixture

    @session = HtuScalePlusPlus::App::Session.for(@model)
    @model.selection.clear
    @model.selection.add(@inner)
    @session.refresh_target!
    @target = @session.target
    refute_nil(@target, 'the nested instance did not resolve as a target')
  end

  def teardown
    @model.abort_operation
    HtuScalePlusPlus::Model::Applier.forget_all!
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  def build_fixture
    ents = @model.entities
    @outer = ents.add_group
    @middle = @outer.entities.add_group
    @inner = @middle.entities.add_group
    @inner.entities.add_face([0, 0, 0], [8, 0, 0], [8, 5, 0], [0, 5, 0]).pushpull(3)

    @inner.transformation =
      Geom::Transformation.rotation(ORIGIN, Z_AXIS, 44.degrees) *
      Geom::Transformation.scaling(ORIGIN, -1, 1, 1) # mirrored in X
    @middle.transformation =
      Geom::Transformation.translation(Geom::Vector3d.new(13, -4, 2)) *
      Geom::Transformation.rotation(ORIGIN, X_AXIS, ROT_X.degrees)
    @outer.transformation =
      Geom::Transformation.rotation(ORIGIN, Z_AXIS, ROT_Z.degrees) *
      Geom::Transformation.scaling(ORIGIN, 1.7, 0.6, 1.0)
  end

  # ------------------------------------------------- our frame vs SketchUp's
  # `to_world` claims to map DEFINITION coordinates all the way to world. The
  # authority on that is the vertex position SketchUp itself reports for a
  # corner of the same box. If `edit_tf` is missed or applied on the wrong side,
  # this is where it shows.
  def test_definition_corners_map_to_the_world_positions_sketchup_reports
    to_world = @target.to_world
    ours = @target.box.corners_def.map { |p| Geom::Point3d.new(*p).transform(to_world) }

    theirs = world_corners_via_sketchup(@inner)

    ours.each do |point|
      nearest = theirs.min_by { |t| t.distance(point) }
      assert_in_delta(0.0, nearest.distance(point), 1.0e-6,
                      "our world corner #{point.inspect} is not one of SketchUp's — " \
                      'a frame is being skipped or composed on the wrong side')
    end
  end

  # The drawn silhouette must sit on the object. `Projector` is what puts it
  # there, and `screen_coords` is the only witness.
  def test_projected_corners_match_screen_coords
    view = @model.active_view
    projector = HtuScalePlusPlus::Render::Projector.new(view, @target.to_world)

    @target.box.corners_def.each do |def_point|
      ours = projector.to_lp(def_point)
      next if ours.nil?

      world = Geom::Point3d.new(*def_point).transform(@target.to_world)
      theirs = HtuScalePlusPlus::Px.in_screen_point(view.screen_coords(world))
      refute_nil(theirs, 'screen_coords declined a corner the projector accepted')

      assert_in_delta(theirs[0], ours[0], 0.5, 'projected x drifted')
      assert_in_delta(theirs[1], ours[1], 0.5, 'projected y drifted')
    end
  end

  # ---------------------------------------------------- the grabbed handle
  # THE PROMISE OF ORIGIN MODE. Whichever point the solver nominates as fixed
  # must not move, in WORLD space, across the whole gesture. A left-multiply
  # applies the scale in the parent's frame instead, and the object slides.
  def test_the_fixed_point_does_not_move
    %w[handle opposite center].each do |mode|
      box = @target.box
      handle = FakeHandle.new(:corner, [0, 1, 2],
                              box.corner_def(1, 1, 1), box.corner_def(0, 0, 0))
      grip = HtuScalePlusPlus::Model::Solver.grip(handle, 'x', mode, box)
      next if grip.nil?

      fixed_world_before =
        Geom::Point3d.new(*grip[:fixed_def]).transform(@target.to_world)

      plan = HtuScalePlusPlus::Model::Solver.plan_from_lengths(
        grip, @target.box, @target.axis_lens, [17.0, nil, nil]
      )
      next if plan.nil?

      HtuScalePlusPlus::Model::Applier.begin_gesture(@target, "TC fixed #{mode}")
      HtuScalePlusPlus::Model::Applier.update_gesture(@target, plan)
      HtuScalePlusPlus::Model::Applier.end_gesture
      @session.refresh_target!
      @target = @session.target

      fixed_world_after =
        Geom::Point3d.new(*grip[:fixed_def]).transform(@target.to_world)

      assert_in_delta(0.0, fixed_world_before.distance(fixed_world_after), 1.0e-6,
                      "origin_mode #{mode}: the fixed point moved #{
                        fixed_world_before.distance(fixed_world_after)}\" in world space")
    end
  end

  # A non-uniform ancestor scale is the case where "length" is ambiguous. Ours
  # is the WORLD length, and the witness is the world distance between two
  # opposite face centres.
  def test_reported_length_is_the_world_length
    to_world = @target.to_world
    low = Geom::Point3d.new(*@target.box.face_center_def(0, 0)).transform(to_world)
    high = Geom::Point3d.new(*@target.box.face_center_def(0, 1)).transform(to_world)

    assert_in_delta(low.distance(high), @target.live_length(0), 1.0e-6,
                    'the reported X length is not the world distance across the box — ' \
                    'an ancestor scale is being dropped')
  end

  # `instance.bounds` is axis-aligned to the PARENT frame, so on this fixture it
  # over-reports badly. The grep gate in `rake verify` bans the spelling; this
  # shows the size of the mistake it is preventing, and fails if the two ever
  # agree (which would mean the fixture stopped being rotated).
  def test_the_oriented_box_is_smaller_than_the_axis_aligned_one
    aabb = @inner.bounds
    oriented = @target.box.spans_def[0] * @target.axis_len(0)

    assert(oriented < aabb.width - 1.0e-6,
           'the oriented span equals the axis-aligned one — the fixture is not ' \
           'rotated any more, so this suite has stopped testing what it claims')
  end

  private

  # SketchUp's own answer, built only from vertex positions and instance
  # transforms — no HtuScalePlusPlus code involved.
  def world_corners_via_sketchup(group)
    to_world = Geom::Transformation.new
    node = group
    chain = []
    while node.respond_to?(:transformation)
      chain.unshift(node)
      parent = node.parent
      break unless parent.is_a?(Sketchup::ComponentDefinition)

      owner = parent.instances.first
      break if owner.nil?

      node = owner
    end
    chain.each { |n| to_world *= n.transformation }

    bounds = group.definition.bounds
    (0..7).map { |i| bounds.corner(i).transform(to_world) }
  end

end

# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# An empty box from getExtents makes SketchUp compute a degenerate near/far
# plane, and the symptom is the user's model clipping the moment our tool is
# activated — reported as "this extension breaks my viewport", which is fair.
# So the contract is absolute: never empty, on any path, including the ones
# that raise.
class TcExtents < Minitest::Test
  Extents = HtuScalePlusPlus::Render::Extents
  Session = HtuScalePlusPlus::Session

  def setup
    HtuTest.reset!
    @view = FakeView.new
  end

  def build_session(min: [0, 0, 0], max: [10, 4, 2], t0: nil, select: true)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    model = Sketchup::Model.new
    model.selection = Sketchup::Selection.new(select ? [group] : [])
    session = Session.new(model)
    session.refresh_target!
    session
  end

  def test_the_box_covers_the_targets_world_corners
    session = build_session(:t0 => Geom::Transformation.translation([100, 50, 0]))
    box = Extents.for(session, @view)
    refute(box.empty?)
    assert_equal([100.0, 50.0, 0.0], box.min.to_a)
    assert_equal([110.0, 54.0, 2.0], box.max.to_a)
  end

  # A rotated instance is exactly where instance.bounds would over-report: its
  # axis-aligned box in the parent frame is bigger than the object.
  def test_a_rotated_target_gets_its_true_projected_corners
    rotation = Geom::Transformation.rotation(Geom::Point3d.new(0, 0, 0),
                                             Geom::Vector3d.new(0, 0, 1),
                                             Math::PI / 4.0)
    session = build_session(:max => [10, 10, 2], :t0 => rotation)
    box = Extents.for(session, @view)
    half = 10.0 * Math.sqrt(2.0) / 2.0
    assert_in_delta(-half, box.min.x, 1.0e-9)
    assert_in_delta(half, box.max.x, 1.0e-9)
    assert_in_delta(0.0, box.min.y, 1.0e-9)
  end

  # camera.eye is deliberately NOT included: adding it drags the near plane
  # forward onto the camera and clips the user's model, which is the opposite
  # of the problem it is usually added to solve. Our own graphics are draw2d
  # and are not depth-tested at all.
  def test_the_camera_eye_is_never_added
    session = build_session
    @view.camera.eye = Geom::Point3d.new(0, -5000, 5000)
    box = Extents.for(session, @view)
    assert_operator(box.max.z, :<, 100.0, 'the eye leaked into the extents')
    assert_operator(box.min.y, :>, -100.0)
  end

  def test_no_target_falls_back_to_the_model_bounds
    session = build_session(:select => false)
    assert_nil(session.target)
    session.model.bounds.add(Geom::Point3d.new(-20, -20, 0),
                             Geom::Point3d.new(20, 20, 10))
    box = Extents.for(session, @view)
    refute(box.empty?)
    assert_equal([-20.0, -20.0, 0.0], box.min.to_a)
  end

  def test_an_empty_model_falls_back_to_a_small_box_at_the_camera_target
    session = build_session(:select => false)
    @view.camera.target = Geom::Point3d.new(7, 8, 9)
    box = Extents.for(session, @view)
    refute(box.empty?)
    assert_equal([6.0, 7.0, 8.0], box.min.to_a)
    assert_equal([8.0, 9.0, 10.0], box.max.to_a)
  end

  def test_a_deleted_target_does_not_produce_an_empty_box
    session = build_session
    session.target.entity.deleted = true
    box = Extents.for(session, @view)
    refute(box.empty?)
  end

  def test_a_raising_session_still_yields_a_box
    broken = Object.new
    def broken.target
      raise 'session is gone'
    end
    box = Extents.for(broken, @view)
    refute(box.empty?)
  end

  def test_a_nil_view_still_yields_a_box
    session = build_session(:select => false)
    box = Extents.for(session, nil)
    refute(box.empty?)
    assert_equal([-1.0, -1.0, -1.0], box.min.to_a)
  end

  # A flat panel is a first-class target, and whether SketchUp counts a
  # zero-VOLUME box as empty is ambiguous across sources. Rather than depend on
  # the answer, the degenerate axis gets half an inch either side — invisible
  # in the frustum calculation, and it removes the question.
  def test_a_zero_thickness_target_is_padded_on_its_flat_axis_only
    session = build_session(:max => [48, 96, 0])
    box = Extents.for(session, @view)
    refute(box.empty?)
    assert_in_delta(1.0, box.max.z - box.min.z, 1.0e-9)
    assert_in_delta(48.0, box.max.x - box.min.x, 1.0e-9)
    assert_in_delta(96.0, box.max.y - box.min.y, 1.0e-9)
  end

  def test_a_solid_target_is_not_padded
    session = build_session
    box = Extents.for(session, @view)
    assert_equal([0.0, 0.0, 0.0], box.min.to_a)
    assert_equal([10.0, 4.0, 2.0], box.max.to_a)
  end
end

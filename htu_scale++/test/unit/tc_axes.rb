# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# D92. The triad exists to answer one question — which way is this object
# facing — and it has to answer it without ever leaving the object, without
# being mistaken for a dimension, and without going NaN on an axis pointing at
# the camera.
class TcAxes < Minitest::Test
  Axes = HtuScalePlusPlus::Render::Parts::Axes
  Session = HtuScalePlusPlus::Session
  Metrics = HtuScalePlusPlus::Metrics
  Palette = HtuScalePlusPlus::Palette

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new
    @view.axonometric!
  end

  def build_session(min: [0, 0, 0], max: [40, 30, 20], t0: nil)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    model = Sketchup::Model.new
    model.active_view = @view
    model.selection = Sketchup::Selection.new([group])
    session = Session.new(model)
    session.refresh_target!
    session
  end

  def build(session = build_session)
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    [Axes.build(session.target.box, projector), projector, session.target.box]
  end

  # ------------------------------------------------------------- geometry

  def test_there_are_two_halves_per_axis
    axes, = build
    assert_equal(6, axes.size, 'three full lines through the centre')
    assert_equal([0, 0, 1, 1, 2, 2], axes.map(&:first).sort)
    axes.each { |_axis, seg| assert_equal(4, seg.size) }
  end

  # All three start at the same point, or it is not a triad.
  def test_every_axis_starts_at_the_projected_box_centre
    axes, projector, box = build
    centre = projector.to_lp(box.center_a)
    axes.each do |axis, seg|
      assert_in_delta(centre[0], seg[0], 1.0e-9, "axis #{axis} x")
      assert_in_delta(centre[1], seg[1], 1.0e-9, "axis #{axis} y")
    end
  end

  # THE REASON IT ENDS WHERE IT ENDS: each half reaches one of that axis's two
  # face handles, so the axis runs between the controls that drive it. Half the
  # box in each direction — it grows and shrinks with the object rather than
  # floating at a fixed screen size.
  def test_each_axis_ends_on_both_of_its_face_handles
    axes, projector, box = build
    axes.group_by(&:first).each do |axis, halves|
      tips = halves.map { |_a, seg| [seg[2].round(6), seg[3].round(6)] }.sort
      want = [0, 1].map do |side|
        p = projector.to_lp(box.face_center_a(axis, side))
        [p[0].round(6), p[1].round(6)]
      end.sort
      assert_equal(want, tips, "axis #{axis} does not reach both face handles")
    end
  end

  # D93, AND THE POINT OF IT: the axis ends where the handle is DRAWN, not
  # where it means. On a sliver the face handles fan out to stay separable, and
  # an axis stopping at the anchor points at empty space while the handle it is
  # about sits somewhere else.
  def test_an_axis_follows_a_displaced_face_handle
    session = build_session(:max => [40, 30, 1.2])
    HtuScalePlusPlus::Settings.handle_set = 'all'
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    registry = HtuScalePlusPlus::UI2D::HitRegions.new
    handles = HtuScalePlusPlus::Render::Parts::Handles.build(session.target,
                                                            session.layout_input,
                                                            projector, registry)
    faces = handles.select { |h| h.role == :face }
    moved = faces.select { |h| h.anchor_lp != h.draw_lp }
    refute_empty(moved, 'this fixture must fan a face handle to be a real gate')

    axes = Axes.build(session.target.box, projector, handles)
    tips = axes.map { |_a, seg| [seg[2].round(6), seg[3].round(6)] }
    moved.each do |h|
      assert_includes(tips, [h.draw_lp[0].round(6), h.draw_lp[1].round(6)],
                      "axis #{h.id} stopped at the anchor")
    end
  end

  # ...and with no handles to follow it falls back to the true face centres,
  # rather than losing the triad on a handle set that has no face handles.
  def test_with_no_face_handles_the_axes_fall_back_to_the_face_centres
    _axes, projector, box = build
    bare = Axes.build(box, projector, [])
    assert_equal(6, bare.size)
    tips = bare.map { |_a, seg| [seg[2].round(6), seg[3].round(6)] }.sort
    want = [0, 1, 2].flat_map do |axis|
      [0, 1].map do |side|
        p = projector.to_lp(box.face_center_a(axis, side))
        [p[0].round(6), p[1].round(6)]
      end
    end.sort
    assert_equal(want, tips)
  end

  # With nothing displaced the tips ARE the face centres, so the triad is
  # exactly half the box in every direction and cannot poke out of it.
  def test_the_triad_never_reaches_further_than_the_box
    axes, projector, box = build
    corners = projector.corners_lp(box)
    xs = corners.map(&:first)
    ys = corners.map(&:last)
    axes.each do |axis, seg|
      assert_operator(seg[2], :>=, xs.min - 1.0e-6, "axis #{axis} leaves the box")
      assert_operator(seg[2], :<=, xs.max + 1.0e-6, "axis #{axis} leaves the box")
      assert_operator(seg[3], :>=, ys.min - 1.0e-6, "axis #{axis} leaves the box")
      assert_operator(seg[3], :<=, ys.max + 1.0e-6, "axis #{axis} leaves the box")
    end
  end

  # An axis pointing straight at the camera projects to a dot, and a dot of
  # colour at the centre of the triad reads as dirt on the screen, not as an
  # axis. The other two must survive it.
  def test_an_axis_seen_end_on_is_dropped_and_the_others_are_not
    # The default projection drops Z entirely: the Z axis has no image.
    @view = FakeView.new
    session = build_session
    axes, = build(session)
    assert_equal([0, 0, 1, 1], axes.map(&:first).sort, 'the collapsed axis is still drawn')
  end

  def test_an_unprojectable_centre_yields_nothing
    @view.projection = ->(_point) { nil }
    axes, = build
    assert_empty(axes)
  end

  def test_an_unprojectable_tip_drops_only_its_own_axis
    session = build_session
    box = session.target.box
    tip = box.face_center_a(0, 1)
    @view.projection = lambda do |point|
      next nil if (point[0] - tip[0]).abs < 1.0e-6 && (point[1] - tip[1]).abs < 1.0e-6

      Geom::Point3d.new(800.0 + (point[0] * 10.0) - (point[2] * 5.0),
                        450.0 - (point[1] * 10.0) - (point[2] * 8.0), 0)
    end
    axes, = build(session)
    assert_equal([0, 1, 1, 2, 2], axes.map(&:first).sort,
                 'only the half whose tip failed may be missing')
  end

  # ---------------------------------------------------------------- paint

  def test_each_axis_is_one_call_in_its_own_colour
    axes, = build
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    assert(Axes.paint(canvas, axes))
    assert_equal(3, @view.draws.size, 'six segments, three colours, three calls')
    assert_equal([GL_LINES], @view.draws.map(&:mode).uniq)
    assert_equal([4], @view.draws.map { |c| c.points.size }.uniq,
                 'both halves of an axis must share one call')
    drawn = @view.draws.map { |c| [c.color.red, c.color.green, c.color.blue] }
    expected = axes.map(&:first).uniq.map do |axis|
      c = Palette.axis(axis)
      [c.red, c.green, c.blue]
    end
    assert_equal(expected, drawn)
    assert_equal(3, drawn.uniq.size, 'a triad in one colour says nothing about which axis')
  end

  # It sits INSIDE the object, under the labels and the handles. Drawn solid at
  # a dimension's weight it would compete with the lines that carry the
  # measurement — which is the whole reason it is faint, thin and dashed.
  def test_the_triad_is_quieter_than_a_dimension_line
    axes, = build
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Axes.paint(canvas, axes)
    @view.draws.each do |call|
      assert_equal(Metrics::AXIS_LINE_W, call.width)
      assert_equal('-', call.stipple, 'a solid triad reads as geometry')
      assert_operator(call.color.alpha, :<, Palette::ALPHA[:dim_inactive],
                      'the triad is as loud as the dimensions it sits under')
    end
    assert_operator(Metrics::AXIS_LINE_W, :<, Metrics::DIM_LINE_W)
  end

  def test_painting_nothing_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    refute(Axes.paint(canvas, []))
    refute(Axes.paint(canvas, nil))
    assert_empty(@view.draws)
  end

  def test_every_painted_coordinate_is_finite
    axes, = build(build_session(:max => [0.01, 96, 48]))
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Axes.paint(canvas, axes)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  # A rotated group is the case the triad exists FOR: the dimension colours
  # still name an axis, but a colour is not a direction.
  def test_a_rotated_target_gets_a_rotated_triad
    t = Geom::Transformation.rotation(Geom::Point3d.new(0, 0, 0),
                                      Geom::Vector3d.new(0, 0, 1), 35.0 * Math::PI / 180.0)
    straight, = build(build_session)
    rotated, = build(build_session(:t0 => t))
    assert_equal(6, rotated.size)
    directions = lambda do |axes|
      axes.map { |_a, s| Math.atan2(s[3] - s[1], s[2] - s[0]).round(4) }
    end
    refute_equal(directions.call(straight), directions.call(rotated),
                 'the triad ignored the group transform')
  end
end

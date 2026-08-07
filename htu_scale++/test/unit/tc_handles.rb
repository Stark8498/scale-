# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Feature #6, and specifically the two things that make it more than "draw a
# dot at each corner": the NaN it must not produce, and the overlap it must
# actually remove (risk #5).
class TcHandles < Minitest::Test
  Handles = HtuScalePlusPlus::Render::Parts::Handles
  Layout = HtuScalePlusPlus::Render::Layout
  Session = HtuScalePlusPlus::Session
  Metrics = HtuScalePlusPlus::Metrics
  HitRegions = HtuScalePlusPlus::UI2D::HitRegions

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new
  end

  # ------------------------------------------------------------- fixtures

  def build_session(min: [0, 0, 0], max: [10, 4, 2], t0: nil)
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

  def build(session, registry = HitRegions.new)
    input = session.layout_input
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    Handles.build(session.target, input, projector, registry, centroid)
  end

  # ------------------------------------------------------------ enumeration

  def test_the_handle_set_decides_how_many
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    assert_equal(8, build(session).size)
    HtuScalePlusPlus::Settings.handle_set = 'faces'
    assert_equal(6, build(session).size)
    HtuScalePlusPlus::Settings.handle_set = 'corners_faces'
    assert_equal(14, build(session).size)
    HtuScalePlusPlus::Settings.handle_set = 'all'
    assert_equal(26, build(session).size)
  end

  # 'faces' is what SketchUp's own Scale tool leaves when no_scale_mask is 120,
  # and the point of offering it is that a face handle drives ONE axis. A set
  # that quietly included a corner would scale three (D74).
  def test_the_faces_set_is_the_six_single_axis_handles
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'faces'
    items = build(session)
    assert_equal([:face], items.map(&:role).uniq)
    assert_equal(6, items.map(&:id).uniq.size)
    items.each { |h| assert_equal(1, Array(h.axes).size, "#{h.id} drives more than one axis") }
  end

  def test_an_unknown_handle_set_falls_back_rather_than_showing_nothing
    box = build_session.target.box
    assert_equal(14, Handles.enumerate(box, 'nonsense').size)
  end

  # The enumeration is shared with Solver.grip through the Handle struct. Two
  # orderings would mean a handle that grabs the opposite corner of the one
  # under the cursor.
  def test_every_index_is_used_exactly_once
    box = build_session.target.box
    indices = Handles.enumerate(box, 'all').map { |d| d[:index] }
    assert_equal((0..25).to_a, indices.sort)
    assert_equal(26, indices.uniq.size)
  end

  def test_corner_indices_follow_the_oriented_box_bit_order
    box = build_session(:max => [10, 4, 2]).target.box
    corner = Handles.enumerate(box, 'all').find { |d| d[:index] == 5 } # ix=1, iy=0, iz=1
    assert_equal(box.corner_a(1, 0, 1), corner[:anchor_def])
  end

  def test_a_face_handle_drives_one_axis_and_an_edge_handle_two
    box = build_session.target.box
    defs = Handles.enumerate(box, 'all')
    assert_equal([1], defs.find { |d| d[:index] == 10 }[:axes], 'face on axis 1')
    # Index 14 is the edge running along axis 0, so it drives axes 1 and 2.
    assert_equal([1, 2], defs.find { |d| d[:index] == 14 }[:axes])
  end

  # The fixed point for 'opposite' is a REFLECTION through the centre, which is
  # what makes it correct for face and edge handles too, where "the opposite
  # corner" is not defined.
  def test_every_handle_has_an_opposite_reflected_through_the_centre
    box = build_session.target.box
    centre = box.center_a
    Handles.enumerate(box, 'all').each do |d|
      3.times do |i|
        assert_in_delta(centre[i] * 2.0, d[:anchor_def][i] + d[:opposite_def][i],
                        1.0e-9, "index #{d[:index]} axis #{i}")
      end
    end
  end

  # ------------------------------------------------------------- placement

  def test_a_handle_is_displaced_a_fixed_number_of_pixels_from_its_anchor
    session = build_session
    build(session).each do |h|
      distance = Math.sqrt(((h.draw_lp[0] - h.anchor_lp[0])**2) +
                           ((h.draw_lp[1] - h.anchor_lp[1])**2))
      # Relaxation can push a handle further, never nearer than the offset
      # minus one relaxation step.
      assert_operator(distance, :>, 1.0, "handle #{h.id} did not move")
    end
  end

  def test_the_displacement_is_radially_outward
    session = build_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    build(session).each do |h|
      anchor_r = Math.sqrt(((h.anchor_lp[0] - centroid[0])**2) +
                           ((h.anchor_lp[1] - centroid[1])**2))
      draw_r = Math.sqrt(((h.draw_lp[0] - centroid[0])**2) +
                         ((h.draw_lp[1] - centroid[1])**2))
      assert_operator(draw_r, :>, anchor_r, "handle #{h.id} moved inward")
    end
  end

  # Zoom independence is the whole point: the same pixel offset at every scale
  # is what keeps a 0.01" panel's handles separable.
  def test_the_offset_does_not_change_with_zoom
    close = displacement_of(build_session(:max => [10, 4, 2]))
    far = displacement_of(build_session(:max => [1000, 400, 200]))
    assert_in_delta(close, far, 0.5)
  end

  def displacement_of(session)
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    h = build(session).first
    Math.sqrt(((h.draw_lp[0] - h.anchor_lp[0])**2) + ((h.draw_lp[1] - h.anchor_lp[1])**2))
  end

  # RISK #5. A handle projecting ONTO the centroid has no radial direction;
  # normalising a zero vector yields NaN, and one NaN reaching draw2d raises
  # every frame and trips the breaker that draws EVERYTHING.
  def test_a_handle_on_the_centroid_produces_no_nan
    session = build_session
    @view.projection = ->(_point) { Geom::Point3d.new(800.0, 450.0, 0) }
    items = build(session)
    refute_empty(items)
    items.each do |h|
      assert(h.draw_lp.all? { |v| v.finite? }, "handle #{h.id} is #{h.draw_lp.inspect}")
    end
  end

  # RISK #5, the other half: radial displacement alone does NOT separate
  # handles that project to nearly the same point, because they share a radial
  # direction and move together. That is Top/Front/Side view.
  def test_coincident_handles_end_up_separable
    session = build_session
    @view.projection = ->(_point) { Geom::Point3d.new(800.0, 450.0, 0) }
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    items = build(session)
    pairs = items.combination(2).map do |a, b|
      Math.sqrt(((a.draw_lp[0] - b.draw_lp[0])**2) + ((a.draw_lp[1] - b.draw_lp[1])**2))
    end
    assert_operator(pairs.min, :>, 1.0, 'every pair must be distinguishable')
  end

  def test_an_edge_on_view_still_separates
    session = build_session
    # Collapse Y: every corner lands on one horizontal line.
    @view.projection = lambda do |point|
      Geom::Point3d.new((point[0] * 10.0) + 800.0, 450.0, 0)
    end
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    items = build(session)
    items.combination(2).each do |a, b|
      d = Math.sqrt(((a.draw_lp[0] - b.draw_lp[0])**2) + ((a.draw_lp[1] - b.draw_lp[1])**2))
      assert_operator(d, :>, 1.0)
    end
  end

  def test_separate_leaves_already_distant_handles_alone
    items = [handle(:a, [0.0, 0.0]), handle(:b, [500.0, 0.0])]
    Handles.separate!(items, 11.0)
    assert_equal([0.0, 0.0], items.first.draw_lp)
    assert_equal([500.0, 0.0], items.last.draw_lp)
  end

  def test_separate_is_deterministic_for_exactly_coincident_points
    a = [handle(:a, [10.0, 10.0]), handle(:b, [10.0, 10.0])]
    b = [handle(:a, [10.0, 10.0]), handle(:b, [10.0, 10.0])]
    Handles.separate!(a, 11.0)
    Handles.separate!(b, 11.0)
    assert_equal(a.map(&:draw_lp), b.map(&:draw_lp), 'a vibrating pair is worse than an overlap')
  end

  def handle(id, draw_lp)
    Layout::Handle.new(:id => id, :role => :corner, :index => 0, :axes => [0, 1, 2],
                       :uniform => true, :anchor_def => [0, 0, 0], :opposite_def => [0, 0, 0],
                       :anchor_lp => draw_lp.dup, :draw_lp => draw_lp.dup,
                       :radius_lp => 7.5, :state => :idle)
  end

  # An unprojectable handle must be OMITTED, not placed at zero: a clickable
  # target in the top-left corner of the viewport is worse than a missing one.
  def test_an_unprojectable_handle_registers_no_hit_region
    session = build_session
    @view.projection = lambda do |point|
      next nil if point[0] > 5.0

      Geom::Point3d.new((point[0] * 10.0) + 800.0, (point[1] * -10.0) + 450.0, 0)
    end
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    registry = HitRegions.new
    items = build(session, registry)
    assert_equal(4, items.size)
    assert_equal(4, registry.size)
  end

  # ------------------------------------------------------- clearance (D76)

  # A handle is at z 60 and a dimension label at z 50, so a handle correctly
  # wins an overlap. Which means the shaft — and the label ten pixels past it —
  # must be placed OUTSIDE everything a handle occupies, or feature #5 is
  # unreachable: clicking the number to type into it grabs a handle and resizes
  # the object. DIM_OFFSET was 26 while the handles reach 41.5.
  def test_the_dimension_shaft_clears_the_handle_ring
    assert_operator(Metrics::DIM_OFFSET, :>, Metrics::HANDLE_REACH,
                    'the dimension shaft is inside the handles; its label is unclickable')
    assert_operator(Metrics::HANDLE_REACH, :>=,
                    Metrics::HANDLE_OFFSET + (Metrics::HANDLE_SIZE * 0.5) +
                    Metrics::HANDLE_HIT_SLOP,
                    'HANDLE_REACH no longer covers the whole handle')
  end

  # One relaxation pass left eight of twenty-six handles whose own centre hits a
  # DIFFERENT handle — on a plain box, not a contrived one. Pushing A off B
  # moves A into C, and a single sweep never revisits A.
  def test_every_handle_in_the_full_set_ends_up_separated
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    assert_equal(26, items.size)
    # The relaxation target is HANDLE_SIZE + 2; it converges TO it, so compare
    # with a float epsilon rather than demanding it overshoot.
    floor = Metrics::HANDLE_SIZE + 2.0 - 1.0e-3
    items.combination(2).each do |a, b|
      d = Math.sqrt(((a.draw_lp[0] - b.draw_lp[0])**2) + ((a.draw_lp[1] - b.draw_lp[1])**2))
      assert_operator(d, :>=, floor, "#{a.id} and #{b.id} are #{d.round(2)} LP apart")
    end
  end

  # -------------------------------------------------------------- hit test

  def test_what_is_drawn_is_what_is_clickable
    session = build_session
    registry = HitRegions.new
    items = build(session, registry)
    items.each do |h|
      entry = registry.hit(h.draw_lp[0], h.draw_lp[1])
      refute_nil(entry, "nothing at #{h.id}'s drawn position")
      assert_equal(:handle, entry.kind)
      assert_equal(h.id, entry.id)
    end
  end

  def test_the_hit_radius_is_larger_than_the_drawn_glyph
    session = build_session
    h = build(session).first
    assert_in_delta((Metrics::HANDLE_SIZE * 0.5) + Metrics::HANDLE_HIT_SLOP, h.radius_lp)
    assert_operator(h.radius_lp, :>, Metrics::HANDLE_SIZE * 0.5)
  end

  def test_hover_and_drag_state_come_from_the_input
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    first = build(session).first
    session.hover_id = first.id
    assert_equal(:hover, build(session).find { |h| h.id == first.id }.state)
    session.hover_id = nil
    session.dragging_handle_id = first.id
    assert_equal(:active, build(session).find { |h| h.id == first.id }.state)
  end

  # ----------------------------------------------------------------- paint

  def test_the_whole_handle_set_costs_a_fixed_number_of_calls
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint(canvas, items)
    # 1 fill + 1 halo + (cross + ring) for the one state present. The disc glyph
    # took this from 6 to 4: a cube needed three fills for its three shades (D76).
    assert_equal(4, @view.draws.size, "26 handles in 4 calls, got #{@view.draws.size}")
    assert(@view.draws.none? { |c| c.mode == GL_TRIANGLE_FAN }, 'the batching law')
  end

  def test_leaders_and_dots_are_two_calls_for_the_whole_set
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, items)
    assert_equal(2, @view.draws.size, 'one GL_LINES, one GL_TRIANGLES')
    assert_equal(GL_LINES, @view.draws.first.mode)
    assert_equal(GL_TRIANGLES, @view.draws.last.mode)
  end

  def test_the_leader_is_dotted
    session = build_session
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, build(session))
    assert_equal('.', @view.draws.first.stipple)
  end

  def test_painting_nothing_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    refute(Handles.paint(canvas, []))
    refute(Handles.paint_leaders(canvas, nil))
    assert_empty(@view.draws)
  end

  def test_every_painted_coordinate_is_finite
    session = build_session(:max => [0.01, 96, 48])
    HtuScalePlusPlus::Settings.handle_set = 'all'
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    items = build(session)
    Handles.paint_leaders(canvas, items)
    Handles.paint(canvas, items)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end
end

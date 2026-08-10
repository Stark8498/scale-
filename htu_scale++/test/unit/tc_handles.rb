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
    # AXONOMETRIC BY DEFAULT since D100. The plain FakeView projection drops Z
    # entirely, which is a legitimate camera — and one where the tool now
    # correctly draws nine handles rather than twenty-six. A test that means
    # "an ordinary 3D view" has to ask for one.
    @view = FakeView.new.axonometric!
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
    Handles.build(session.target, input, projector, registry)
  end

  # Everything projecting to one point. Since D100 this is a fully COLLAPSED
  # object, not a fanned one: an object occupying a single pixel has one place
  # for a handle, and it gets one.
  def crowd!
    @view.projection = ->(_point) { Geom::Point3d.new(800.0, 450.0, 0) }
  end

  # THE BAND, and the reason `separate!` is still alive after D100. A 1.2"
  # slab projects its Z axis to 11.3 LP — just wide enough that the collapse
  # leaves all twenty-six handles, and not wide enough that a face centre
  # clears the corner beside it. This is the fixture for everything about
  # fanning and leaders.
  def band_session
    build_session(:max => [40, 30, 1.2])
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

  # -------------------------------------------------- flat axes (D100)

  # THE REPORTED DEFECT, as a number. A 848 x 1074 x 17 mm slab projects its Z
  # axis to about 6 LP, and two handles need 11 to read as two. Twenty-six
  # handles were drawn into nine places and the relaxation shoved them apart:
  # stacks of squares, each with a dotted leader, none of them where it meant.
  MM = 1 / 25.4

  def slab_session(thickness_mm)
    build_session(:max => [848 * MM, 1074 * MM, thickness_mm * MM])
  end

  def test_a_slab_too_thin_to_separate_its_handles_shows_one_per_place
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(slab_session(17))
    assert_equal(9, items.size, 'the flat face has nine places, not twenty-six')
    assert_equal(0, items.count { |h| h.anchor_lp != h.draw_lp },
                 'nothing should need to fan once nothing overlaps')
  end

  # ...and the moment the axis IS wide enough, every handle comes back. The
  # rule is the width of a handle, not a shape the code recognises.
  def test_the_same_slab_thick_enough_keeps_the_whole_set
    HtuScalePlusPlus::Settings.handle_set = 'all'
    assert_equal(26, build(slab_session(100)).size)
  end

  def test_the_threshold_is_the_gap_two_handles_need
    HtuScalePlusPlus::Settings.handle_set = 'all'
    thin = build(slab_session(17))
    thick = build(slab_session(100))
    session = slab_session(17)
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    flat = Handles.flat_axes(session.target.box, projector)
    assert_equal([2], flat, 'only the thin axis is flat')
    assert_operator(thin.size, :<, thick.size)
  end

  # WHAT SURVIVES MATTERS. The centre of a flat slab holds both Z face handles
  # and nothing else, so the survivor there is the only control that can change
  # the thickness. Losing it would make a thin object permanently thin.
  def test_the_flattened_axis_can_still_be_dragged
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(slab_session(17))
    drivers = items.select { |h| Array(h.axes).include?(2) }
    refute_empty(drivers, 'nothing left on screen can change the thickness')
  end

  # A corner drives three axes, an edge two, a face one. When several land on
  # one place the most capable one is the one worth keeping.
  def test_the_survivor_of_a_place_is_the_most_capable_handle
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(slab_session(17))
    assert_equal(4, items.count { |h| h.role == :corner }, 'the four corners survive')
    assert_equal(4, items.count { |h| h.role == :edge })
    assert_equal(1, items.count { |h| h.role == :face }, 'only the centre is a face')
  end

  # Every id still resolves to the same geometry it always did — the collapse
  # DROPS handles, it never renames or moves one.
  def test_a_surviving_handle_is_unchanged_by_the_collapse
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session = slab_session(17)
    kept = build(session).find { |h| h.id == :c0 }
    refute_nil(kept)
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    assert_equal(projector.to_lp(session.target.box.corner_a(0, 0, 0)), kept.anchor_lp)
  end

  # An object the size of one pixel has one place. It keeps a CORNER, which
  # drives all three axes, so it can still be scaled — it just cannot be
  # scaled from six different anchors it has no room to show.
  def test_an_object_the_size_of_a_pixel_keeps_one_handle_that_still_works
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session = build_session
    crowd!
    items = build(session)
    assert_equal(1, items.size)
    assert_equal(:corner, items.first.role)
    assert_equal([0, 1, 2], Array(items.first.axes))
  end

  def test_an_unprojectable_axis_is_not_treated_as_flat
    session = build_session
    @view.projection = ->(_point) { nil }
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    assert_empty(Handles.flat_axes(session.target.box, projector),
                 'a measurement we could not take is not a measurement of zero')
  end

  # ------------------------------------------------------ axis lock (D94)

  # Under 'x' every handle scales X about the same fixed point, so twenty-six
  # of them offer one behaviour twenty-six times. Two is the whole set.
  def test_an_axis_lock_collapses_the_set_to_that_axis_two_face_handles
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    { 'x' => 0, 'y' => 1, 'z' => 2 }.each do |token, axis|
      HtuScalePlusPlus::Settings.axis_lock = token
      items = build(session)
      assert_equal(2, items.size, "lock #{token} left #{items.size} handles")
      assert_equal([:face], items.map(&:role).uniq)
      assert_equal([[axis]], items.map { |h| Array(h.axes) }.uniq,
                  "lock #{token} kept a handle that does not drive #{token}")
      assert_equal([:"f#{axis}0", :"f#{axis}1"], items.map(&:id).sort)
    end
  end

  # An OVERRIDE, not an intersection: 'corners' contains no face handle, and an
  # intersection would leave an object with a lock and no way to drag it.
  def test_a_lock_overrides_a_handle_set_that_has_no_face_handles
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    HtuScalePlusPlus::Settings.axis_lock = 'y'
    items = build(session)
    assert_equal(2, items.size, 'the lock and the set intersected to nothing')
    assert_equal(%i[f10 f11], items.map(&:id).sort)
  end

  # 'xyz' is uniform scaling, where the fixed point differs in all three
  # coordinates — all twenty-six really are twenty-six distinct results. The
  # rule is "show a handle when it does something no other handle does".
  def test_free_and_uniform_keep_the_whole_set
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    %w[free xyz].each do |token|
      HtuScalePlusPlus::Settings.axis_lock = token
      assert_equal(26, build(session).size, "lock #{token} collapsed the set")
    end
  end

  def test_only_the_surviving_handles_are_clickable_under_a_lock
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    HtuScalePlusPlus::Settings.axis_lock = 'z'
    registry = HitRegions.new
    items = build(session, registry)
    assert_equal(2, items.size)
    assert_equal(2, registry.size, 'a hidden handle is still grabbing clicks')
  end

  # ------------------------------------------------------------- placement

  # D90, AND THE POINT OF IT: a handle that has room is drawn ON the corner,
  # edge midpoint or face centre it means. It used to be displaced 34 LP
  # radially, always, which turned an ordinary box into a rosette of dots.
  def test_a_handle_with_room_sits_exactly_on_its_anchor
    @view.axonometric!
    session = build_session(:max => [40, 30, 20])
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    assert_equal(26, items.size)
    items.each do |h|
      assert_equal(h.anchor_lp, h.draw_lp, "handle #{h.id} left its anchor")
    end
  end

  # ...and mutating the drawn position must not drag the anchor with it. They
  # start out equal, and `separate!` writes into draw_lp in place.
  def test_the_drawn_position_is_not_the_same_array_as_the_anchor
    @view.axonometric!
    session = build_session(:max => [40, 30, 20])
    h = build(session).first
    before = h.anchor_lp.dup
    h.draw_lp[0] += 100.0
    assert_equal(before, h.anchor_lp)
  end

  # The cure for thin objects is still there, applied where it is needed. A
  # 0.01" panel projects its handles into a cluster a few pixels across, and
  # eight overlapping grab targets are one grab target.
  def test_a_crowded_handle_still_moves_off_its_anchor
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(band_session)
    assert_equal(26, items.size, 'the band must keep the whole set to be a real gate')
    moved = items.count { |h| h.anchor_lp != h.draw_lp }
    assert_operator(moved, :>, 20, 'the crowd has to fan out')
  end

  # HANDLE_REACH is what DIM_OFFSET is derived from, so a handle that escapes it
  # walks into the dimension labels and makes feature #5 unclickable. Before D90
  # nothing bounded the relaxation at all.
  def test_no_handle_escapes_the_fan_limit
    HtuScalePlusPlus::Settings.handle_set = 'all'
    build(band_session).each do |h|
      d = Math.sqrt(((h.draw_lp[0] - h.anchor_lp[0])**2) +
                    ((h.draw_lp[1] - h.anchor_lp[1])**2))
      assert_operator(d, :<=, Metrics::HANDLE_FAN_MAX + 1.0e-6,
                      "handle #{h.id} is #{d.round(2)} LP from what it means")
    end
  end

  # RISK #5. Every handle projecting onto ONE point used to leave the radial
  # vector at zero length; normalising it yields NaN, and one NaN reaching
  # draw2d raises every frame and trips the breaker that draws EVERYTHING.
  # There is no radial vector any more — this holds the line anyway.
  def test_a_handle_on_the_centroid_produces_no_nan
    session = build_session
    crowd!
    items = build(session)
    refute_empty(items)
    items.each do |h|
      assert(h.draw_lp.all? { |v| v.finite? }, "handle #{h.id} is #{h.draw_lp.inspect}")
    end
  end

  # RISK #5, the other half: handles that project to nearly the same point have
  # to end up separable. That is Top/Front/Side view, which is where users live.
  def test_coincident_handles_end_up_separable
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(band_session)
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
    # Z is kept in the projection on purpose: without it the box is flat on
    # screen and D100 collapses the corners before this test can drop them.
    @view.projection = lambda do |point|
      next nil if point[0] > 5.0

      Geom::Point3d.new((point[0] * 10.0) + 800.0,
                        (point[1] * -10.0) - (point[2] * 8.0) + 450.0, 0)
    end
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    registry = HitRegions.new
    items = build(session, registry)
    assert_equal(4, items.size)
    assert_equal(4, registry.size)
  end

  # ------------------------------------------------------- clearance (D76)

  # A handle is at z 60 and a dimension label at z 50, so a handle correctly
  # wins an overlap. Which means the label — the thing the user clicks to type
  # into — must be placed OUTSIDE everything a handle occupies, or feature #5 is
  # unreachable: clicking the number grabs a handle and resizes the object.
  #
  # The offset became a FUNCTION at D91, so the guarantee is now swept across
  # every text size and every fan the relaxation can produce, rather than
  # asserted once against a worst case that was true by construction.
  def test_the_label_clears_the_handles_at_every_size_and_every_fan
    ink = HtuScalePlusPlus::Metrics::TEXT_SIZE.values.map do |size|
      m = HtuScalePlusPlus::Render::Text::Renderer.measure('1365', size)
      m[:asc] + m[:desc]
    end
    [0.0, 5.0, 17.0, Metrics::HANDLE_FAN_MAX].each do |fan|
      ink.each do |h|
        offset = Metrics.dim_offset(h, fan)
        # The plate hangs inside the shaft: its inner edge is the closest the
        # label ever gets to a handle.
        inner = offset - Metrics::DIM_LABEL_CLEAR - h - (2.0 * Metrics::LABEL_PLATE_PAD)
        assert_operator(inner, :>, fan + Metrics::HANDLE_FOOTPRINT,
                        "ink #{h.round(2)}, fan #{fan}: the label is inside the handles")
      end
    end
  end

  # And the worst case is still bounded, so nothing that reasons about handles
  # without knowing the frame can be caught out.
  def test_handle_reach_covers_a_fully_fanned_handle
    assert_operator(Metrics::HANDLE_REACH, :>=,
                    Metrics::HANDLE_FAN_MAX + Metrics::HANDLE_FOOTPRINT,
                    'HANDLE_REACH no longer covers the whole handle')
    assert_operator(Metrics.dim_offset(0.0, Metrics::HANDLE_FAN_MAX), :>,
                    Metrics::HANDLE_REACH,
                    'even an empty label sits inside the handles at full fan')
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

  # D105. The pointer is on a dimension NUMBER, which means it is on none of
  # these — so the whole set steps back and lets the number be the thing being
  # pointed at. This is the half of the hover that cannot be seen from
  # Dimensions' own tests, and it is read off the registry id rather than a flag
  # threaded down from Layout.
  def test_pointing_at_a_number_mutes_every_handle
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session.hover_id = :dim1
    states = build(session).map(&:state)
    assert_equal([:muted], states.uniq)
  end

  # MUTED IS EMPHASIS, NOT A MODE. Every handle keeps its hit region, so the
  # user can go straight from reading a number to grabbing a corner without an
  # intermediate frame where nothing responds.
  def test_a_muted_handle_is_still_clickable
    session = build_session
    session.hover_id = :dim0
    registry = HitRegions.new
    items = build(session, registry)
    assert_equal(items.size, registry.size)
    hit = registry.hit(items.first.draw_lp[0], items.first.draw_lp[1])
    refute_nil(hit)
    assert_equal(:handle, hit.kind)
  end

  def test_a_dragged_handle_does_not_go_grey_because_the_pointer_wandered
    session = build_session
    first = build(session).first
    session.dragging_handle_id = first.id
    session.hover_id = :dim2
    states = build(session).group_by(&:state)
    assert_equal([first.id], states[:active].map(&:id))
    assert_equal([:muted], (states.keys - [:active]).uniq)
  end

  # ----------------------------------------------------------------- paint

  def test_the_whole_handle_set_costs_a_fixed_number_of_calls
    session = build_session
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint(canvas, items)
    # 1 fill + 1 halo + 1 outline for the one state present. Six with the cube
    # glyph (three fills for three shades, D76), four with the disc and its
    # crosshair, three since the crosshair went (D86). The square of D90 is
    # cheaper per handle but not in calls — that is what batching is for.
    assert_equal(3, @view.draws.size, "26 handles in 3 calls, got #{@view.draws.size}")
    assert(@view.draws.none? { |c| c.mode == GL_TRIANGLE_FAN }, 'the batching law')
  end

  def test_leaders_and_dots_are_two_calls_for_the_whole_set
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(band_session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, items)
    assert_equal(2, @view.draws.size, 'one GL_LINES, one GL_TRIANGLES')
    assert_equal(GL_LINES, @view.draws.first.mode)
    assert_equal(GL_TRIANGLES, @view.draws.last.mode)
  end

  # D92. On a sliver a dozen leaders converge into a star that was the loudest
  # thing on screen while saying the least. THE VISUAL HIERARCHY, asserted as an
  # ordering rather than as three magic numbers: a leader explains a handle, the
  # triad hints at orientation, a dimension carries the measurement.
  def test_a_leader_is_fainter_than_the_triad_and_the_dimensions
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, build(band_session))
    refute_empty(@view.draws, 'no leader was drawn, so this gate saw nothing')
    alpha = HtuScalePlusPlus::Palette::ALPHA
    @view.draws.each do |call|
      assert_operator(call.color.alpha, :<, alpha[:axis_hint],
                      'the leader is louder than the orientation triad')
    end
    assert_operator(alpha[:axis_hint], :<, alpha[:dim_inactive],
                    'the triad is louder than the dimensions it sits under')
  end

  def test_the_leader_is_dotted
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, build(band_session))
    assert_equal('.', @view.draws.first.stipple)
  end

  # THE VISIBLE HALF OF D90. A leader and its anchor dot exist to say "this
  # handle is not where it means"; on a box whose handles have room that is a
  # lie, and twenty-six of them drawn from a common centre was the dotted star
  # the user photographed. Nothing moved, so nothing is drawn.
  def test_a_box_with_room_draws_no_leaders_at_all
    @view.axonometric!
    session = build_session(:max => [40, 30, 20])
    HtuScalePlusPlus::Settings.handle_set = 'all'
    items = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Handles.paint_leaders(canvas, items)
    assert_empty(@view.draws, 'a leader to nowhere')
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

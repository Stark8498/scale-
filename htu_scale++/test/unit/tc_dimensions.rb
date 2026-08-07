# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# A REAL perspective camera, and the inverse that puts a screen point back onto
# a horizontal world plane.
#
# Every other fixture in this file is affine, and under an affine projection the
# average of two projected points IS the projection of their average. D81 relied
# on that identity without knowing it. No affine fixture can see the difference,
# so no affine fixture could ever have caught it — which is why this class had to
# exist before D83 could be trusted (D83).
class Pinhole
  def self.v(a, b)
    [a[0] - b[0], a[1] - b[1], a[2] - b[2]]
  end

  def self.cross(a, b)
    [(a[1] * b[2]) - (a[2] * b[1]), (a[2] * b[0]) - (a[0] * b[2]),
     (a[0] * b[1]) - (a[1] * b[0])]
  end

  def self.dot(a, b)
    (a[0] * b[0]) + (a[1] * b[1]) + (a[2] * b[2])
  end

  def self.unit(a)
    n = Math.sqrt(dot(a, a))
    a.map { |c| c / n }
  end

  attr_reader :eye

  def initialize(eye, target, fov_deg, vpw, vph)
    @eye = eye
    @cx = vpw * 0.5
    @cy = vph * 0.5
    @f = Pinhole.unit(Pinhole.v(target, eye))
    @r = Pinhole.unit(Pinhole.cross(@f, [0.0, 0.0, 1.0]))
    @u = Pinhole.cross(@r, @f)
    @focal = @cy / Math.tan(fov_deg * Math::PI / 360.0)
  end

  def project(point)
    d = Pinhole.v(point, @eye)
    z = Pinhole.dot(d, @f)
    return nil if z <= 1.0e-6

    [@cx + (@focal * Pinhole.dot(d, @r) / z), @cy - (@focal * Pinhole.dot(d, @u) / z)]
  end

  # Where the ray through a screen point pierces the horizontal plane z = plane.
  def on_plane(lp, plane)
    s = (lp[0] - @cx) / @focal
    t = -(lp[1] - @cy) / @focal
    dir = [@f[0] + (s * @r[0]) + (t * @u[0]),
           @f[1] + (s * @r[1]) + (t * @u[1]),
           @f[2] + (s * @r[2]) + (t * @u[2])]
    k = (plane - @eye[2]) / dir[2]
    [@eye[0] + (k * dir[0]), @eye[1] + (k * dir[1]), plane]
  end
end

# Feature #3 (three axis dimensions) and #11 (text size), plus the flip
# hysteresis that stops a near-vertical label strobing.
class TcDimensions < Minitest::Test
  Dimensions = HtuScalePlusPlus::Render::Parts::Dimensions
  Session = HtuScalePlusPlus::Session
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    HtuScalePlusPlus::Render::Text::LengthFormat.forget!
    @view = FakeView.new.axonometric!
    @flip = {}
  end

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

  def build(session, flip = @flip)
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    Dimensions.build(session.target, session.layout_input, projector, flip, centroid)
  end

  # ------------------------------------------------------------------ shape

  def test_there_is_one_dimension_per_axis
    dims = build(build_session)
    assert_equal(3, dims.size)
    assert_equal([0, 1, 2], dims.map(&:axis))
  end

  def test_each_label_carries_the_live_world_length
    session = build_session(:max => [10, 4, 2])
    dims = build(session)
    assert_in_delta(10.0, dims[0].length_in)
    assert_in_delta(4.0, dims[1].length_in)
    assert_in_delta(2.0, dims[2].length_in)
    assert_equal(HtuScalePlusPlus::Units.format_dimension(10.0, session.model), dims[0].label)
  end

  # The product reference writes "981 mm" even when SketchUp's model setting
  # suppresses unit marks.  A dimension without its unit is ambiguous in a
  # screenshot and does not match the reference drawing.
  def test_a_dimension_label_keeps_the_current_unit_when_sketchup_suppresses_it
    mm = 1.0 / 25.4
    session = build_session(:max => [981.0 * mm, 975.0 * mm, 1365.0 * mm])
    session.model.options['UnitsOptions']['LengthUnit'] = 2
    HtuTest.length_format = ->(inches) { (inches * 25.4).round.to_s }

    labels = build(session).map(&:label)
    assert_equal(['981 mm', '975 mm', '1365 mm'], labels)
  end

  # The dimension must read what the object measures RIGHT NOW. Reading the
  # pre-gesture matrix instead makes the tool look like it lags by one frame.
  def test_the_length_follows_a_scaled_instance
    session = build_session(:t0 => Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                                3.0, 1.0, 1.0))
    assert_in_delta(30.0, build(session)[0].length_in)
  end

  def test_the_shaft_is_offset_from_the_edge_it_measures
    dims = build(build_session)
    dims.each do |d|
      # ext_a runs from the true corner out past the shaft.
      assert_in_delta(Metrics::DIM_OFFSET + Metrics::DIM_EXT_OVERSHOOT,
                      Math.sqrt(((d.ext_a_lp[2] - d.ext_a_lp[0])**2) +
                                ((d.ext_a_lp[3] - d.ext_a_lp[1])**2)))
    end
  end

  def test_the_shaft_endpoints_sit_on_the_extension_lines
    dims = build(build_session)
    dims.each do |d|
      # The shaft end is DIM_OFFSET along the same direction the extension runs.
      t = Metrics::DIM_OFFSET / (Metrics::DIM_OFFSET + Metrics::DIM_EXT_OVERSHOOT)
      assert_in_delta(d.ext_a_lp[0] + ((d.ext_a_lp[2] - d.ext_a_lp[0]) * t), d.a_lp[0], 1.0e-6)
      assert_in_delta(d.ext_a_lp[1] + ((d.ext_a_lp[3] - d.ext_a_lp[1]) * t), d.a_lp[1], 1.0e-6)
    end
  end

  def test_the_direction_is_a_unit_vector
    build(build_session).each do |d|
      assert_in_delta(1.0, Math.sqrt((d.dir_lp[0]**2) + (d.dir_lp[1]**2)))
    end
  end

  # The dimension belongs OUTSIDE the box, or it is drawn across the very
  # geometry it is measuring.
  def test_the_shaft_sits_further_from_the_centroid_than_the_edge
    session = build_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    build(session).each do |d|
      edge_mid = [(d.ext_a_lp[0] + d.ext_b_lp[0]) * 0.5, (d.ext_a_lp[1] + d.ext_b_lp[1]) * 0.5]
      shaft_mid = [(d.a_lp[0] + d.b_lp[0]) * 0.5, (d.a_lp[1] + d.b_lp[1]) * 0.5]
      near = Math.sqrt(((edge_mid[0] - centroid[0])**2) + ((edge_mid[1] - centroid[1])**2))
      far = Math.sqrt(((shaft_mid[0] - centroid[0])**2) + ((shaft_mid[1] - centroid[1])**2))
      assert_operator(far, :>, near, "axis #{d.axis} is drawn across the box")
    end
  end

  # --------------------------------------------------- which edge (D77)

  # `best_edge` and `edge_candidates` are private geometry helpers, and the two
  # rules below are the whole of D77 — reaching them directly is cheaper and
  # sharper than inferring the choice from a drawn shaft.
  def candidates_and_choice(axis)
    session = build_session
    @view.axonometric!
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    box = session.target.box
    slots = Dimensions.send(:assign_slots, box, projector, centroid)
    all = Dimensions.send(:edge_candidates, box, axis, projector, centroid)
    chosen = Dimensions.send(:best_edge, box, axis, projector, centroid, slots[axis])
    [all, all.find { |c| c[:pts] == chosen }, slots[axis]]
  end

  # THE BUG THE DRAWING SHOWED: height and depth were both chosen by "nearest
  # the camera", which is the same question, so they answered it with the same
  # corner and stacked on each other. Three dimensions, three slots, always.
  def test_the_three_dimensions_never_share_a_slot
    session = build_session
    @view.axonometric!
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    slots = Dimensions.send(:assign_slots, session.target.box, projector, centroid)
    assert_equal(%i[front left right], slots.values.sort)
  end

  def axis_in(slot)
    [0, 1, 2].find { |ax| candidates_and_choice(ax).last == slot }
  end

  # Height on the left. The axis is found BY SLOT, never hardcoded: which DEF
  # axis reads as "up" is a fact about the camera, and FakeView#axonometric!
  # happens to send Y straight up the screen — a test that assumed axis 2 would
  # be asserting about the projection rather than about the rule.
  def test_the_upright_axis_takes_the_left_slot_and_the_leftmost_edge
    all, chosen = candidates_and_choice(axis_in(Dimensions::SLOT_LEFT))
    assert_equal(all.map { |c| c[:mid][0] }.min, chosen[:mid][0],
                 'the height dimension is not on the leftmost upright edge')
  end

  # Width and depth lie against the base of the bounding box, not at mid-height.
  def test_the_two_ground_axes_sit_on_the_bottom_face
    [Dimensions::SLOT_FRONT, Dimensions::SLOT_RIGHT].each do |slot|
      all, chosen = candidates_and_choice(axis_in(slot))
      assert_in_delta(all.map { |c| c[:world_z] }.min, chosen[:world_z], 1.0e-6,
                      "the #{slot} dimension floats at mid-height instead of on the base")
    end
  end

  # The case that actually ships: a camera with world Z up the screen. Whatever
  # FakeView's stylised projections do, the real answer must be "blue on the
  # left" — that is the sentence in the specification.
  def test_with_z_up_the_screen_the_blue_axis_goes_left
    @view.projection = lambda do |point|
      Geom::Point3d.new(800.0 + (point[0] * 9.0) - (point[1] * 9.0),
                        450.0 + (point[0] * 4.0) + (point[1] * 4.0) - (point[2] * 13.0), 0)
    end
    session = build_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    centroid = projector.centroid_lp(session.target.box)
    slots = Dimensions.send(:assign_slots, session.target.box, projector, centroid)
    assert_equal(Dimensions::SLOT_LEFT, slots[2], 'the height dimension is not on the left')
    assert_equal(%i[front right], [slots[0], slots[1]].sort,
                 'width and depth must take the front and right slots')
  end

  # The red and green dimensions are ground-plane dimensions. Their extension
  # direction must therefore follow the projection of the OTHER ground axis;
  # using a screen-space perpendicular makes them look as if they dive into -Z.
  def test_the_red_and_green_dimension_offsets_stay_in_the_world_xy_plane
    @view.projection = lambda do |point|
      Geom::Point3d.new(800.0 + (point[0] * 9.0) - (point[1] * 9.0),
                        450.0 + (point[0] * 4.0) + (point[1] * 4.0) - (point[2] * 13.0), 0)
    end
    session = build_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    origin = projector.to_lp([0.0, 0.0, 0.0])
    ground_dirs = {
      0 => projector.to_lp([0.0, 1.0, 0.0]),
      1 => projector.to_lp([1.0, 0.0, 0.0])
    }

    build(session).select { |d| d.axis < 2 }.each do |d|
      actual = [d.a_lp[0] - d.ext_a_lp[0], d.a_lp[1] - d.ext_a_lp[1]]
      probe = ground_dirs[d.axis]
      expected = [probe[0] - origin[0], probe[1] - origin[1]]
      cross = (actual[0] * expected[1]) - (actual[1] * expected[0])
      scale = Math.sqrt((actual[0]**2) + (actual[1]**2)) *
              Math.sqrt((expected[0]**2) + (expected[1]**2))
      assert_in_delta(0.0, cross / scale, 1.0e-6,
                      "axis #{d.axis} offset leaves the world XY plane")
    end
  end

  # An elevation camera: screen y reads world Z and NOTHING else, so "the shaft
  # is in the ground plane" becomes a number this test can assert on directly
  # rather than something inferred from a direction. World Z 0 lands at y 450.
  def elevation!
    @view.projection = lambda do |point|
      Geom::Point3d.new(800.0 + (point[0] * 9.0) - (point[1] * 9.0),
                        450.0 - (point[2] * 13.0), 0)
    end
    @view
  end

  def tilted_session(degrees = 20.0)
    tilt = Geom::Transformation.rotation(Geom::Point3d.new(0, 0, 0),
                                         Geom::Vector3d.new(1, 0, 0),
                                         degrees * Math::PI / 180.0)
    build_session(:t0 => tilt)
  end

  # THE RULE: the red and green shafts lie in the same horizontal plane as the
  # bottom of the bounding box. Always — not "whenever the object happens to
  # have a horizontal bottom edge".
  #
  # A tilted group has NO horizontal ground edge, so the D78/D81 answer
  # ("dimension the lowest edge, offset horizontally") produces a sloped width
  # line 13 inches above the base. Choosing the edge is not enough; the shaft
  # has to be dropped onto the plane.
  def test_the_ground_shafts_lie_in_the_bottom_plane_even_when_the_target_is_tilted
    elevation!
    session = tilted_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    floor_y = 450.0 - (projector.world_bottom_z(session.target.box) * 13.0)
    slots = Dimensions.send(:assign_slots, session.target.box, projector,
                            projector.centroid_lp(session.target.box))

    build(session).each do |d|
      next if slots[d.axis] == Dimensions::SLOT_LEFT

      assert_in_delta(floor_y, d.a_lp[1], 1.0e-6,
                      "axis #{d.axis} starts #{d.a_lp[1] - floor_y} LP off the bottom plane")
      assert_in_delta(floor_y, d.b_lp[1], 1.0e-6,
                      "axis #{d.axis} ends #{d.b_lp[1] - floor_y} LP off the bottom plane")
    end
  end

  # Dropping the shaft must not detach it from what it measures. The witness
  # line still starts at the bounding-box extreme, which on a tilted target is
  # a different point from where the shaft now begins.
  def test_a_dropped_shaft_still_has_witness_lines_reaching_the_box_corners
    elevation!
    session = tilted_session
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    box = session.target.box
    corners = projector.corners_lp(box).compact
    slots = Dimensions.send(:assign_slots, box, projector, projector.centroid_lp(box))
    floor_y = 450.0 - (projector.world_bottom_z(box) * 13.0)
    spans = 0

    build(session).each do |d|
      next if slots[d.axis] == Dimensions::SLOT_LEFT

      [d.ext_a_lp, d.ext_b_lp].each do |ext|
        assert(corners.any? { |c| HtuScalePlusPlus::Geo::Vec2.len(c[0] - ext[0], c[1] - ext[1]) < 1.0e-6 },
               "axis #{d.axis} witness line starts at #{ext[0, 2].inspect}, not on a corner")
        assert_in_delta(floor_y, ext[3], 1.0e-6,
                        "axis #{d.axis} witness line does not end in the bottom plane")
        spans += 1 if (ext[1] - ext[3]).abs > 1.0
      end
    end
    # Without this the test would still pass on an untilted fixture, where every
    # witness line is a zero-length stub and proves nothing.
    assert_operator(spans, :>, 0, 'no witness line spans a height difference — ' \
                                  'the tilt fixture is not exercising the drop')
  end

  MM = 1.0 / 25.4

  # The product owner's slab: 800 x 400 x 100 mm, seen from where the screenshot
  # was taken — low, close, and off to one side, which is where a perspective
  # camera differs most from the affine stand-in.
  def perspective!
    cam = Pinhole.new([-300 * MM, -2600 * MM, 700 * MM],
                      [400 * MM, 200 * MM, 50 * MM], 35.0, 1600, 900)
    @view.projection = lambda do |point|
      lp = cam.project([point[0].to_f, point[1].to_f, point[2].to_f])
      lp && Geom::Point3d.new(lp[0], lp[1], 0)
    end
    @view.camera.eye = Geom::Point3d.new(*cam.eye)
    cam
  end

  # THE INVARIANT, stated where it cannot be faked by the projection: put the
  # shaft's two endpoints back onto the bottom plane and the segment they form
  # must be PARALLEL to the edge being measured, at a CONSTANT distance from it.
  #
  # That is what "lies in the same horizontal plane as the base" means once the
  # camera has perspective. The old construction added one fixed vector to both
  # endpoints in SCREEN space, which makes the shaft parallel to the edge on
  # screen — and a screen-parallel line is not a world-parallel line. Measured
  # on this camera before the fix, the front dimension's offset was 69.5 degrees
  # away from the world horizontal, because the probe it was built from
  # (4.6 px) was shorter than the error in its own baseline (6.8 px).
  def test_a_ground_shaft_is_square_to_its_edge_in_the_world_not_on_the_screen
    cam = perspective!
    session = build_session(:max => [800 * MM, 400 * MM, 100 * MM])
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    box = session.target.box
    centroid = projector.centroid_lp(box)
    slots = Dimensions.send(:assign_slots, box, projector, centroid)
    z0 = projector.world_bottom_z(box)
    checked = 0

    build(session).each do |d|
      next if slots[d.axis] == Dimensions::SLOT_LEFT

      cand = Dimensions.send(:best_candidate, box, d.axis, projector, centroid, slots[d.axis])
      pa = cam.on_plane(d.a_lp, z0)
      pb = cam.on_plane(d.b_lp, z0)
      # `orient` may have swapped the ends so the label reads left to right.
      wa, wb = nearest_pairing(cand[:world_pts], pa, pb)
      edge = unit2(wb.x.to_f - wa.x.to_f, wb.y.to_f - wa.y.to_f)
      shaft = unit2(pb[0] - pa[0], pb[1] - pa[1])

      skew = (edge[0] * shaft[1]) - (edge[1] * shaft[0])
      assert_in_delta(0.0, skew, 1.0e-9,
                      "axis #{d.axis} shaft is #{Math.asin(skew) * 180 / Math::PI} deg " \
                      'out of parallel with the edge it measures')
      # Not just "the right distance away" — the right DIRECTION away. A shaft
      # slid along its own edge would keep every parallelism property above and
      # still not be square to the thing it measures.
      [[pa, wa], [pb, wb]].each do |p, w|
        slide = ((p[0] - w.x.to_f) * edge[0]) + ((p[1] - w.y.to_f) * edge[1])
        assert_in_delta(0.0, slide, 1.0e-9,
                        "axis #{d.axis} end slid #{slide} in along its own edge")
      end
      gap_a = ((pa[0] - wa.x.to_f) * -edge[1]) + ((pa[1] - wa.y.to_f) * edge[0])
      gap_b = ((pb[0] - wb.x.to_f) * -edge[1]) + ((pb[1] - wb.y.to_f) * edge[0])
      assert_in_delta(gap_a, gap_b, 1.0e-9,
                      "axis #{d.axis} stands off by #{gap_a} at one end and #{gap_b} at the other")
      assert_operator(gap_a.abs, :>, 1.0e-6, "axis #{d.axis} has no stand-off at all")
      checked += 1
    end
    assert_equal(2, checked, 'both ground dimensions must be present to be checked')
  end

  # DIM_OFFSET is a clickability guarantee (D76), not decoration: the label must
  # clear the handle ring. A constant WORLD offset shrinks on screen at the far
  # end, so the reach is taken from whichever end buys the fewest pixels.
  def test_a_ground_shaft_clears_the_handle_ring_at_both_ends_under_perspective
    perspective!
    session = build_session(:max => [800 * MM, 400 * MM, 100 * MM])
    projector = HtuScalePlusPlus::Render::Projector.new(@view, session.target.to_world)
    box = session.target.box
    centroid = projector.centroid_lp(box)
    slots = Dimensions.send(:assign_slots, box, projector, centroid)

    build(session).each do |d|
      next if slots[d.axis] == Dimensions::SLOT_LEFT

      [[d.ext_a_lp, d.a_lp], [d.ext_b_lp, d.b_lp]].each do |ext, shaft|
        gap = HtuScalePlusPlus::Geo::Vec2.len(shaft[0] - ext[0], shaft[1] - ext[1])
        assert_operator(gap, :>=, Metrics::DIM_OFFSET - 1.0e-6,
                        "axis #{d.axis} sits #{gap} LP from the box, inside the handle ring")
      end
    end
  end

  def unit2(x, y)
    n = Math.sqrt((x * x) + (y * y))
    [x / n, y / n]
  end

  def nearest_pairing(world_pts, pa, pb)
    wa, wb = world_pts
    straight = flat_dist(wa, pa) + flat_dist(wb, pb)
    crossed = flat_dist(wb, pa) + flat_dist(wa, pb)
    straight <= crossed ? [wa, wb] : [wb, wa]
  end

  def flat_dist(world, point)
    Math.hypot(world.x.to_f - point[0], world.y.to_f - point[1])
  end

  # Depth on the right; width at the front, which on screen means lowest.
  def test_the_right_slot_takes_the_rightmost_ground_edge
    axis = [0, 1, 2].find { |ax| candidates_and_choice(ax).last == Dimensions::SLOT_RIGHT }
    all, chosen = candidates_and_choice(axis)
    low = Dimensions.send(:lowest, all)
    assert_equal(low.map { |c| c[:mid][0] }.max, chosen[:mid][0])
  end

  def test_the_front_slot_takes_the_ground_edge_nearest_the_viewer
    axis = [0, 1, 2].find { |ax| candidates_and_choice(ax).last == Dimensions::SLOT_FRONT }
    all, chosen = candidates_and_choice(axis)
    low = Dimensions.send(:lowest, all)
    # Screen y grows downward, so the frontmost ground edge is the lowest one.
    assert_equal(low.map { |c| c[:mid][1] }.max, chosen[:mid][1])
  end

  # -------------------------------------------------------------------- flip

  def test_a_right_to_left_shaft_is_flipped_so_the_text_reads_forward
    session = build_session
    @view.projection = lambda do |point|
      Geom::Point3d.new(800.0 - (point[0] * 10.0), 450.0 - (point[1] * 10.0), 0)
    end
    dims = build(session)
    x_dim = dims.find { |d| d.axis.zero? }
    assert(x_dim.flipped)
    assert_operator(x_dim.dir_lp[0], :>, 0.0, 'the drawn direction always points right')
  end

  # Without a band, a shaft hovering near vertical flips on sub-pixel camera
  # jitter and the text strobes.
  def test_a_near_vertical_shaft_keeps_its_previous_flip
    session = build_session
    flip = { 0 => true }
    @view.projection = lambda do |point|
      # A one-pixel horizontal run: inside the hysteresis band.
      Geom::Point3d.new(800.0 + (point[0] * 0.05), 450.0 - (point[1] * 10.0), 0)
    end
    build(session, flip)
    assert(flip[0], 'the flip must not change inside the band')

    flip[0] = false
    build(session, flip)
    refute(flip[0])
  end

  def test_a_decisive_swing_does_flip
    session = build_session
    flip = { 0 => false }
    @view.projection = lambda do |point|
      Geom::Point3d.new(800.0 - (point[0] * 10.0), 450.0, 0)
    end
    build(session, flip)
    assert(flip[0])
  end

  # ------------------------------------------------------------------- text

  def test_the_text_size_setting_changes_the_measured_width
    session = build_session
    HtuScalePlusPlus::Settings.dim_text_size = 'small'
    small = build(session).first.text_w
    HtuScalePlusPlus::Settings.dim_text_size = 'large'
    large = build(session).first.text_w
    assert_operator(large, :>, small)
    assert_in_delta(small * (Metrics::TEXT_SIZE['large'] / Metrics::TEXT_SIZE['small']), large)
  end

  def test_the_hit_quad_is_floored_so_a_short_label_stays_clickable
    session = build_session
    HtuTest.length_format = ->(_inches) { "2'" }
    d = build(session).first
    width = Math.sqrt(((d.hit_quad_lp[1][0] - d.hit_quad_lp[0][0])**2) +
                      ((d.hit_quad_lp[1][1] - d.hit_quad_lp[0][1])**2))
    assert_operator(width, :>=, Metrics::DIM_HIT_MIN_W)
  end

  def test_the_active_box_wraps_the_text_with_padding
    session = build_session
    d = build(session).first
    width = Math.sqrt(((d.box_quad_lp[1][0] - d.box_quad_lp[0][0])**2) +
                      ((d.box_quad_lp[1][1] - d.box_quad_lp[0][1])**2))
    assert_in_delta(d.text_w + (Metrics::ACTIVE_BOX_PAD * 2.0), width)
  end

  def test_the_active_flag_follows_the_armed_axis
    session = build_session
    session.active_dim = 1
    dims = build(session)
    refute(dims[0].active)
    assert(dims[1].active)
  end

  # M5 lifted D45: the VCB exists now, so a click on a label means something.
  def test_every_dimension_is_clickable_at_its_own_label
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    session.layout.dims.each do |d|
      entry = session.layout.registry.hit(d.mid_lp[0], d.mid_lp[1])
      refute_nil(entry, "nothing at axis #{d.axis}'s label")
      assert_equal(:dim_label, entry.kind)
      assert_equal(d.axis, entry.payload.axis)
    end
  end

  # A mis-grabbed handle resizes the object; a mis-grabbed label only arms a
  # caret. So when the two overlap, the handle has to win.
  def test_a_handle_beats_a_label_where_they_overlap
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    handle = session.layout.handles.first
    registry = session.layout.registry
    registry.quad(:kind => :dim_label, :id => :overlap, :payload => session.layout.dims.first,
                  :z => HtuScalePlusPlus::Render::Parts::Dimensions::TEXT_Z,
                  :pts => [[handle.draw_lp[0] - 20.0, handle.draw_lp[1] - 20.0],
                           [handle.draw_lp[0] + 20.0, handle.draw_lp[1] - 20.0],
                           [handle.draw_lp[0] + 20.0, handle.draw_lp[1] + 20.0],
                           [handle.draw_lp[0] - 20.0, handle.draw_lp[1] + 20.0]])
    assert_equal(:handle, registry.hit(handle.draw_lp[0], handle.draw_lp[1]).kind)
  end

  # ------------------------------------------------------------ degeneracy

  def test_an_unprojectable_box_yields_nothing_rather_than_raising
    session = build_session
    @view.projection = ->(_point) { nil }
    assert_empty(build(session))
  end

  def test_a_collapsed_axis_is_dropped_rather_than_drawn_as_nan
    session = build_session
    # Every point to one pixel: no shaft has a direction.
    @view.projection = ->(_point) { Geom::Point3d.new(800.0, 450.0, 0) }
    assert_empty(build(session))
  end

  # A panel with no thickness has no Z shaft to draw: both endpoints of every
  # Z edge project to the same pixel, so there is no direction, no arrowhead
  # orientation and no baseline. Two dimensions is the honest answer. The Z FACE
  # HANDLES are still there, so the user can still give it a thickness.
  def test_a_zero_thickness_panel_gets_the_two_dimensions_it_has
    dims = build(build_session(:max => [48, 96, 0]))
    assert_equal([0, 1], dims.map(&:axis))
  end

  # ----------------------------------------------------------------- paint

  def test_lines_are_batched_and_finite
    session = build_session
    dims = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_lines(canvas, dims)
    # One batched extension pass (halo + colour), then per axis a shaft
    # (halo + colour) and one arrowhead batch: 2 + 3 * 3.
    assert_equal(11, @view.draws.size)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  def test_each_axis_is_drawn_in_its_own_colour
    session = build_session
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_lines(canvas, build(session))
    colours = @view.draws.map { |c| c.color.to_a }
    [0, 1, 2].each do |axis|
      assert_includes(colours,
                      HtuScalePlusPlus::Palette.axis(axis, :alpha => 200).to_a,
                      "axis #{axis} is not drawn in its own colour")
    end
  end

  # From M6 a label is GEOMETRY, not draw_text: one batched halo stroke of every
  # contour and one batched fill, per label. Nothing here changed at the call
  # site — paint_text still just asks Render::Text::Renderer to draw — which was
  # the point of shipping the interface at M4 (D44).
  def test_text_goes_through_the_renderer_at_the_measured_size
    session = build_session
    HtuScalePlusPlus::Settings.dim_text_size = 'large'
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, build(session), Metrics.text_size('large'))
    assert_empty(@view.texts, 'the host font is the FALLBACK, not the path')
    assert_equal(3, @view.draws(GL_QUADS).size, 'one batched fill per label')
    assert_equal(3, @view.draws(GL_LINES).size, 'one batched halo per label')
  end

  # The glyphs have to land inside the box Layout reserved for them, or the
  # active-dimension highlight frames thin air.
  def test_the_drawn_glyphs_fit_the_measured_box
    session = build_session
    size = Metrics.text_size('medium')
    dims = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, [dims.first], size)
    xs = @view.drawn_coordinates.each_slice(2).map(&:first)
    ys = @view.drawn_coordinates.each_slice(2).map(&:last)
    d = dims.first
    m = HtuScalePlusPlus::Render::Text::Renderer.measure(d.label, size)
    assert_in_delta(d.mid_lp[0], (xs.min + xs.max) * 0.5, 1.0, 'not centred on the label point')
    assert_in_delta(d.mid_lp[1], (ys.min + ys.max) * 0.5, m[:asc], 'baseline is off')
    assert_operator(xs.max - xs.min, :<=, m[:w] + 1.0, 'wider than it was measured to be')
    assert_operator(xs.max - xs.min, :>, m[:w] * 0.5, 'the ink collapsed')
  end

  def test_painting_nothing_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    refute(Dimensions.paint_lines(canvas, []))
    refute(Dimensions.paint_text(canvas, nil, 15.0))
    assert_empty(@view.draws)
  end
end

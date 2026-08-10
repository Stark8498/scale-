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

  # A viewport dimension is the number alone (D86). SketchUp's own formatter
  # appends "mm" on any model that has not suppressed units, so this only
  # passes if we actively STRIP it — refraining from adding one is not
  # enough, and that is exactly what D80 got wrong.
  def test_a_metric_dimension_label_is_the_number_with_no_unit
    mm = 1.0 / 25.4
    session = build_session(:max => [981.0 * mm, 975.0 * mm, 1365.0 * mm])
    session.model.options['UnitsOptions']['LengthUnit'] = 2
    HtuTest.length_format = ->(inches) { "#{(inches * 25.4).round} mm" }

    assert_equal(['981', '975', '1365'], build(session).map(&:label))
  end

  # Imperial marks are structural. `2' 6\"` without them is `2 6`, which is
  # not a shorter label but a false one.
  # DECIMAL INCHES, not feet-and-inches, and that detail is the whole test. A
  # `2' 6"` label ENDS in `"` while the model's declared unit is `'`, so the
  # strip regex misses it either way — the first draft of this test used that
  # shape and passed with the guard deleted, gating nothing. `31.5"` is the
  # case where the trailing mark and the declared unit are the same character,
  # which is where the guard is the only thing between a length and a lie.
  def test_a_decimal_inch_dimension_keeps_its_inch_mark
    session = build_session(:max => [31.5, 18.0, 6.25])
    session.model.options['UnitsOptions']['LengthUnit'] = 0
    HtuTest.length_format = ->(inches) { format('%g"', inches) }

    assert_equal(['31.5"', '18"', '6.25"'], build(session).map(&:label))
  end

  # And the feet-and-inches shape, kept for the different reason that what
  # trails it is not the declared unit at all.
  def test_a_feet_and_inches_dimension_keeps_both_marks
    session = build_session(:max => [30.0, 18.0, 6.0])
    session.model.options['UnitsOptions']['LengthUnit'] = 1
    HtuTest.length_format = ->(inches) { "#{(inches / 12.0).floor}' #{(inches % 12).round}\"" }

    assert_equal(["2' 6\"", "1' 6\"", "0' 6\""], build(session).map(&:label))
  end

  # The dimension must read what the object measures RIGHT NOW. Reading the
  # pre-gesture matrix instead makes the tool look like it lags by one frame.
  def test_the_length_follows_a_scaled_instance
    session = build_session(:t0 => Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                                3.0, 1.0, 1.0))
    assert_in_delta(30.0, build(session)[0].length_in)
  end

  # The offset is DERIVED PER LABEL since D91, so the expected distance comes
  # from this dimension's own measured text rather than from a constant.
  def offset_of(dim, fan = 0.0)
    Metrics.dim_offset(dim.text_asc + dim.text_desc, fan)
  end

  def test_the_shaft_is_offset_from_the_edge_it_measures
    dims = build(build_session)
    dims.each do |d|
      # ext_a runs from the true corner out past the shaft.
      assert_in_delta(offset_of(d) + Metrics::DIM_EXT_OVERSHOOT,
                      Math.sqrt(((d.ext_a_lp[2] - d.ext_a_lp[0])**2) +
                                ((d.ext_a_lp[3] - d.ext_a_lp[1])**2)))
    end
  end

  def test_the_shaft_endpoints_sit_on_the_extension_lines
    dims = build(build_session)
    dims.each do |d|
      # The shaft end is one offset along the direction the extension runs.
      t = offset_of(d) / (offset_of(d) + Metrics::DIM_EXT_OVERSHOOT)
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

  # The offset is a clickability guarantee (D76), not decoration: the label must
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
        assert_operator(gap, :>=, offset_of(d) - 1.0e-6,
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

  # The PLATE, tight to the ink. ACTIVE_BOX_PAD is a hit-target padding and
  # the two stopped sharing a constant in D88 because they want opposite things.
  def test_the_plate_wraps_the_text_tightly
    session = build_session
    d = build(session).first
    width = Math.sqrt(((d.box_quad_lp[1][0] - d.box_quad_lp[0][0])**2) +
                      ((d.box_quad_lp[1][1] - d.box_quad_lp[0][1])**2))
    assert_in_delta(d.text_w + (Metrics::LABEL_PLATE_PAD * 2.0), width)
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
    # Per axis: witness lines, shaft halo, shaft colour. Eleven before D89 —
    # the arrowhead batch is gone and the witness lines no longer take a
    # shared pass of their own.
    assert_equal(9, @view.draws.size)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  # No arrowheads (D89). They were the only GL_TRIANGLES in layer 40, so their
  # absence is the thing to assert — a returning arrowhead is a triangle batch.
  def test_the_dimension_lines_are_all_strokes_and_no_arrowheads
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_lines(canvas, build(build_session))
    assert(@view.draws.all? { |c| c.mode == GL_LINES }, 'something is drawing triangles again')
    refute(HtuScalePlusPlus::Render::Prims.respond_to?(:arrow_tris),
           'arrow_tris is back; it was deleted, not disabled')
  end

  # The witness lines carry the axis colour, so a dimension reads as ONE object
  # rather than a coloured bar with grey whiskers.
  def test_the_witness_lines_are_drawn_in_the_axis_colour
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    dims = build(build_session)
    Dimensions.paint_lines(canvas, dims)
    colours = @view.draws.map { |c| c.color.to_a }
    dims.each do |d|
      wanted = HtuScalePlusPlus::Palette.axis(d.axis,
                                              :alpha => HtuScalePlusPlus::Palette::ALPHA[:dim_inactive])
      assert_equal(2, colours.count(wanted.to_a), "axis #{d.axis}: witness line and shaft")
    end
    refute_includes(colours, HtuScalePlusPlus::Palette.color(:leader, :alpha => 190).to_a,
                    'the grey leader colour is back on the witness lines')
  end

  # The drawn shaft runs PAST each witness line so the two cross in a tick.
  # `a_lp` and `b_lp` must not move with it — they are where the object ends,
  # and the whole measurement is read off them.
  def test_the_shaft_stroke_overshoots_but_the_measured_endpoints_do_not
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    d = build(build_session).first
    Dimensions.paint_lines(canvas, [d])
    stroke = @view.draws.last.points
    span = HtuScalePlusPlus::Geo::Vec2.len(stroke[1].x - stroke[0].x, stroke[1].y - stroke[0].y)
    measured = HtuScalePlusPlus::Geo::Vec2.len(d.b_lp[0] - d.a_lp[0], d.b_lp[1] - d.a_lp[1])
    # The first two assertions are constant-FREE on purpose. Written only as
    # `span == measured + 2 * DIM_TICK_OVER`, this test agrees with itself when
    # the constant is zero: both sides collapse to `measured` and the tick
    # silently stops existing while the suite stays green. Proved by tripping —
    # that is exactly what happened on the first run.
    assert_operator(span, :>, measured, 'the shaft does not overshoot at all')
    assert_operator(Metrics::DIM_TICK_OVER, :>, 0.0, 'the tick overshoot was zeroed')
    assert_in_delta(measured + (2.0 * Metrics::DIM_TICK_OVER), span, 1.0e-6)
    # And the witness line still ends past the shaft, from the other side.
    assert_in_delta(Metrics.dim_offset(d.text_asc + d.text_desc) + Metrics::DIM_EXT_OVERSHOOT,
                    HtuScalePlusPlus::Geo::Vec2.len(d.ext_a_lp[2] - d.ext_a_lp[0],
                                                    d.ext_a_lp[3] - d.ext_a_lp[1]), 1.0e-6)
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
  #
  # The FIRST draw call is the opaque plate under the number (D87), which is
  # deliberately wider than the text by ACTIVE_BOX_PAD on each side. Measuring
  # it along with the glyphs is what this test did on the first run after D87,
  # and it reported the label as 7 LP wider than it had been measured to be —
  # a true statement about the wrong pass.
  def test_the_drawn_glyphs_fit_the_measured_box
    session = build_session
    size = Metrics.text_size('medium')
    dims = build(session)
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, [dims.first], size)
    _plate, *glyph_calls = @view.draws
    coords = glyph_calls.flat_map { |c| c.points.flat_map { |p| [p.x, p.y] } }
    xs = coords.each_slice(2).map(&:first)
    ys = coords.each_slice(2).map(&:last)
    d = dims.first
    m = HtuScalePlusPlus::Render::Text::Renderer.measure(d.label, size)
    assert_in_delta(d.mid_lp[0], (xs.min + xs.max) * 0.5, 1.0, 'not centred on the label point')
    assert_in_delta(d.mid_lp[1], (ys.min + ys.max) * 0.5, m[:asc], 'baseline is off')
    assert_operator(xs.max - xs.min, :<=, m[:w] + 1.0, 'wider than it was measured to be')
    assert_operator(xs.max - xs.min, :>, m[:w] * 0.5, 'the ink collapsed')
  end

  # The plate exists to give the number a ground now that it sits over the
  # object (D87). A plate that does not cover its own glyphs is worse than none:
  # it draws a white slab and leaves the digits hanging off it.
  # ALL THREE SIZES. The first version of this test measured at 'medium' while
  # the layout had built at the shipping default, and reported a glyph 0.057 LP
  # outside its plate — a real symptom of a mismatch that existed only inside
  # the test. `Hud` passes `layout.text_size`, the same value the layout
  # measured with, so production cannot have that gap; pinning the size here
  # keeps the test honest about that instead of depending on the default.
  def test_the_plate_covers_every_glyph_it_sits_under
    %w[small medium large].each do |token|
      HtuScalePlusPlus::Settings.dim_text_size = token
      session = build_session
      dims = build(session)
      canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
      @view.reset_calls!
      Dimensions.paint_text(canvas, [dims.first], Metrics.text_size(token))
      plate, *glyph_calls = @view.draws
      px = plate.points.map(&:x)
      py = plate.points.map(&:y)
      glyph_calls.flat_map(&:points).each do |p|
        assert_operator(p.x, :>=, px.min - 1.0e-6, "#{token}: glyph off the left of its plate")
        assert_operator(p.x, :<=, px.max + 1.0e-6, "#{token}: glyph off the right of its plate")
        assert_operator(p.y, :>=, py.min - 1.0e-6, "#{token}: glyph above its plate")
        assert_operator(p.y, :<=, py.max + 1.0e-6, "#{token}: glyph below its plate")
      end
    end
  end

  # The plate hangs INSIDE the shaft and must not climb over it, at any size —
  # an opaque plate on top of the line it labels erases the dimension.
  def test_the_plate_never_covers_the_shaft_it_hangs_from
    %w[small medium large].each do |token|
      HtuScalePlusPlus::Settings.dim_text_size = token
      session = build_session
      build(session).each do |d|
        # PERPENDICULAR distance to the shaft LINE, not distance to its
        # midpoint. The first version of this test measured the latter, which
        # is dominated by half the label's width (~15 LP) and can never reach
        # the threshold — it passed with the fix reverted, gating nothing.
        n = [-d.dir_lp[1], d.dir_lp[0]]
        nearest = d.box_quad_lp.map do |c|
          (((c[0] - d.a_lp[0]) * n[0]) + ((c[1] - d.a_lp[1]) * n[1])).abs
        end.min
        assert_operator(nearest, :>=, Metrics::DIM_LABEL_CLEAR - 1.0e-6,
                        "#{token} axis #{d.axis}: plate is #{nearest} LP from the shaft")
      end
    end
  end

  # And the plate has to be OPAQUE. A translucent one over a dark face is a
  # grey smear with a number somewhere in it.
  def test_the_plate_is_opaque
    session = build_session
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, build(session), Metrics.text_size('medium'))
    assert_equal(255, @view.draws.first.color.alpha)
  end

  # ------------------------------------------------- the hover box (D105)

  # THE WIRE, gated on its own: `hover_id` is a registry id and `hovered` is a
  # field on a placement, and one line joins them. Every wire like it in this
  # extension has been shipped broken at least once, because neither side's
  # tests can see it.
  def test_only_the_pointed_at_number_is_marked
    session = build_session
    session.hover_id = :dim1
    dims = build(session)
    assert_equal([false, true, false], dims.map(&:hovered))
  end

  def test_pointing_at_a_handle_marks_no_number
    session = build_session
    session.hover_id = :c0
    assert_equal([false, false, false], build(session).map(&:hovered))
  end

  # The box IS the hit target, corner for corner. A frame drawn tight to the ink
  # would be smaller than the region that responds on any short label, and the
  # user would learn to aim at a rectangle that is not the one that works.
  def test_the_box_is_exactly_what_can_be_clicked
    session = build_session
    session.hover_id = :dim0
    dims = build(session)
    d = dims.first
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, dims, Metrics.text_size('medium'))

    box = @view.draws.find { |c| c.width == Metrics::DIM_HOVER_BOX_W }
    refute_nil(box, 'the pointed-at number got no box')
    assert_equal(GL_LINES, box.mode)
    assert_equal(8, box.points.size, 'four sides, one batch')
    corners = d.hit_quad_lp.flatten.map { |v| v.round(6) }
    drawn = box.points.map { |pt| [pt.x.round(6), pt.y.round(6)] }.flatten
    corners.each_slice(2) do |x, y|
      assert_includes(drawn.each_slice(2).to_a, [x, y], 'the box is not the hit quad')
    end
    assert_equal(HtuScalePlusPlus::Palette.axis(0).to_a, box.color.to_a,
                 'the box must name the axis it belongs to')
  end

  def test_an_unhovered_set_gets_no_box
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Dimensions.paint_text(canvas, build(build_session), Metrics.text_size('medium'))
    assert_empty(@view.draws.select { |c| c.width == Metrics::DIM_HOVER_BOX_W },
                 'a box appeared with nothing hovered')
  end

  # The number must not move, resize or change colour under the pointer. A
  # label that redraws itself as you reach for it is a label you cannot read
  # while aiming at it — and it would also mean the hit region moved.
  def test_the_number_itself_does_not_change_under_the_pointer
    session = build_session
    plain = build(session).first
    session.hover_id = :dim0
    hovered = build(session).first
    assert_equal(plain.mid_lp, hovered.mid_lp)
    assert_equal(plain.text_w, hovered.text_w)
    assert_equal(plain.hit_quad_lp, hovered.hit_quad_lp)
  end

  def test_painting_nothing_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    refute(Dimensions.paint_lines(canvas, []))
    refute(Dimensions.paint_text(canvas, nil, 15.0))
    assert_empty(@view.draws)
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'

class TcOrientedBox < Minitest::Test
  OrientedBox = HtuScalePlusPlus::Geo::OrientedBox

  def setup
    HtuTest.reset!
  end

  def box(min, max)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    OrientedBox.new(bounds)
  end

  def default_box
    box([0, 0, 0], [10, 4, 2])
  end

  def test_spans_and_centre
    b = default_box
    assert_equal([10.0, 4.0, 2.0], b.spans_def)
    assert_equal([5.0, 2.0, 1.0], b.center_a)
    assert_equal(Geom::Point3d.new(5, 2, 1), b.center_def)
  end

  def test_offset_box_is_not_assumed_to_start_at_the_origin
    b = box([-3, 7, -1], [2, 9, 4])
    assert_equal([5.0, 2.0, 5.0], b.spans_def)
    assert_equal([-0.5, 8.0, 1.5], b.center_a)
  end

  # The corner enumeration is shared with Solver.grip and Parts::Handles. If it
  # ever disagrees, grabbing one corner scales about a different one — which
  # looks like a maths bug and is an indexing bug.
  def test_corner_index_is_the_bit_triple
    b = default_box
    corners = b.corners_a
    assert_equal(8, corners.size)
    assert_equal([0.0, 0.0, 0.0], corners[0])
    assert_equal([10.0, 0.0, 0.0], corners[1])
    assert_equal([0.0, 4.0, 0.0], corners[2])
    assert_equal([10.0, 4.0, 0.0], corners[3])
    assert_equal([0.0, 0.0, 2.0], corners[4])
    assert_equal([10.0, 4.0, 2.0], corners[7])
    8.times do |i|
      ix = i & 1
      iy = (i >> 1) & 1
      iz = (i >> 2) & 1
      assert_equal(corners[i], b.corner_a(ix, iy, iz), "corner #{i}")
    end
  end

  def test_corners_are_all_distinct
    assert_equal(8, default_box.corners_a.uniq.size)
  end

  def test_face_centres_sit_on_their_face_and_are_centred_on_the_others
    b = default_box
    assert_equal([0.0, 2.0, 1.0], b.face_center_a(0, 0))
    assert_equal([10.0, 2.0, 1.0], b.face_center_a(0, 1))
    assert_equal([5.0, 0.0, 1.0], b.face_center_a(1, 0))
    assert_equal([5.0, 2.0, 2.0], b.face_center_a(2, 1))
  end

  def test_edge_centres_are_centred_along_their_own_axis_only
    b = default_box
    # An edge running along X, on the low Y and high Z sides.
    assert_equal([5.0, 0.0, 2.0], b.edge_center_a(0, 0, 1))
    # Along Z: s1 indexes X (axis+1), s2 indexes Y (axis+2).
    assert_equal([10.0, 0.0, 1.0], b.edge_center_a(2, 1, 0))
  end

  def test_all_twelve_edge_centres_are_distinct
    b = default_box
    seen = []
    [0, 1, 2].each do |axis|
      [0, 1].each { |s1| [0, 1].each { |s2| seen << b.edge_center_a(axis, s1, s2) } }
    end
    assert_equal(12, seen.size)
    assert_equal(12, seen.uniq.size)
  end

  # 'opposite' is expressed as a reflection through the centre rather than as a
  # corner lookup, so it is also correct for face and edge handles — where "the
  # opposite corner" has no meaning.
  def test_opposite_reflects_through_the_centre
    b = default_box
    assert_equal([10.0, 4.0, 2.0], b.opposite_a([0.0, 0.0, 0.0]))
    assert_equal([0.0, 2.0, 1.0], b.opposite_a(b.face_center_a(0, 1)))
    assert_equal(b.center_a, b.opposite_a(b.center_a))
  end

  def test_zero_thickness_is_reported_not_raised
    b = box([0, 0, 5], [10, 4, 5])
    assert(b.empty?)
    assert_equal([2], b.degenerate_axes)
    assert_equal([10.0, 4.0, 0.0], b.spans_def)
  end

  def test_an_empty_bounding_box_yields_a_zero_box
    b = OrientedBox.new(Geom::BoundingBox.new)
    assert(b.empty?)
    assert_equal([0.0, 0.0, 0.0], b.spans_def)
    assert_equal([0, 1, 2], b.degenerate_axes)
  end

  def test_from_definition_reads_the_definitions_own_bounds
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(1, 2, 3), Geom::Point3d.new(4, 6, 9))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    b = OrientedBox.from_definition(definition)
    assert_equal([3.0, 4.0, 6.0], b.spans_def)
  end

  def test_min_and_max_are_frozen_so_a_caller_cannot_corrupt_the_box
    b = default_box
    assert(b.min.frozen?)
    assert(b.max.frozen?)
    assert(b.spans_def.frozen?)
  end
end

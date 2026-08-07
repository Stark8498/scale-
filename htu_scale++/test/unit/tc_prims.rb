# frozen_string_literal: true

require_relative '../support/su_stub'

# The batching law is the thing under test here: every shape must come out as
# independent GL_TRIANGLES or GL_LINES pairs, because a fan or a strip welds
# each batched shape to the next and paints a web across the viewport.
class TcPrims < Minitest::Test
  Prims = HtuScalePlusPlus::Render::Prims

  def setup
    HtuTest.reset!
  end

  # Shoelace over a triangle list — the invariant that catches a fan emitted
  # where independent triangles were promised, because a fan of the same
  # vertices covers a different area.
  def triangle_area_sum(flat)
    total = 0.0
    (flat.size / 6).times do |t|
      i = t * 6
      total += (((flat[i + 2] - flat[i]) * (flat[i + 5] - flat[i + 1])) -
                ((flat[i + 4] - flat[i]) * (flat[i + 3] - flat[i + 1]))).abs * 0.5
    end
    total
  end

  # ------------------------------------------------------------------ discs

  def test_disc_emits_independent_triangles
    flat = Prims.disc_tris(100.0, 100.0, 10.0, 16)
    assert_equal(16 * 6, flat.size, '6 floats per triangle, one per segment')
    assert(flat.all? { |v| v.is_a?(Float) && v.finite? })
  end

  def test_disc_area_approaches_the_circle
    flat = Prims.disc_tris(0.0, 0.0, 10.0, 64)
    assert_in_delta(Math::PI * 100.0, triangle_area_sum(flat), 1.0)
  end

  def test_disc_is_centred_where_asked
    flat = Prims.disc_tris(250.0, -50.0, 5.0, 8)
    xs = flat.each_slice(2).map(&:first)
    ys = flat.each_slice(2).map(&:last)
    assert_in_delta(250.0, (xs.min + xs.max) / 2.0, 1.0e-9)
    assert_in_delta(-50.0, (ys.min + ys.max) / 2.0, 1.0e-9)
  end

  # ------------------------------------------------------------- polylines

  def test_polyline_becomes_line_pairs
    open_line = Prims.polyline_to_lines([0.0, 0.0, 10.0, 0.0, 10.0, 10.0], false)
    assert_equal([0.0, 0.0, 10.0, 0.0, 10.0, 0.0, 10.0, 10.0], open_line)
  end

  def test_a_closed_polyline_gets_the_closing_segment
    closed = Prims.polyline_to_lines([0.0, 0.0, 10.0, 0.0, 10.0, 10.0], true)
    assert_equal(12, closed.size, '3 segments x 2 points x 2 coords')
    assert_equal([10.0, 10.0, 0.0, 0.0], closed.last(4))
  end

  def test_a_degenerate_polyline_yields_nothing
    assert_empty(Prims.polyline_to_lines([1.0, 2.0], true))
    assert_empty(Prims.polyline_to_lines([], false))
  end

  # ------------------------------------------------------------ rectangles

  def test_a_square_rounded_rect_has_the_right_area
    flat = Prims.rrect_tris(0.0, 0.0, 100.0, 40.0, 0.0, 4)
    assert_in_delta(4000.0, triangle_area_sum(flat), 1.0e-6)
  end

  def test_rounding_removes_area_from_the_corners
    square = triangle_area_sum(Prims.rrect_tris(0.0, 0.0, 100.0, 40.0, 0.0, 6))
    rounded = triangle_area_sum(Prims.rrect_tris(0.0, 0.0, 100.0, 40.0, 8.0, 6))
    assert_operator(rounded, :<, square)
    assert_operator(rounded, :>, square * 0.9)
  end

  # A radius larger than the shape is a stadium, not a crash or a
  # self-crossing outline — a short tooltip asks for exactly this.
  def test_the_corner_radius_is_clamped_to_the_shape
    flat = Prims.rrect_tris(0.0, 0.0, 40.0, 20.0, 999.0, 4)
    xs = flat.each_slice(2).map(&:first)
    assert_operator(xs.min, :>=, -1.0e-9)
    assert_operator(xs.max, :<=, 40.0 + 1.0e-9)
    assert_operator(triangle_area_sum(flat), :>, 0.0)
  end

  def test_a_negative_radius_is_treated_as_square
    assert_in_delta(triangle_area_sum(Prims.rrect_tris(0.0, 0.0, 50.0, 20.0, 0.0, 4)),
                    triangle_area_sum(Prims.rrect_tris(0.0, 0.0, 50.0, 20.0, -5.0, 4)))
  end

  def test_quad_tris_splits_into_two_triangles
    flat = Prims.quad_tris([[0.0, 0.0], [10.0, 0.0], [10.0, 10.0], [0.0, 10.0]])
    assert_equal(12, flat.size)
    assert_in_delta(100.0, triangle_area_sum(flat))
  end

  # ---------------------------------------------------------------- arrows

  def test_an_arrowhead_points_where_it_is_told
    flat = Prims.arrow_tris([100.0, 100.0], [1.0, 0.0], 8.0, 3.0)
    assert_equal(6, flat.size)
    assert_equal([100.0, 100.0], flat.first(2), 'the tip is the first vertex')
    assert_in_delta(92.0, flat[2])
    assert_in_delta(92.0, flat[4])
    assert_in_delta(8.0 * 6.0 / 2.0, triangle_area_sum(flat))
  end

  def test_an_unnormalised_direction_is_normalised
    long = Prims.arrow_tris([0.0, 0.0], [50.0, 0.0], 8.0, 3.0)
    unit = Prims.arrow_tris([0.0, 0.0], [1.0, 0.0], 8.0, 3.0)
    assert_equal(unit, long)
  end

  # A zero direction vector produces NaN through normalisation, and one NaN
  # reaching draw2d raises every frame and trips the breaker that draws
  # EVERYTHING. It has to die here.
  def test_a_degenerate_arrow_yields_nothing_rather_than_nan
    assert_empty(Prims.arrow_tris([0.0, 0.0], [0.0, 0.0], 8.0, 3.0))
    assert_empty(Prims.arrow_tris([Float::NAN, 0.0], [1.0, 0.0], 8.0, 3.0))
  end

  # ------------------------------------------------------------ disc glyph

  def test_the_disc_glyph_has_a_fill_a_ring_and_a_cross
    glyph = Prims.disc_glyph(100.0, 100.0, 12.0, 16)
    assert_equal(16 * 6, glyph[:fill].size, '16 triangles x 6 floats')
    assert_equal(16 * 4, glyph[:outline].size, 'closed ring: 16 segments x 4 floats')
    assert_equal(8, glyph[:spokes].size, '2 spokes x 4 floats')
    assert(glyph[:fill].all? { |v| v.finite? })
  end

  # `size` is the DIAMETER, and both spokes span it: a cross inset inside the
  # disc reads as a speck rather than a crosshair.
  def test_the_disc_is_centred_and_sized_as_asked
    glyph = Prims.disc_glyph(50.0, 60.0, 20.0, 32)
    xs = glyph[:outline].each_slice(2).map(&:first)
    ys = glyph[:outline].each_slice(2).map(&:last)
    assert_in_delta(50.0, (xs.min + xs.max) / 2.0)
    assert_in_delta(60.0, (ys.min + ys.max) / 2.0)
    assert_in_delta(20.0, xs.max - xs.min, 0.1)
    assert_in_delta(20.0, ys.max - ys.min, 0.1)
    assert_equal([40.0, 60.0, 60.0, 60.0, 50.0, 50.0, 50.0, 70.0], glyph[:spokes])
  end

  # The fill must actually cover the ring it is drawn under, or the handle is a
  # coloured annulus with the viewport showing through the middle.
  def test_the_fill_area_is_the_disc_it_claims_to_be
    glyph = Prims.disc_glyph(0.0, 0.0, 20.0, 64)
    assert_in_delta(Math::PI * 100.0, triangle_area_sum(glyph[:fill]), 1.0)
  end

  # -------------------------------------------------------------- box edges

  def test_a_box_has_twelve_edges
    corners = (0..7).map { |i| [i * 10.0, i * 5.0] }
    flat = Prims.box_edges(corners)
    assert_equal(12 * 4, flat.size)
  end

  def test_every_pair_of_box_edge_indices_differs_by_one_bit
    assert_equal(12, Prims::BOX_EDGE_INDICES.size)
    Prims::BOX_EDGE_INDICES.each do |a, b|
      difference = a ^ b
      assert_equal(1, [1, 2, 4].count { |bit| difference == bit },
                   "#{a}-#{b} is not a cube edge")
    end
  end

  # A corner behind the camera projects to nil. Dropping only the edges that
  # touch it keeps the rest of the silhouette on screen, which is far better
  # than either crashing or drawing a line to (0,0).
  def test_an_unprojectable_corner_drops_only_its_own_edges
    corners = (0..7).map { |i| [i * 10.0, i * 5.0] }
    corners[0] = nil
    flat = Prims.box_edges(corners)
    assert_equal(9 * 4, flat.size, 'corner 0 touches exactly 3 edges')
  end

  def test_a_non_finite_corner_is_dropped_too
    corners = (0..7).map { |i| [i * 10.0, i * 5.0] }
    corners[3] = [Float::INFINITY, 0.0]
    assert_equal(9 * 4, Prims.box_edges(corners).size)
  end
end

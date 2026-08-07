# frozen_string_literal: true

require_relative '../support/su_stub'

# Render::Text::Flatten — glyph commands to closed polygonal contours.
#
# The flattener is the one part of the text pipeline with an exact reference to
# be checked against: a Bezier's value at any t is a closed-form expression, so
# every assertion here is against arithmetic rather than against a picture.
class TcFlatten < Minitest::Test
  Flatten = HtuScalePlusPlus::Render::Text::Flatten
  Font = HtuScalePlusPlus::Render::Text::Font

  SQUARE = [['M', 0, 0], ['L', 100, 0], ['L', 100, 100], ['L', 0, 100], ['Z']].freeze

  def setup
    HtuTest.reset!
    Font.forget!
  end

  def teardown
    Font.forget!
  end

  def points(flat)
    (0...(flat.size / 2)).map { |i| [flat[i * 2], flat[(i * 2) + 1]] }
  end

  # ------------------------------------------------------------- the basics

  def test_a_square_comes_back_as_four_points
    contours = Flatten.contours(SQUARE, 1.0)
    assert_equal(1, contours.size)
    assert_equal([[0.0, 0.0], [100.0, 0.0], [100.0, 100.0], [0.0, 100.0]],
                 points(contours.first))
  end

  # The closing point is implicit. Both consumers wrap with a modulo, and a
  # repeated vertex is a zero-length edge — which the tessellator would then
  # have to special-case in the middle of its winding walk.
  def test_the_closing_point_is_not_repeated
    contours = Flatten.contours(SQUARE + [['L', 0, 0], ['Z']], 1.0)
    assert_equal(4, contours.first.size / 2)
  end

  def test_two_subpaths_come_back_as_two_contours
    cmds = SQUARE + [['M', 200, 0], ['L', 300, 0], ['L', 300, 100], ['Z']]
    assert_equal(2, Flatten.contours(cmds, 1.0).size)
  end

  def test_a_subpath_left_unclosed_is_still_emitted
    cmds = [['M', 0, 0], ['L', 100, 0], ['L', 100, 100]]
    assert_equal(1, Flatten.contours(cmds, 1.0).size)
  end

  def test_a_degenerate_subpath_is_dropped
    cmds = [['M', 0, 0], ['L', 10, 0], ['Z'], ['M', 50, 50], ['L', 60, 60], ['L', 70, 70], ['Z']]
    # Two points is not a contour, and three COLLINEAR points enclose nothing —
    # but they are still three points, so it is the tessellator that discards
    # them, on area. This module only refuses what cannot be a ring at all.
    assert_equal(1, Flatten.contours(cmds, 1.0).size)
  end

  def test_nothing_at_all_is_not_an_error
    assert_empty(Flatten.contours([], 1.0))
    assert_empty(Flatten.contours(nil, 1.0))
  end

  def test_a_lone_moveto_produces_nothing
    assert_empty(Flatten.contours([['M', 5, 5], ['Z']], 1.0))
  end

  # A stray L before any M has no current point. Dropping it silently is the
  # right answer: the alternative is inventing an origin at (0,0) and drawing a
  # spike from the corner of the em square.
  def test_a_segment_before_any_moveto_is_ignored
    assert_empty(Flatten.contours([['L', 10, 10], ['L', 20, 20], ['L', 0, 20]], 1.0))
  end

  # ---------------------------------------------------------------- curves

  def test_a_quadratic_lands_exactly_on_its_endpoint
    cmds = [['M', 0, 0], ['Q', 50, 100, 100, 0], ['L', 100, -50], ['Z']]
    flat = Flatten.contours(cmds, 0.01).first
    assert_in_delta(100.0, flat[-4], 1.0e-9)
    assert_in_delta(-50.0, flat[-1], 1.0e-9)
  end

  # Every generated point must lie ON the curve, not merely near it. A
  # subdivision that drifts is a subdivision that will drift further at a
  # tighter tolerance, and the tolerance is what the bucket varies.
  def test_every_generated_point_is_on_the_quadratic
    cmds = [['M', 0, 0], ['Q', 50, 100, 100, 0], ['Z']]
    flat = Flatten.contours(cmds, 0.05).first
    n = flat.size / 2
    assert_operator(n, :>, 4, 'this tolerance should have subdivided')
    1.upto(n - 1) do |i|
      t = i.to_f / (n - 1)
      mt = 1.0 - t
      x = (mt * mt * 0.0) + (2 * mt * t * 50.0) + (t * t * 100.0)
      y = (mt * mt * 0.0) + (2 * mt * t * 100.0) + (t * t * 0.0)
      assert_in_delta(x, flat[i * 2], 1.0e-9)
      assert_in_delta(y, flat[(i * 2) + 1], 1.0e-9)
    end
  end

  def test_every_generated_point_is_on_the_cubic
    cmds = [['M', 0, 0], ['C', 0, 100, 100, 100, 100, 0], ['Z']]
    flat = Flatten.contours(cmds, 0.05).first
    n = flat.size / 2
    1.upto(n - 1) do |i|
      t = i.to_f / (n - 1)
      mt = 1.0 - t
      x = (3 * mt * t * t * 100.0) + (t * t * t * 100.0)
      y = (3 * mt * mt * t * 100.0) + (3 * mt * t * t * 100.0)
      assert_in_delta(x, flat[i * 2], 1.0e-9)
      assert_in_delta(y, flat[(i * 2) + 1], 1.0e-9)
    end
  end

  def test_a_tighter_tolerance_buys_more_points
    cmds = [['M', 0, 0], ['Q', 50, 100, 100, 0], ['Z']]
    coarse = Flatten.contours(cmds, 20.0).first.size
    fine = Flatten.contours(cmds, 0.05).first.size
    assert_operator(fine, :>, coarse)
  end

  # The bucket can go as low as 12 and the tolerance is inversely proportional
  # to it, so the coarse end is reachable in a real session. It has to stay a
  # chord, not collapse.
  def test_a_hopeless_tolerance_still_yields_the_chord
    cmds = [['M', 0, 0], ['Q', 50, 100, 100, 0], ['L', 100, -20], ['Z']]
    flat = Flatten.contours(cmds, 1.0e6).first
    assert_equal(3, flat.size / 2)
  end

  def test_subdivision_is_capped
    cmds = [['M', 0, 0], ['Q', 500, 100_000, 1000, 0], ['Z']]
    flat = Flatten.contours(cmds, 1.0e-9).first
    assert_operator(flat.size / 2, :<=, Flatten::MAX_STEPS + 1)
  end

  # A zero or negative tolerance would divide by zero inside #steps and put a
  # NaN in the vertex stream, where it would silently poison the winding
  # arithmetic downstream rather than raising anywhere near here.
  def test_a_zero_tolerance_does_not_produce_nan
    flat = Flatten.contours([['M', 0, 0], ['Q', 50, 100, 100, 0], ['Z']], 0.0).first
    assert(flat.all?(&:finite?))
    flat = Flatten.contours([['M', 0, 0], ['Q', 50, 100, 100, 0], ['Z']], -5.0).first
    assert(flat.all?(&:finite?))
  end

  # -------------------------------------------------------------- dedup

  def test_repeated_vertices_are_collapsed
    cmds = [['M', 0, 0], ['L', 0, 0], ['L', 100, 0], ['L', 100, 0], ['L', 50, 80], ['Z']]
    assert_equal(3, Flatten.contours(cmds, 1.0).first.size / 2)
  end

  # Deliberately NOT scale-aware: a font unit is a real distance and shortening
  # a stem by one is a visible change to the letterform. Only exact repeats go.
  def test_a_short_but_real_segment_survives
    cmds = [['M', 0, 0], ['L', 100, 0], ['L', 100, 1], ['L', 0, 1], ['Z']]
    assert_equal(4, Flatten.contours(cmds, 1.0).first.size / 2)
  end

  # -------------------------------------------------------- loop_lines

  def test_a_closed_loop_yields_one_segment_per_edge
    lines = Flatten.loop_lines([0.0, 0.0, 10.0, 0.0, 10.0, 10.0])
    assert_equal([0.0, 0.0, 10.0, 0.0,
                  10.0, 0.0, 10.0, 10.0,
                  10.0, 10.0, 0.0, 0.0], lines)
  end

  def test_an_open_polyline_does_not_close
    lines = Flatten.loop_lines([0.0, 0.0, 10.0, 0.0, 10.0, 10.0], false)
    assert_equal(2, lines.size / 4)
  end

  def test_a_single_point_is_not_a_line
    assert_empty(Flatten.loop_lines([1.0, 2.0]))
    assert_empty(Flatten.loop_lines([]))
  end

  # Prims is L4 and the glyph cache is L1, so the cache cannot call it. One
  # implementation, reached by two names — if these ever disagree, one of the
  # two has grown a copy (D61).
  def test_prims_and_flatten_agree
    square = [0.0, 0.0, 10.0, 0.0, 10.0, 10.0, 0.0, 10.0]
    assert_equal(Flatten.loop_lines(square, true),
                 HtuScalePlusPlus::Render::Prims.polyline_to_lines(square, true))
    assert_equal(Flatten.loop_lines(square, false),
                 HtuScalePlusPlus::Render::Prims.polyline_to_lines(square, false))
  end

  # -------------------------------------------------------- the real asset

  def test_every_glyph_in_the_asset_flattens_to_finite_closed_contours
    font = Font.default
    assert(font.available?, font.load_error.to_s)
    inkless = []
    font.chars.each do |char|
      cmds = font.commands(char)
      if cmds.nil? || cmds.empty?
        inkless << char
        next
      end
      contours = Flatten.contours(cmds, 0.35 / 30.0 * font.units_per_em)
      refute_empty(contours, "#{char.inspect} has commands but flattened to nothing")
      contours.each do |c|
        assert_operator(c.size / 2, :>=, 3, "#{char.inspect} produced a ring of #{c.size / 2}")
        assert(c.all?(&:finite?), "#{char.inspect} produced a non-finite coordinate")
      end
    end
    assert_equal([' '], inkless, 'only the space has no ink')
  end

  # Curves are quadratic-only in TrueType, so the C branch is dead on the
  # shipped asset. That is a fact about the asset, not about the flattener, and
  # if a CFF font is ever substituted this is the line that will say so.
  def test_the_shipped_asset_is_quadratic_only
    font = Font.default
    kinds = font.chars.flat_map { |c| (font.commands(c) || []).map(&:first) }.uniq.sort
    assert_equal(%w[L M Q Z], kinds)
  end
end

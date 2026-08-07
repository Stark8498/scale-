# frozen_string_literal: true

require_relative '../support/su_stub'

# Render::Text::Tess — THE risk #4 harness.
#
# Hand-rolled computational geometry has no compiler to catch it and no obvious
# way to eyeball the result, and its failure modes are quiet: a spilled span
# thickens a stem, a dropped one thins it, an unhandled counter fills a letter
# solid. So the tessellator is checked against TWO oracles that share no code
# with it.
#
#   1. AREA. For a contour set with no self-crossings, the region the winding
#      rule describes has exactly the shoelace area, and the emitted trapezoids
#      must sum to it. Exact, not approximate — machine epsilon, not a percent.
#      266 of the asset's 602 glyph-by-bucket combinations qualify.
#
#   2. MEMBERSHIP. For the other 336, and for every glyph again, a point is
#      inside iff the winding number computed straight off the contours is
#      non-zero. That oracle is a dozen lines, is obviously right, and knows
#      nothing about bands or trapezoids. Twenty thousand interior points must
#      agree.
#
# Together they catch a spill, a drop, a lost counter and a mis-wound overlap,
# which is the whole space of ways this file can be wrong.
class TcTess < Minitest::Test
  Tess = HtuScalePlusPlus::Render::Text::Tess
  Flatten = HtuScalePlusPlus::Render::Text::Flatten
  Font = HtuScalePlusPlus::Render::Text::Font

  BUCKETS = [12, 15, 19, 24, 30, 38, 48].freeze

  def setup
    HtuTest.reset!
    Font.forget!
  end

  def teardown
    Font.forget!
  end

  # ------------------------------------------------------------------ oracles

  def ring(*pairs)
    pairs.flatten.map(&:to_f)
  end

  def square(x, y, w, h)
    ring(x, y, x + w, y, x + w, y + h, x, y + h)
  end

  # Reversed: opposite winding, which is what makes a ring a hole.
  def hole(x, y, w, h)
    ring(x, y, x, y + h, x + w, y + h, x + w, y)
  end

  def area(quads)
    total = 0.0
    i = 0
    while i < quads.size - 7
      4.times do |k|
        j = (k + 1) % 4
        total += (quads[i + (k * 2)] * quads[i + (j * 2) + 1]) -
                 (quads[i + (j * 2)] * quads[i + (k * 2) + 1])
      end
      i += 8
    end
    (total * 0.5).abs
  end

  def shoelace(contours)
    contours.map { |c| Tess.signed_area(c) }.sum.abs
  end

  # ORACLE 2. Nonzero winding, straight off the contours, by ray casting.
  def inside?(contours, x, y)
    w = 0
    contours.each do |c|
      n = c.size / 2
      n.times do |i|
        j = (i + 1) % n
        x0 = c[i * 2]
        y0 = c[(i * 2) + 1]
        x1 = c[j * 2]
        y1 = c[(j * 2) + 1]
        side = ((x1 - x0) * (y - y0)) - ((x - x0) * (y1 - y0))
        if y0 <= y
          w += 1 if y1 > y && side.positive?
        elsif y1 <= y && side.negative?
          w -= 1
        end
      end
    end
    !w.zero?
  end

  def covered?(quads, x, y)
    i = 0
    while i < quads.size - 7
      return true if in_quad?(quads, i, x, y)

      i += 8
    end
    false
  end

  # ON_EDGE, not zero. A trapezoid whose top or bottom collapses to a point has
  # a zero-length side, and the cross product against it comes out as float
  # noise of arbitrary sign — 1e-13 on coordinates that run to 1000. Treating
  # that as "outside" would make the oracle reject correct triangles.
  ON_EDGE = 1.0e-6

  def in_quad?(q, i, x, y)
    pos = false
    neg = false
    4.times do |k|
      j = (k + 1) % 4
      d = ((q[i + (j * 2)] - q[i + (k * 2)]) * (y - q[i + (k * 2) + 1])) -
          ((q[i + (j * 2) + 1] - q[i + (k * 2) + 1]) * (x - q[i + (k * 2)]))
      pos ||= d > ON_EDGE
      neg ||= d < -ON_EDGE
    end
    !(pos && neg)
  end

  # Samples this close to an edge are float noise, not information.
  def near_edge?(contours, x, y, d)
    limit = d * d
    contours.each do |c|
      n = c.size / 2
      n.times do |i|
        j = (i + 1) % n
        return true if segment_d2(c, i, j, x, y) < limit
      end
    end
    false
  end

  def segment_d2(c, i, j, px, py)
    x0 = c[i * 2]
    y0 = c[(i * 2) + 1]
    dx = c[j * 2] - x0
    dy = c[(j * 2) + 1] - y0
    len = (dx * dx) + (dy * dy)
    t = len.zero? ? 0.0 : (((px - x0) * dx) + ((py - y0) * dy)) / len
    t = 0.0 if t.negative?
    t = 1.0 if t > 1.0
    ((px - x0 - (t * dx))**2) + ((py - y0 - (t * dy))**2)
  end

  def self_crossing?(contours)
    edges = contours.flat_map do |c|
      n = c.size / 2
      (0...n).map { |i| j = (i + 1) % n; [c[i * 2], c[(i * 2) + 1], c[j * 2], c[(j * 2) + 1]] }
    end
    edges.each_with_index do |a, i|
      edges.each_with_index { |b, j| return true if j > i && proper_cross?(a, b) }
    end
    false
  end

  def proper_cross?(a, b)
    d1 = orient(b, a[0], a[1])
    d2 = orient(b, a[2], a[3])
    d3 = orient(a, b[0], b[1])
    d4 = orient(a, b[2], b[3])
    straddles?(d1, d2) && straddles?(d3, d4)
  end

  def straddles?(a, b)
    (a.positive? && b.negative?) || (a.negative? && b.positive?)
  end

  def orient(e, px, py)
    ((e[2] - e[0]) * (py - e[1])) - ((e[3] - e[1]) * (px - e[0]))
  end

  # -------------------------------------------------------------- primitives

  def test_a_square_is_one_trapezoid
    quads = Tess.quads([square(0, 0, 10, 10)])
    assert_equal(1, quads.size / 8)
    assert_in_delta(100.0, area(quads), 1.0e-9)
  end

  def test_a_triangle_is_one_trapezoid_with_a_collapsed_side
    quads = Tess.quads([ring(0, 0, 10, 0, 5, 10)])
    assert_in_delta(50.0, area(quads), 1.0e-9)
  end

  def test_orientation_does_not_matter
    cw = Tess.quads([ring(0, 0, 0, 10, 10, 10, 10, 0)])
    ccw = Tess.quads([square(0, 0, 10, 10)])
    assert_in_delta(area(cw), area(ccw), 1.0e-9)
    assert_in_delta(100.0, area(cw), 1.0e-9)
  end

  # ------------------------------------------------------------------- holes

  # The counter, done by the winding rule rather than by bridging: the hole is
  # simply wound the other way and the scanline walks straight past it.
  def test_a_square_with_a_square_hole_loses_exactly_the_hole
    quads = Tess.quads([square(0, 0, 100, 100), hole(40, 40, 20, 20)])
    assert_in_delta(100 * 100 - (20 * 20), area(quads), 1.0e-9)
  end

  def test_the_hole_is_actually_empty
    quads = Tess.quads([square(0, 0, 100, 100), hole(40, 40, 20, 20)])
    refute(covered?(quads, 50.0, 50.0), 'the counter got filled in')
    assert(covered?(quads, 20.0, 50.0), 'the ring around it did not')
    assert(covered?(quads, 80.0, 50.0))
    assert(covered?(quads, 50.0, 20.0))
    assert(covered?(quads, 50.0, 80.0))
  end

  def test_two_holes_in_one_outer
    quads = Tess.quads([square(0, 0, 100, 100), hole(10, 40, 20, 20), hole(70, 40, 20, 20)])
    assert_in_delta(10_000 - 800, area(quads), 1.0e-9)
    refute(covered?(quads, 20.0, 50.0))
    refute(covered?(quads, 80.0, 50.0))
    assert(covered?(quads, 50.0, 50.0))
  end

  # 'i' and '=' and '%': separate outers, no containment between them.
  def test_two_disjoint_outers
    quads = Tess.quads([square(0, 0, 10, 10), square(50, 0, 10, 10)])
    assert_in_delta(200.0, area(quads), 1.0e-9)
    refute(covered?(quads, 30.0, 5.0), 'the gap between them got welded shut')
  end

  # A hole inside a hole is solid again. Nothing in the shipped subset does
  # this, but the rule that produces it is the same rule that gets '%' right.
  def test_a_hole_inside_a_hole_is_ink_again
    quads = Tess.quads([square(0, 0, 100, 100), hole(20, 20, 60, 60), square(40, 40, 20, 20)])
    assert_in_delta(10_000 - 3600 + 400, area(quads), 1.0e-9)
    assert(covered?(quads, 50.0, 50.0))
    refute(covered?(quads, 30.0, 50.0))
  end

  # --------------------------------------------------------------- overlap

  # THE case that killed ear clipping. Two overlapping squares are ONE region
  # of ink, not two: the shared middle must be filled once, and the outline of
  # the union must be right.
  def test_overlapping_outers_are_a_union_not_a_double_count
    quads = Tess.quads([square(0, 0, 100, 100), square(50, 0, 100, 100)])
    assert_in_delta(150 * 100, area(quads), 1.0e-9, 'the overlap was counted twice')
    assert(covered?(quads, 75.0, 50.0))
    assert(covered?(quads, 140.0, 50.0))
    refute(covered?(quads, 160.0, 50.0))
  end

  # Nunito's '1' in miniature: a stem with a flag spliced through it, one
  # contour, crossing itself. Ear clipping stalls on this shape; the winding
  # rule does not notice. Checked against oracle 2 rather than against named
  # lobes, because "which lobe" is exactly the thing under test.
  def test_a_self_crossing_contour_is_resolved_by_winding
    flagged_stem = ring(40, 0, 60, 0, 60, 100, 20, 60, 30, 50, 100, 80)
    quads = Tess.quads([flagged_stem])
    assert(quads.all?(&:finite?))
    refute_empty(quads)
    checked = 0
    40.times do |gx|
      40.times do |gy|
        x = (gx + 0.5) * 2.6
        y = (gy + 0.5) * 2.6
        next if near_edge?([flagged_stem], x, y, 1.5)

        checked += 1
        assert_equal(inside?([flagged_stem], x, y), covered?(quads, x, y),
                     "disagreement at (#{x.round(1)}, #{y.round(1)})")
      end
    end
    assert_operator(checked, :>, 500)
  end

  # ---------------------------------------------------------------- refusals

  def test_nothing_is_not_an_error
    assert_empty(Tess.quads([]))
    assert_empty(Tess.quads(nil))
  end

  def test_a_zero_area_ring_produces_nothing
    assert_empty(Tess.quads([ring(0, 0, 10, 0, 20, 0)]))
    assert_empty(Tess.quads([ring(0, 0, 10, 10, 20, 20)]))
  end

  def test_a_horizontal_sliver_produces_nothing
    assert_empty(Tess.quads([ring(0, 0, 100, 0, 100, 0, 0, 0)]))
  end

  # It is called from inside a draw callback. There is no frame in which
  # raising is better than drawing a slightly wrong letter.
  def test_garbage_does_not_raise
    assert_empty(Tess.quads([[Float::NAN, 0.0, 1.0, 1.0, 2.0, 0.0]]))
    assert_empty(Tess.quads([%w[a b c d e f]]))
  end

  # ------------------------------------------------------- the shipped asset

  def each_glyph
    font = Font.default
    assert(font.available?, font.load_error.to_s)
    font.chars.each do |char|
      cmds = font.commands(char)
      next if cmds.nil? || cmds.empty?

      yield char, cmds, font.units_per_em
    end
  end

  def contours_for(cmds, upem, bucket)
    Flatten.contours(cmds, HtuScalePlusPlus::Metrics::GLYPH_TOL_PX / bucket.to_f * upem)
  end

  # ORACLE 1, over every glyph at every bucket the extension can ask for.
  def test_area_is_conserved_for_every_simple_glyph_at_every_bucket
    exact = 0
    crossing = 0
    each_glyph do |char, cmds, upem|
      BUCKETS.each do |bucket|
        contours = contours_for(cmds, upem, bucket)
        next if contours.empty?

        got = area(Tess.quads(contours))
        want = shoelace(contours)
        if (got - want).abs <= want * 1.0e-9
          exact += 1
          next
        end
        # Differing is allowed only for a contour set that crosses itself, and
        # then only DOWNWARD: shoelace counts an overlap twice, so it can over-
        # report and never under-report. Ink appearing that the contours never
        # asked for shows up here, and so does a glyph that quietly lost a span.
        crossing += 1
        assert_operator(got, :<, want,
                        "#{char.inspect} at #{bucket}px covers more than its contours")
        assert(self_crossing?(contours),
               "#{char.inspect} at #{bucket}px lost area with no overlap to explain it")
      end
    end
    assert_operator(exact, :>, 200, 'the exact leg stopped covering anything')
    assert_operator(crossing, :>, 100, 'the asset stopped exercising the overlap leg')
  end

  # ORACLE 2, over every glyph. This is the assertion that would have caught
  # 'e': ear clipping left a fifth of the letter unfilled and no area identity
  # could say so, because 'e' self-overlaps and shoelace over-reports it.
  def test_every_glyph_covers_exactly_the_region_the_winding_rule_describes
    tested = 0
    each_glyph do |char, cmds, upem|
      contours = contours_for(cmds, upem, 30)
      next if contours.empty?

      quads = Tess.quads(contours)
      refute_empty(quads, "#{char.inspect} tessellated to nothing")
      xs = contours.flat_map { |c| (0...(c.size / 2)).map { |i| c[i * 2] } }
      ys = contours.flat_map { |c| (0...(c.size / 2)).map { |i| c[(i * 2) + 1] } }
      14.times do |gx|
        14.times do |gy|
          x = xs.min + ((gx + 0.5) / 14.0 * (xs.max - xs.min))
          y = ys.min + ((gy + 0.5) / 14.0 * (ys.max - ys.min))
          next if near_edge?(contours, x, y, 1.5)

          tested += 1
          assert_equal(inside?(contours, x, y), covered?(quads, x, y),
                       "#{char.inspect} disagrees at (#{x.round(1)}, #{y.round(1)})")
        end
      end
    end
    assert_operator(tested, :>, 10_000, 'the grid stopped sampling anything')
  end

  # Every counter in the subset, named. If a change to the flattener or the
  # winding walk fills one in, the letter becomes a blob and this says which.
  # Every counter in the subset, named, at a point inside it that is as far
  # from the ink as the counter allows. Oracle 2 would catch a filled counter
  # too, but it would report a coordinate; this reports a letter.
  COUNTERS = {
    '0' => [306, 359], '4' => [288, 310], '6' => [325, 226], '8' => [307, 201],
    '9' => [288, 479], 'a' => [258, 147], 'b' => [307, 237], 'd' => [293, 249],
    'e' => [291, 351], 'g' => [295, 264], 'o' => [294, 257], 'p' => [307, 230],
    'q' => [293, 253], 'A' => [365, 346], 'B' => [308, 206], 'D' => [385, 311],
    'O' => [385, 359], 'P' => [330, 485], 'Q' => [385, 357], 'R' => [322, 485]
  }.freeze

  def test_no_counter_is_filled_in
    font = Font.default
    COUNTERS.each do |char, (x, y)|
      contours = contours_for(font.commands(char), font.units_per_em, 30)
      refute(inside?(contours, x.to_f, y.to_f),
             "#{char.inspect}: the pinned point is not in a counter any more")
      refute(covered?(Tess.quads(contours), x.to_f, y.to_f),
             "#{char.inspect}'s counter is filled in")
    end
  end

  # A trapezoid whose sides cross renders as a bowtie: a visible X through a
  # letter. The band splits at every edge crossing precisely to prevent it.
  def test_no_emitted_trapezoid_is_twisted
    each_glyph do |char, cmds, upem|
      quads = Tess.quads(contours_for(cmds, upem, 30))
      i = 0
      while i < quads.size - 7
        assert_operator(quads[i], :<=, quads[i + 2] + 1.0e-9, "#{char.inspect} twisted on top")
        assert_operator(quads[i + 6], :<=, quads[i + 4] + 1.0e-9,
                        "#{char.inspect} twisted on the bottom")
        i += 8
      end
    end
  end

  # Bands share their boundary y exactly, and both sides evaluate the same edge
  # with the same expression, so the vertices are bit-identical. If they ever
  # stop being, hairline gaps appear across every letter at some zoom levels.
  def test_adjacent_bands_meet_exactly
    quads = Tess.quads([ring(0, 0, 100, 0, 100, 40, 60, 90, 0, 60)])
    tops = {}
    bottoms = {}
    i = 0
    while i < quads.size - 7
      tops[quads[i + 1]] = [quads[i], quads[i + 2]]
      bottoms[quads[i + 5]] = [quads[i + 6], quads[i + 4]]
      i += 8
    end
    (tops.keys & bottoms.keys).each do |y|
      assert_equal(bottoms[y], tops[y], "a seam opened at y=#{y}")
    end
    refute_empty(tops.keys & bottoms.keys, 'this shape should have had several bands')
  end
end

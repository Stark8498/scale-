# frozen_string_literal: true

require_relative '../support/su_stub'

# There is no SketchUp API that can hit-test our own draw2d output, so this
# registry IS the hit testing. Every "the button did nothing" and every "I
# grabbed the wrong handle" bug lives here.
class TcHitRegions < Minitest::Test
  HitRegions = HtuScalePlusPlus::UI2D::HitRegions

  def setup
    HtuTest.reset!
    @registry = HitRegions.new
  end

  def circle(id, z, cx, cy, r, enabled: true)
    @registry.circle(:kind => :handle, :id => id, :payload => id, :z => z,
                     :cx => cx, :cy => cy, :r => r, :enabled => enabled)
  end

  def test_a_circle_hit_is_inclusive_of_its_edge
    circle(:a, 60, 100.0, 100.0, 10.0)
    assert_equal(:a, @registry.hit(100.0, 100.0).id)
    assert_equal(:a, @registry.hit(110.0, 100.0).id, 'exactly on the radius')
    assert_nil(@registry.hit(110.1, 100.0))
  end

  def test_a_rect_hit_is_inclusive_of_its_edges
    @registry.rect(:kind => :button, :id => :b, :payload => nil, :z => 80,
                   :x => 10.0, :y => 20.0, :w => 30.0, :h => 40.0)
    assert_equal(:b, @registry.hit(10.0, 20.0).id)
    assert_equal(:b, @registry.hit(40.0, 60.0).id)
    assert_nil(@registry.hit(9.9, 20.0))
    assert_nil(@registry.hit(40.1, 60.0))
  end

  def test_the_highest_z_wins_regardless_of_insertion_order
    circle(:below, 10, 100.0, 100.0, 20.0)
    circle(:above, 90, 100.0, 100.0, 20.0)
    assert_equal(:above, @registry.hit(100.0, 100.0).id)

    other = HitRegions.new
    other.circle(:kind => :x, :id => :above, :payload => nil, :z => 90,
                 :cx => 100.0, :cy => 100.0, :r => 20.0)
    other.circle(:kind => :x, :id => :below, :payload => nil, :z => 10,
                 :cx => 100.0, :cy => 100.0, :r => 20.0)
    assert_equal(:above, other.hit(100.0, 100.0).id)
  end

  # Hud paints later layers on top, so on a z tie the later insertion is the
  # one the user can see — and therefore the one they mean.
  def test_a_z_tie_breaks_toward_the_later_insertion
    circle(:first, 60, 100.0, 100.0, 20.0)
    circle(:second, 60, 100.0, 100.0, 20.0)
    assert_equal(:second, @registry.hit(100.0, 100.0).id)
  end

  def test_disabled_entries_are_skipped_but_still_findable
    circle(:off, 90, 100.0, 100.0, 20.0, :enabled => false)
    circle(:on, 10, 100.0, 100.0, 20.0)
    assert_equal(:on, @registry.hit(100.0, 100.0).id)
    assert_equal(:off, @registry.hit_any(100.0, 100.0).id,
                 'hit_any must see disabled entries — that is how a tooltip ' \
                 'explains WHY a button is disabled')
  end

  def test_nothing_under_the_cursor_returns_nil
    circle(:a, 60, 100.0, 100.0, 10.0)
    assert_nil(@registry.hit(500.0, 500.0))
    assert_nil(@registry.hit_any(500.0, 500.0))
  end

  # A dimension label's box rotates with the text, so it arrives wound either
  # way depending on which side of the model the camera is on. A test that
  # assumed one winding would go dead on exactly the labels the user turned
  # the model round to read.
  def test_quad_hit_testing_is_winding_agnostic
    ccw = [[0.0, 0.0], [100.0, 0.0], [100.0, 50.0], [0.0, 50.0]]
    cw = ccw.reverse
    [ccw, cw].each_with_index do |pts, i|
      registry = HitRegions.new
      registry.quad(:kind => :dim_label, :id => :d, :payload => nil, :z => 50,
                    :pts => pts)
      refute_nil(registry.hit(50.0, 25.0), "winding #{i}: centre should hit")
      assert_nil(registry.hit(150.0, 25.0), "winding #{i}: outside should miss")
    end
  end

  def test_a_rotated_quad_hits_only_inside_itself
    # A diamond: the corners of its bounding box must NOT hit.
    diamond = [[100.0, 50.0], [150.0, 100.0], [100.0, 150.0], [50.0, 100.0]]
    @registry.quad(:kind => :dim_label, :id => :d, :payload => nil, :z => 50,
                   :pts => diamond)
    refute_nil(@registry.hit(100.0, 100.0))
    assert_nil(@registry.hit(55.0, 55.0), 'a bounding-box corner is outside the diamond')
  end

  def test_clear_empties_the_registry
    circle(:a, 60, 100.0, 100.0, 10.0)
    assert_equal(1, @registry.size)
    @registry.clear!
    assert_equal(0, @registry.size)
    assert(@registry.empty?)
    assert_nil(@registry.hit(100.0, 100.0))
  end

  def test_entries_carry_their_payload_back
    handle = Object.new
    @registry.circle(:kind => :handle, :id => :c_111, :payload => handle, :z => 60,
                     :cx => 10.0, :cy => 10.0, :r => 5.0)
    entry = @registry.hit(10.0, 10.0)
    assert_same(handle, entry.payload)
    assert_equal(:handle, entry.kind)
    assert_equal(:c_111, entry.id)
  end

end

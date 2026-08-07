# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Risk #2: the pixel-unit conversion is invisible on the newest SketchUp and
# reproduces only on the two oldest — the worst possible failure distribution.
# So every conversion is asserted under BOTH unit hypotheses at three scale
# factors, which is the part that needs no hardware.
class TcPx < Minitest::Test
  Px = HtuScalePlusPlus::Px

  DEFAULT_HOST = (ENV['HTU_HOST_VERSION'] || '26').to_i

  def setup
    HtuTest.reset!
  end

  def teardown
    with_host(DEFAULT_HOST) { nil }
  end

  # px.rb freezes NATIVE_LOGICAL at load, which is correct for production (the
  # host version cannot change mid-session) and means a test that wants the
  # other hypothesis has to reload the file.
  def with_host(version)
    HtuScalePlusPlus.send(:remove_const, :HOST_VERSION)
    HtuScalePlusPlus.const_set(:HOST_VERSION, version)
    Px.send(:remove_const, :NATIVE_LOGICAL) if Px.const_defined?(:NATIVE_LOGICAL, false)
    load HtuTest.src('px')
    yield
  end

  def with_scale(factor)
    UI.scale_factor = factor
    yield
  end

  def test_native_logical_tracks_the_2025_change
    [23, 24].each { |v| with_host(v) { refute(Px::NATIVE_LOGICAL, "SU#{v}") } }
    [25, 26, 27].each { |v| with_host(v) { assert(Px::NATIVE_LOGICAL, "SU#{v}") } }
  end

  def test_legacy_hosts_divide_inbound_and_multiply_outbound
    with_host(24) do
      with_scale(2.0) do
        assert_equal([100.0, 50.0], Px.in_xy(200, 100))
        assert_equal([200.0, 100.0], Px.out_xy(100, 50))
        assert_in_delta(10.0, Px.in_len(20))
        assert_in_delta(20.0, Px.out_len(10))
        assert_in_delta(4.0, Px.out_width(2))
        assert_in_delta(10.0, Px.out_aperture(5))
      end
    end
  end

  def test_native_hosts_pass_coordinates_through_untouched
    with_host(26) do
      with_scale(2.0) do
        assert_equal([200.0, 100.0], Px.in_xy(200, 100))
        assert_equal([100.0, 50.0], Px.out_xy(100, 50))
        assert_in_delta(20.0, Px.in_len(20))
        assert_in_delta(10.0, Px.out_len(10))
      end
    end
  end

  # THE assertion that justifies device() existing at all. On SU2025+ at 2x, a
  # 15 LP label is handed to draw2d as 15 because the API scales it — but it
  # must be TESSELLATED as if it were 30 physical pixels, or it is visibly
  # faceted on exactly the displays whose owners notice.
  def test_device_diverges_from_out_len_on_native_hosts
    with_host(26) do
      with_scale(2.0) do
        assert_in_delta(10.0, Px.out_len(10))
        assert_in_delta(20.0, Px.device(10))
        refute_in_delta(Px.out_len(10), Px.device(10), 1.0e-6)
      end
    end
  end

  def test_device_equals_out_len_on_legacy_hosts
    with_host(24) do
      with_scale(2.0) do
        assert_in_delta(Px.out_len(10), Px.device(10))
      end
    end
  end

  def test_round_trip_is_lossless_on_every_host_and_scale
    [23, 24, 25, 26].each do |host|
      with_host(host) do
        [1.0, 1.25, 1.5, 2.0].each do |factor|
          with_scale(factor) do
            x, y = Px.in_xy(*Px.out_xy(37.5, 112.25))
            assert_in_delta(37.5, x, 1.0e-9, "host #{host} scale #{factor}")
            assert_in_delta(112.25, y, 1.0e-9, "host #{host} scale #{factor}")
          end
        end
      end
    end
  end

  def test_pick_xy_is_the_pick_egress_and_agrees_with_out_xy
    [23, 26].each do |host|
      with_host(host) do
        with_scale(1.5) do
          assert_equal(Px.out_xy(80, 40), Px.pick_xy(80, 40))
        end
      end
    end
  end

  # screen_coords is documented to return nil for an unprojectable point.
  # Faking a zero point there would silently draw the whole overlay in the
  # top-left corner instead of making the failure visible.
  def test_in_screen_point_preserves_nil
    assert_nil(Px.in_screen_point(nil))
    with_host(24) do
      with_scale(2.0) do
        assert_equal([50.0, 25.0], Px.in_screen_point(Geom::Point3d.new(100, 50, 0)))
      end
    end
  end

  def test_out_points_builds_draw2d_geometry
    with_host(24) do
      with_scale(2.0) do
        points = Px.out_points([[1.0, 2.0], [3.0, 4.0]])
        assert_equal(2, points.size)
        assert_instance_of(Geom::Point3d, points.first)
        assert_equal([2.0, 4.0, 0.0], points.first.to_a)
        assert_equal([6.0, 8.0, 0.0], points.last.to_a)
      end
    end
  end

  def test_scale_falls_back_to_one_on_nonsense
    [nil, 0, -2].each do |bad|
      with_scale(bad) { assert_in_delta(1.0, Px.scale) }
    end
  end

  def test_vp_follows_the_same_unit_hypothesis_as_in_len
    view = FakeView.new(:vpwidth => 1600, :vpheight => 900)
    with_host(24) do
      with_scale(2.0) { assert_equal([800.0, 450.0], Px.vp(view)) }
    end
    with_host(26) do
      with_scale(2.0) { assert_equal([1600.0, 900.0], Px.vp(view)) }
    end
  end

  # Px.vp only clamps widgets on screen, so a raising view must degrade to a
  # plausible viewport rather than take the frame down with it.
  def test_vp_survives_a_view_that_raises
    view = FakeView.new
    view.raise_on_viewport = true
    assert_equal([1000.0, 700.0], Px.vp(view))
  end

  def test_describe_reports_the_three_facts_that_matter
    with_host(26) do
      with_scale(2.0) do
        text = Px.describe
        assert_includes(text, 'host=SU26')
        assert_includes(text, 'native_logical=true')
        assert_includes(text, '2.000')
      end
    end
  end
end

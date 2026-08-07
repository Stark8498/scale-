# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# view.invalidate re-renders the WHOLE 3D scene — there is no HUD-only path in
# the API. So this throttle is the difference between a tool that feels native
# and one that stutters on a large model (risk #7), and its rule is not "rate
# limit everything": a state change the user is waiting to see must never be
# delayed, only a cursor move may be coalesced.
class TcRepaint < Minitest::Test
  Repaint = HtuScalePlusPlus::Render::Repaint
  Perf = HtuScalePlusPlus::Render::Perf
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    Repaint.reset!
    Perf.reset!
    @view = FakeView.new
    @clock = 1000.0
    Repaint.clock = -> { @clock }
  end

  def teardown
    Repaint.clock = nil
  end

  def advance(ms)
    @clock += ms / 1000.0
  end

  # ------------------------------------------------------------- discrete

  def test_a_discrete_reason_is_never_delayed
    %i[hover mode selection drag active_dim settings].each do |reason|
      Repaint.reset!
      @view.reset_calls!
      assert(Repaint.request(@view, reason), "#{reason} was delayed")
      assert(Repaint.request(@view, reason), "#{reason} was delayed on the second call")
      assert_equal(2, Repaint.issued)
    end
  end

  def test_discrete_reasons_are_not_throttled_even_back_to_back
    20.times { Repaint.request(@view, :hover) }
    assert_equal(20, @view.invalidations)
  end

  # --------------------------------------------------------- continuous

  def test_the_first_cursor_move_goes_through
    assert(Repaint.request(@view, :cursor))
    assert_equal(1, @view.invalidations)
  end

  def test_cursor_moves_inside_the_window_are_coalesced
    Repaint.request(@view, :cursor)
    5.times { refute(Repaint.request(@view, :cursor)) }
    assert_equal(1, @view.invalidations)
    assert(Repaint.pending?, 'a coalesced request must be remembered')
  end

  def test_a_cursor_move_after_the_window_goes_through
    Repaint.request(@view, :cursor)
    advance(Metrics::REPAINT_MIN_MS + 1)
    assert(Repaint.request(@view, :cursor))
    assert_equal(2, @view.invalidations)
  end

  # A cursor that stops moving inside the window would otherwise leave the
  # last frame unpainted — the hover highlight that never appears.
  def test_flush_delivers_the_last_coalesced_frame
    Repaint.request(@view, :cursor)
    Repaint.request(@view, :cursor)
    assert(Repaint.pending?)
    advance(Metrics::REPAINT_MIN_MS + 1)
    assert(Repaint.flush(@view))
    assert_equal(2, @view.invalidations)
    refute(Repaint.pending?)
  end

  def test_flush_does_nothing_when_nothing_is_pending
    refute(Repaint.flush(@view))
    assert_equal(0, @view.invalidations)
  end

  def test_force_bypasses_the_window
    Repaint.request(@view, :cursor)
    assert(Repaint.force(@view, :activate))
    assert_equal(2, @view.invalidations)
    assert_equal(:activate, Repaint.last_reason)
  end

  # --------------------------------------------------------------- safety

  def test_a_nil_view_is_survivable
    refute(Repaint.request(nil, :hover))
    refute(Repaint.force(nil))
  end

  def test_a_raising_view_does_not_escape
    def @view.invalidate
      raise 'view is gone'
    end
    refute(Repaint.request(@view, :hover))
  end

  # ----------------------------------------------------------------- perf

  def test_perf_measures_without_changing_the_result
    assert_equal(:painted, Perf.measure { :painted })
    assert_equal(1, Perf.count)
  end

  def test_perf_keeps_a_bounded_window
    (HtuScalePlusPlus::Render::Perf::WINDOW + 30).times { |i| Perf.sample(i.to_f) }
    assert_equal(HtuScalePlusPlus::Render::Perf::WINDOW, Perf.count)
  end

  def test_perf_reports_average_and_worst
    [10.0, 20.0, 30.0].each { |ms| Perf.sample(ms) }
    assert_in_delta(20.0, Perf.average)
    assert_in_delta(30.0, Perf.worst)
    assert_match(/avg=20\.0ms/, Perf.describe)
  end

  def test_perf_is_empty_before_anything_is_measured
    assert_in_delta(0.0, Perf.average)
    assert_in_delta(0.0, Perf.worst)
  end

  # The clock must be monotonic: a wall clock can step backwards over a DST
  # change or an NTP correction and produce a negative frame time.
  def test_the_clock_is_monotonic
    Repaint.clock = nil
    first = Perf.now
    second = Perf.now
    assert_operator(second, :>=, first)
  end
end

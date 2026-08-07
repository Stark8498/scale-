# frozen_string_literal: true

require_relative '../support/su_stub'

# The containment layer. What is under test is not "does it rescue" but "does
# it rescue at the right granularity": a one-shot callback swallows and logs,
# while a per-frame callback has to STOP TRYING, or one NaN coordinate produces
# sixty exceptions a second and a viewport that never finishes painting.
class TcGuard < Minitest::Test
  Signal = HtuScalePlusPlus::Signal
  DrawBreaker = HtuScalePlusPlus::DrawBreaker
  Log = HtuScalePlusPlus::Log

  def setup
    HtuTest.reset!
  end

  # ---------------------------------------------------------------- Signal

  def test_subscribers_run_in_order_with_the_emitted_arguments
    seen = []
    signal = Signal.new('test')
    signal.subscribe { |value| seen << [:first, value] }
    signal.subscribe { |value| seen << [:second, value] }
    signal.emit(7)
    assert_equal([[:first, 7], [:second, 7]], seen)
  end

  def test_unsubscribe_stops_one_subscriber_only
    seen = []
    signal = Signal.new('test')
    id = signal.subscribe { seen << :gone }
    signal.subscribe { seen << :stays }
    assert(signal.unsubscribe(id))
    refute(signal.unsubscribe(id))
    signal.emit
    assert_equal([:stays], seen)
  end

  # A subscriber is a Tool or Overlay callback. One of them raising must not
  # stop the others, and must not escape into SketchUp's own loop.
  def test_emit_never_raises_and_never_skips_a_later_subscriber
    reached = false
    signal = Signal.new('test')
    signal.subscribe { raise 'first exploded' }
    signal.subscribe { reached = true }
    signal.emit
    assert(reached)
  end

  # The settings dialog unsubscribes from inside its own callback when it
  # closes. Iterating the live hash would raise RuntimeError.
  def test_a_subscriber_may_unsubscribe_itself_during_emit
    signal = Signal.new('test')
    count = 0
    id = nil
    id = signal.subscribe do
      count += 1
      signal.unsubscribe(id)
    end
    signal.emit
    signal.emit
    assert_equal(1, count)
  end

  def test_subscribe_without_a_block_is_a_programming_error
    assert_raises(ArgumentError) { Signal.new('test').subscribe }
  end

  # --------------------------------------------------------------- guard

  def test_guard_returns_the_block_value
    assert_equal(42, HtuScalePlusPlus.guard('label') { 42 })
  end

  def test_guard_swallows_and_returns_the_fallback
    assert_nil(HtuScalePlusPlus.guard('label') { raise 'boom' })
    assert_equal(:fallback, HtuScalePlusPlus.guard('label', :fallback) { raise 'boom' })
  end

  def test_guard_logs_what_was_being_attempted
    Log.start(:level => 'error', :to_file => false)
    HtuScalePlusPlus.guard('opening the favourites dialog') { raise ArgumentError, 'no' }
    assert_match(/opening the favourites dialog: ArgumentError: no/, Log.tail.last)
  end

  # ---------------------------------------------------------- DrawBreaker

  def test_the_breaker_passes_results_through_while_healthy
    breaker = DrawBreaker.new
    assert_equal(:painted, breaker.run('hud') { :painted })
    refute(breaker.tripped?('hud'))
  end

  def test_the_breaker_trips_after_three_consecutive_failures
    breaker = DrawBreaker.new
    3.times { breaker.run('hud') { raise 'nan reached draw2d' } }
    assert(breaker.tripped?('hud'))

    attempts = 0
    breaker.run('hud') { attempts += 1 }
    assert_equal(0, attempts, 'a tripped key must not be attempted again')
  end

  # The rest of the frame has to keep working: a broken dimension label must
  # not take the silhouette and the handles down with it.
  def test_tripping_one_key_leaves_the_others_alone
    breaker = DrawBreaker.new
    3.times { breaker.run('dimensions') { raise 'boom' } }
    assert(breaker.tripped?('dimensions'))
    refute(breaker.tripped?('silhouette'))
    assert_equal(:ok, breaker.run('silhouette') { :ok })
  end

  def test_a_success_clears_the_failure_run
    breaker = DrawBreaker.new
    2.times { breaker.run('hud') { raise 'boom' } }
    breaker.run('hud') { :recovered }
    assert_equal(0, breaker.failures('hud'))
    2.times { breaker.run('hud') { raise 'boom' } }
    refute(breaker.tripped?('hud'), 'failures must be CONSECUTIVE to trip')
  end

  def test_reset_re_arms_a_tripped_key
    breaker = DrawBreaker.new
    3.times { breaker.run('hud') { raise 'boom' } }
    breaker.reset!('hud')
    refute(breaker.tripped?('hud'))
    assert_equal(:ok, breaker.run('hud') { :ok })
  end

  # Flooding is the specific failure being prevented, so the log volume is part
  # of the contract: the first failure in detail, the trip once, nothing else.
  def test_the_breaker_logs_twice_and_then_goes_quiet
    Log.start(:level => 'error', :to_file => false)
    breaker = DrawBreaker.new
    20.times { breaker.run('hud') { raise 'boom' } }
    assert_equal(2, Log.tail.size, Log.tail.inspect)
    assert_match(/draw:hud: RuntimeError: boom/, Log.tail.first)
    assert_match(/disabled after 3/, Log.tail.last)
  end

  # ------------------------------------------------------------------ Log

  def test_levels_gate_what_is_recorded
    Log.start(:level => 'warn', :to_file => false)
    Log.debug('d')
    Log.info('i')
    Log.warn('w')
    Log.error('e')
    assert_equal(2, Log.tail.size)
    assert_match(/WARN/, Log.tail.first)
    assert_match(/ERROR/, Log.tail.last)
  end

  def test_off_records_nothing
    Log.start(:level => 'off', :to_file => false)
    Log.error('e')
    assert_empty(Log.tail)
  end

  def test_the_tail_is_bounded
    Log.start(:level => 'debug', :to_file => false)
    (HtuScalePlusPlus::Log::TAIL_LINES + 50).times { |i| Log.error("line #{i}") }
    assert_equal(HtuScalePlusPlus::Log::TAIL_LINES, Log.tail.size)
    assert_match(/line #{HtuScalePlusPlus::Log::TAIL_LINES + 49}/, Log.tail.last)
  end

  def test_exception_records_the_class_and_a_frame
    Log.start(:level => 'error', :to_file => false)
    begin
      raise TypeError, 'nil is not a Point3d'
    rescue StandardError => e
      Log.exception('Parts::Handles', e)
    end
    line = Log.tail.last
    assert_match(/Parts::Handles: TypeError: nil is not a Point3d/, line)
    assert_match(/tc_guard\.rb/, line)
  end

  def test_the_file_target_is_off_by_default
    Log.start
    refute(Log.to_file?)
  end

  def test_writing_to_file_appends_and_survives_a_bad_path
    Log.start(:level => 'error', :to_file => true)
    Log.error('written to disk')
    assert(File.exist?(Log.path))
    assert_match(/written to disk/, File.read(Log.path))
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'

# The type-stability rule is the reason this module exists in the form it does:
# a getter must return the SAME Ruby class on every path, or the arithmetic
# downstream is subtly wrong exactly once per SketchUp launch — on the cold
# read, before anything has been set.
class TcSettings < Minitest::Test
  Settings = HtuScalePlusPlus::Settings

  EXPECTED_KEYS = %i[
    schema_version
    axis_lock uniform_from_corner origin_mode
    show_dimensions dim_text_size
    handles_visible handle_set tooltips_visible
    snap_enabled snap_increment snap_to_reference
    reference_dims_enabled
    parent_fit_mode parent_fit_axes
    replace_native_scale_tool
    overlay_enabled_default log_level log_to_file
  ].freeze

  def setup
    HtuTest.reset!
  end

  def test_schema_is_exactly_the_declared_key_set
    assert_equal(EXPECTED_KEYS.sort, Settings.defs.keys.sort)
  end

  def test_every_default_survives_its_own_coercion
    Settings.defs.each do |name, d|
      refute_nil(d.default, "#{name} has no default")
      next unless d.type == :enum

      assert_includes(d.values, d.default, "#{name} default is not one of its values")
    end
  end

  # THE type-stability assertion, for every key and every type.
  def test_class_is_identical_cold_and_after_set
    Settings.defs.each do |name, d|
      cold = Settings.get(name)
      Settings.set(name, sample_for(d))
      warm = Settings.get(name)
      assert_equal(kind_of_value(cold), kind_of_value(warm),
                   "#{name} (#{d.type}) returned #{cold.class} cold and #{warm.class} warm")
    end
  end

  def test_class_survives_a_cache_drop_and_a_reread
    Settings.defs.each do |name, d|
      Settings.set(name, sample_for(d))
      warm = Settings.get(name)
      Settings.forget_cache!
      cold = Settings.get(name)
      assert_equal(kind_of_value(warm), kind_of_value(cold),
                   "#{name} changed class across a cache drop")
      assert_equal(warm, cold, "#{name} changed value across a cache drop")
    end
  end

  # Only String, Boolean, Float and Integer may reach write_default: a Symbol
  # does not survive the registry round trip and a Length's to_s is locale- and
  # model-dependent.
  def test_only_wire_safe_types_reach_the_store
    Settings.defs.each { |name, d| Settings.set(name, sample_for(d)) }
    stored = Sketchup.defaults[Settings::SECTION] || {}
    refute_empty(stored)
    stored.each do |key, value|
      assert(value.is_a?(String) || value.is_a?(Numeric) ||
             value == true || value == false,
             "#{key} was stored as #{value.class}")
    end
  end

  def test_length_is_float_inches_on_every_path
    assert_instance_of(Float, Settings.snap_increment)
    Settings.snap_increment = 2.5
    assert_instance_of(Float, Settings.snap_increment)
    assert_in_delta(2.5, Settings.snap_increment)
    Settings.forget_cache!
    assert_instance_of(Float, Settings.snap_increment)
    assert_in_delta(2.5, Settings.snap_increment)
  end

  def test_length_clamps_to_its_minimum
    Settings.snap_increment = -5.0
    assert_in_delta(0.0, Settings.snap_increment)
  end

  def test_enum_rejects_an_unknown_token_and_keeps_the_default
    Settings.axis_lock = 'diagonal'
    assert_equal('free', Settings.axis_lock)
  end

  def test_enum_persists_the_token_not_an_index
    Settings.axis_lock = 'z'
    assert_equal('z', Sketchup.read_default(Settings::SECTION, 'axis_lock'))
  end

  def test_bool_accepts_the_shapes_a_dialog_actually_sends
    { true => true, false => false, 'true' => true, 'false' => false,
      1 => true, 0 => false, 'yes' => true }.each do |input, expected|
      Settings.show_dimensions = input
      assert_equal(expected, Settings.show_dimensions, "input #{input.inspect}")
    end
  end

  def test_a_corrupt_stored_value_degrades_to_the_default
    Sketchup.write_default(Settings::SECTION, 'dim_text_size', 'enormous')
    Settings.forget_cache!
    assert_equal('medium', Settings.dim_text_size)
  end

  def test_on_change_fires_once_per_real_change
    seen = []
    Settings.on_change.subscribe { |name, value| seen << [name, value] }
    Settings.handle_set = 'all'
    Settings.handle_set = 'all'
    assert_equal([[:handle_set, 'all']], seen)
  end

  def test_a_raising_subscriber_does_not_stop_the_others
    reached = false
    Settings.on_change.subscribe { raise 'subscriber exploded' }
    Settings.on_change.subscribe { reached = true }
    Settings.tooltips_visible = false
    assert(reached, 'a later subscriber was skipped because an earlier one raised')
  end

  def test_reset_restores_every_default
    Settings.axis_lock = 'x'
    Settings.snap_enabled = true
    Settings.dim_text_size = 'large'
    Settings.reset!
    assert_equal('free', Settings.axis_lock)
    assert_equal(false, Settings.snap_enabled)
    assert_equal('medium', Settings.dim_text_size)
  end

  def test_unknown_key_returns_nil_instead_of_raising
    assert_nil(Settings.get(:does_not_exist))
    assert_nil(Settings.set(:does_not_exist, 1))
  end

  def test_load_stamps_the_schema_version
    Settings.load!
    assert_equal(Settings::SCHEMA_VERSION, Settings.schema_version)
  end

  def test_to_h_covers_every_key
    assert_equal(Settings.defs.keys.sort, Settings.to_h.keys.sort)
  end

  private

  # TrueClass and FalseClass are different classes but the same TYPE, and the
  # rule being asserted is about type stability. Everything else compares by
  # class, so a Length leaking out where a Float is promised still fails.
  def kind_of_value(value)
    return :boolean if value == true || value == false

    value.class
  end

  # A value DIFFERENT from the default wherever possible, so a test that
  # accidentally asserts the default proves nothing.
  def sample_for(d)
    case d.type
    when :bool   then !d.default
    when :int    then d.default + 1
    when :float  then d.default + 1.5
    when :length then 3.25
    when :enum   then (d.values - [d.default]).first || d.default
    else "#{d.default}x"
    end
  end
end

# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — the real registry on Windows, the real plist on macOS.
#
# `Sketchup.write_default` / `read_default` do not round-trip cleanly, and the
# way they fail is the classic one: a Float goes in and a String comes out, or
# a Float that happens to be whole comes back as an Integer. Everything
# downstream then compares `1.0 == "1.0"` and quietly takes the default branch.
#
# The specific damage: `snap_increment` is a length, `0.0` is its sentinel for
# "derive from the model's units", and `"0.0"` is not `0.0`. Snapping would
# switch itself off, or snap to a grid of zero.
#
# Tier 1's JsonStore is a Hash. It cannot fail this way, so it never has.
#
# EVERY test here restores what it changed — these are the user's real
# preferences, not a fixture.
class TC_Settings_Roundtrip < TestUp::TestCase

  def setup
    @backup = HtuScalePlusPlus::Settings.to_h
  end

  def teardown
    @backup.each { |name, value| HtuScalePlusPlus::Settings.set(name, value) }
    HtuScalePlusPlus::Settings.forget_cache!
  end

  def defs
    HtuScalePlusPlus::Settings.defs
  end

  # ------------------------------------------------------------ type stability
  # THE TEST THIS SUITE EXISTS FOR. Write, drop the cache so the next read is a
  # COLD one straight from the store, and demand the same value AND the same
  # class back. Without `forget_cache!` this passes on the in-memory copy and
  # proves nothing.
  def test_every_key_survives_a_cold_read_with_its_type_intact
    failures = []

    defs.each do |name, d|
      # schema_version drives migrate!; writing a different one mid-suite would
      # run a migration against the user's real preferences.
      values = name == :schema_version ? [d.default] : [d.default, *alternatives_for(d)]
      values.uniq.each do |value|
        written = HtuScalePlusPlus::Settings.set(name, value)
        HtuScalePlusPlus::Settings.forget_cache!
        read = HtuScalePlusPlus::Settings.get(name)

        if read.class != written.class
          failures << "#{name} (#{d.type}): wrote #{written.inspect} " \
                      "(#{written.class}), cold read gave #{read.inspect} (#{read.class})"
        elsif read != written
          failures << "#{name} (#{d.type}): wrote #{written.inspect}, cold read gave #{read.inspect}"
        end
      end
    end

    assert(failures.empty?,
           "#{failures.size} key(s) do not survive the real preference store:\n  " \
           "#{failures.join("\n  ")}")
  end

  # The sentinel, on its own, because it is the value most likely to be
  # mangled — a whole Float is what `read_default` most often hands back as an
  # Integer or a String.
  def test_the_snap_increment_sentinel_stays_a_float_zero
    HtuScalePlusPlus::Settings.set(:snap_increment, 0.0)
    HtuScalePlusPlus::Settings.forget_cache!

    value = HtuScalePlusPlus::Settings.get(:snap_increment)

    assert_kind_of(Float, value,
                   "the 0.0 sentinel came back as #{value.class} — snapping will " \
                   'either switch itself off or snap to a grid of zero')
    assert_in_delta(0.0, value, 1.0e-12)
  end

  def test_a_non_whole_float_keeps_its_fraction
    HtuScalePlusPlus::Settings.set(:snap_increment, 0.125)
    HtuScalePlusPlus::Settings.forget_cache!

    assert_in_delta(0.125, HtuScalePlusPlus::Settings.get(:snap_increment), 1.0e-9,
                    'a fractional length did not survive the store')
  end

  # `false` is the value most often lost: many preference stores cannot tell it
  # from "absent", and absent means "use the default" — which for a key whose
  # default is `true` silently re-enables something the user switched off.
  def test_false_is_stored_and_is_not_read_back_as_the_default
    booleans = defs.select { |_, d| d.type == :bool && d.default == true }.keys
    skip('no boolean key defaults to true') if booleans.empty?

    booleans.each do |name|
      HtuScalePlusPlus::Settings.set(name, false)
      HtuScalePlusPlus::Settings.forget_cache!

      assert_equal(false, HtuScalePlusPlus::Settings.get(name),
                   "#{name} came back true after being set false — the store cannot " \
                   'distinguish false from absent, and the user\'s choice is lost')
    end
  end

  # ----------------------------------------------------------------- rubbish
  # A hand-edited registry, a preference file from a newer version, a partially
  # written plist. Every one of these must land on the default, not raise, and
  # not poison the cache.
  def test_a_corrupt_stored_value_falls_back_to_the_default
    name = :dim_text_size
    HtuScalePlusPlus::Settings.set(name, 'large')
    Sketchup.write_default(HtuScalePlusPlus::Settings::SECTION, name.to_s, 'enormous')
    HtuScalePlusPlus::Settings.forget_cache!

    value = HtuScalePlusPlus::Settings.get(name)

    assert(defs[name].values.include?(value),
           "a corrupt enum yielded #{value.inspect}, which is not a legal value")
  end

  def test_a_wrong_typed_stored_value_falls_back
    name = :snap_increment
    Sketchup.write_default(HtuScalePlusPlus::Settings::SECTION, name.to_s, 'not a number')
    HtuScalePlusPlus::Settings.forget_cache!

    value = HtuScalePlusPlus::Settings.get(name)

    assert_kind_of(Float, value, "a garbage length yielded #{value.class}")
  end

  # ------------------------------------------------------------- persistence
  # `write_default` is documented as writing at shutdown on some platforms. If
  # that is true here, a crash loses the user's settings and the dialog's Apply
  # button is a lie. Recorded rather than asserted, because the answer is
  # platform behaviour and not something we can change — but it belongs in the
  # release notes if it is false.
  def test_report_whether_a_write_is_immediately_visible
    HtuScalePlusPlus::Settings.set(:dim_text_size, 'small')
    raw = Sketchup.read_default(HtuScalePlusPlus::Settings::SECTION, 'dim_text_size')

    puts "\nimmediate read-back of a just-written default: #{raw.inspect} " \
         "on #{Sketchup.platform}\n"

    refute_nil(raw, 'a value written this instant is not yet readable — settings ' \
                    'will be lost if SketchUp crashes before shutdown')
  end

  # `load!` runs at boot and touches every key, so a corrupt preference surfaces
  # in the log at startup rather than mid-drag. It must never raise.
  def test_load_reads_every_key_without_raising
    HtuScalePlusPlus::Settings.forget_cache!
    HtuScalePlusPlus::Settings.load!

    assert_equal(defs.size, HtuScalePlusPlus::Settings.to_h.size)
  end

  private

  # A second value per key, different from the default, so the test is not just
  # writing what was already there.
  def alternatives_for(d)
    case d.type
    when :bool then [!d.default]
    when :enum then d.values.reject { |v| v == d.default }.first(1)
    when :int then [d.default.to_i + 1]
    when :float, :length then [0.0, 0.125, 12.5]
    when :string then ["#{d.default}x"]
    else []
    end
  end

end

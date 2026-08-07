# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — the one assumption the whole text pipeline rests on.
#
# Every dimension label is `Length#to_s` output, sanitised against the glyph
# subset and tessellated. The subset was chosen from what we BELIEVE `to_s` can
# emit. That belief has never met the real method.
#
# `Length#to_s` is locale-sensitive, unit-mode-sensitive and precision-
# sensitive. It emits a prime, a double prime, a no-break space and an
# approximate-value tilde depending on settings nobody thinks of as text
# settings. Each of those is a character our subset may not carry — and a
# character we cannot draw becomes `#`.
#
# So the failure this suite exists to catch is a label reading `150 #` on a
# perfectly ordinary metric model. Not a crash. Not a log line. A dimension tool
# quietly showing the user wrong information, which is the worst thing this
# extension can do.
#
# 4 unit modes × 4 length formats × 6 precisions × a value list = the grid the
# plan asks for. Tier 1 cannot run one cell of it: `to_l` and `Length#to_s` are
# SketchUp's, and the stub's version is one I wrote to agree with me.
class TC_Glyph_Format < TestUp::TestCase

  # UNIT_MODEL_INCHES etc. are Sketchup constants; the options key is
  # 'LengthUnit'. Fractional and Architectural only apply to imperial.
  UNIT_MODES = {
    'inches' => 0,
    'feet' => 1,
    'millimetres' => 2,
    'centimetres' => 3,
    'metres' => 4
  }.freeze

  LENGTH_FORMATS = {
    'decimal' => 0,
    'architectural' => 1,
    'engineering' => 2,
    'fractional' => 3
  }.freeze

  PRECISIONS = [0, 1, 2, 3, 4, 6].freeze

  # Values chosen to hit every rounding and formatting edge: exact, repeating,
  # sub-precision, negative, very large, very small, and the ones that produce
  # fractions in architectural mode.
  VALUES = [
    0.0, 0.001, 0.125, 0.5, 1.0, 1.0 / 3.0, 2.54, 12.0, 25.4,
    39.3701, 100.0, 143.75, 1000.0, 123_456.789, -7.5
  ].freeze

  def setup
    @model = Sketchup.active_model
    @options = @model.options['UnitsOptions']
    @backup = %w[LengthUnit LengthFormat LengthPrecision SuppressUnitsDisplay]
              .each_with_object({}) { |k, h| h[k] = safe_read(k) }
    HtuScalePlusPlus::Render::Text::LengthFormat.forget!
  end

  def teardown
    @backup.each { |k, v| @options[k] = v unless v.nil? }
    HtuScalePlusPlus::Render::Text::LengthFormat.forget!
  end

  def safe_read(key)
    @options[key]
  rescue StandardError
    nil
  end

  # ------------------------------------------------------------- the record
  def test_report_the_glyph_subset
    subset = HtuScalePlusPlus::Render::Text::LengthFormat.subset
    puts "\nglyph subset: #{subset.size} characters" \
         "#{subset.include?('#') ? '' : ' (WARNING: no TOFU marker in subset)'}\n"

    assert(subset.size > 40, 'the subset is implausibly small — did the asset load?')
    assert(subset.include?('#'), 'the TOFU marker is not itself drawable')
  end

  # ---------------------------------------------------------------- the grid
  # One test, one report. A per-cell test would mean re-running SketchUp for
  # each fix, and the interesting output is the SET of characters we cannot
  # draw, not the first one.
  def test_no_length_string_contains_a_character_we_cannot_draw
    offenders = {}
    checked = 0

    UNIT_MODES.each do |unit_name, unit|
      LENGTH_FORMATS.each do |format_name, format|
        # Architectural and Fractional are imperial-only; SketchUp ignores or
        # rejects them under metric, so skip rather than record a false pass.
        next if format != 0 && unit >= 2

        PRECISIONS.each do |precision|
          apply_units(unit, format, precision) or next

          VALUES.each do |inches|
            checked += 1
            raw = raw_length_string(inches)
            next if raw.nil?

            drawn = HtuScalePlusPlus::Units.format(inches)
            next unless drawn.include?(HtuScalePlusPlus::Render::Text::LengthFormat::TOFU)
            next if raw.include?('#') # the value genuinely contained one

            where = "#{unit_name}/#{format_name}/p#{precision}"
            (offenders[where] ||= []) << "#{inches} -> #{raw.inspect} drawn as #{drawn.inspect}"
          end
        end
      end
    end

    assert(checked > 200, "only #{checked} combinations ran — the grid did not build")

    report = HtuScalePlusPlus::Render::Text::LengthFormat.missing_report
    message = offenders.map { |k, v| "#{k}\n    #{v.join("\n    ")}" }.join("\n  ")
    assert(offenders.empty?,
           "#{offenders.size} unit configuration(s) produce undrawable labels.\n  " \
           "#{message}\n  characters missing from the subset: #{report.inspect}\n  " \
           'Add them to tools/build_glyphs.rb CHARSET or to LengthFormat::TRANSLIT.')
  end

  # `Units.format` must never return nil and never raise: a nil label reaches
  # the renderer as a nil string and takes the frame with it.
  def test_format_always_returns_something_drawable
    [Float::INFINITY, -Float::INFINITY, Float::NAN, 0.0, -0.0, 1.0e300].each do |value|
      out = HtuScalePlusPlus::Units.format(value)

      refute_nil(out, "Units.format(#{value}) returned nil")
      refute(out.empty?, "Units.format(#{value}) returned an empty string")
    end
  end

  # -------------------------------------------------------------- round trip
  # What we draw must be re-typeable. A user reads `2' 6"` off a label and types
  # it back into the VCB; if `parse` cannot read our own output, feature #5 is
  # broken for exactly the people who trust the label.
  def test_every_drawn_label_parses_back_to_the_same_length
    failures = []

    UNIT_MODES.each do |unit_name, unit|
      LENGTH_FORMATS.each do |format_name, format|
        next if format != 0 && unit >= 2

        [1, 3].each do |precision|
          apply_units(unit, format, precision) or next

          [1.0, 12.5, 25.4, 100.0, 143.75].each do |inches|
            drawn = HtuScalePlusPlus::Units.format(inches)
            back = HtuScalePlusPlus::Units.parse(drawn)

            if back.nil?
              failures << "#{unit_name}/#{format_name}/p#{precision}: " \
                          "cannot re-read our own label #{drawn.inspect}"
              next
            end

            # Precision-limited, so compare against what the label can express.
            tolerance = [inches.abs * 0.02, 0.5].max
            next if (back - inches).abs <= tolerance

            failures << "#{unit_name}/#{format_name}/p#{precision}: " \
                        "#{inches} drawn as #{drawn.inspect} read back as #{back}"
          end
        end
      end
    end

    assert(failures.empty?, "#{failures.size} round-trip failure(s):\n  #{failures.join("\n  ")}")
  end

  # The tilde is a display-rounding marker, not part of the number. It appears
  # and disappears mid-drag, which reads as a glitch, so `format` strips it.
  # Whether SketchUp emits it at all is version- and precision-dependent — this
  # confirms we handle it when it does show up.
  def test_the_approximate_marker_never_reaches_the_label
    apply_units(2, 0, 0) # millimetres, decimal, zero precision — most likely to round

    saw_tilde = false
    VALUES.each do |inches|
      raw = raw_length_string(inches)
      saw_tilde ||= raw.to_s.include?('~')
      refute(HtuScalePlusPlus::Units.format(inches).include?('~'),
             "the approximate marker survived into the label for #{inches}")
    end

    puts "\nSketchup emitted the ~ marker on this host: #{saw_tilde}\n"
  end

  private

  def apply_units(unit, format, precision)
    @options['LengthUnit'] = unit
    @options['LengthFormat'] = format
    @options['LengthPrecision'] = precision
    true
  rescue StandardError
    false
  end

  def raw_length_string(inches)
    inches.to_l.to_s
  rescue StandardError
    nil
  end

end

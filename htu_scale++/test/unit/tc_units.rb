# frozen_string_literal: true

require_relative '../support/su_stub'
require 'minitest/mock'

# Units + Render::Text::{Font, LengthFormat, Renderer}.
#
# The stub's Float#to_l is the identity and Float#to_s is a plain decimal, so
# what is under test here is NOT SketchUp's formatter — that is Tier 2's job
# (TC_Glyph_Format covers all four LengthFormat modes on the real host). What is
# under test is everything wrapped AROUND it: the approximate-value prefix, the
# translit and TOFU rules, the refusal to guess at a bad parse, and the
# factor-vs-length distinction that decides whether "2" means twice as big or
# two inches.
class TcUnits < Minitest::Test
  Units = HtuScalePlusPlus::Units
  LengthFormat = HtuScalePlusPlus::Render::Text::LengthFormat
  Font = HtuScalePlusPlus::Render::Text::Font
  Renderer = HtuScalePlusPlus::Render::Text::Renderer

  def setup
    HtuTest.reset!
    LengthFormat.forget!
    Font.forget!
  end

  def teardown
    LengthFormat.forget!
    Font.forget!
  end

  # ----------------------------------------------------------------- the font

  def test_the_shipped_asset_loads
    font = Font.default
    assert(font.available?, font.load_error.to_s)
    assert_equal(1000, font.units_per_em)
    assert_operator(font.chars.size, :>, 80)
  end

  def test_every_digit_has_an_advance
    font = Font.default
    '0123456789'.each_char do |digit|
      advance = font.advance(digit)
      refute_nil(advance, digit)
      assert_operator(advance, :>, 0.0)
      assert_operator(advance, :<, 1.0, 'an advance is a fraction of an em')
    end
  end

  # A missing advance must be nil, not zero: zero silently collapses the label
  # box onto a string that still draws at full width.
  def test_an_absent_character_has_no_advance
    assert_nil(Font.default.advance("☃"))
  end

  def test_a_missing_asset_degrades_rather_than_raising
    font = Font.new(File.join(Dir.tmpdir, 'htu_scale++_no_such_font.json'))
    refute(font.available?)
    assert_match(/missing/, font.load_error)
    assert_nil(font.advance('0'))
  end

  def test_a_corrupt_asset_degrades_rather_than_raising
    path = File.join(HtuScalePlusPlus::Platform.data_dir, 'broken.json')
    File.write(path, '{"glyphs": ')
    font = Font.new(path)
    refute(font.available?)
    assert_match(/JSON/i, font.load_error)
  end

  # --------------------------------------------------------------- the subset

  def test_the_subset_comes_from_the_asset_not_from_a_hand_list
    assert_equal(Font.default.chars.sort, LengthFormat.subset.sort)
  end

  def test_the_subset_falls_back_when_the_asset_is_gone
    broken = Font.new(File.join(Dir.tmpdir, 'htu_scale++_no_such_font.json'))
    Font.stub(:default, broken) do
      LengthFormat.forget!
      assert_equal(LengthFormat::ASCII_FALLBACK, LengthFormat.subset)
      assert_equal('12 mm', LengthFormat.sanitize('12 MM'), 'ASCII still draws')
    end
  end

  def test_sanitize_passes_through_what_it_can_draw
    assert_equal("1200 mm", LengthFormat.sanitize('1200 mm'))
    assert_equal("2' 6\"", LengthFormat.sanitize(%(2' 6")))
  end

  def test_sanitize_downcases
    assert_equal('12 mm', LengthFormat.sanitize('12 MM'))
  end

  def test_typographic_marks_become_their_ascii_equivalents
    assert_equal(%(6"), LengthFormat.sanitize("6″"))
    assert_equal("2'", LengthFormat.sanitize("2′"))
    assert_equal('1-2', LengthFormat.sanitize("1–2"))
    assert_equal('1 2', LengthFormat.sanitize("1 2"))
  end

  # THE rule. `150 mm` rendering as `150 m` is wrong data presented as correct,
  # which for a dimension tool is the worst failure available.
  def test_an_undrawable_character_becomes_a_visible_marker_never_a_drop
    out = LengthFormat.sanitize("15☃0")
    assert_equal(4, out.length, 'the character is replaced, not removed')
    assert_equal("15#{LengthFormat::TOFU}0", out)
  end

  def test_what_was_replaced_is_reported
    LengthFormat.sanitize("1☃2☃")
    assert_equal({ "☃" => 2 }, LengthFormat.missing_report)
    assert(LengthFormat.missing?)
  end

  # ------------------------------------------------------------------- format

  def test_format_produces_a_drawable_string
    assert_equal('120.0', Units.format(120.0))
  end

  def test_a_non_finite_length_formats_as_zero_rather_than_crashing_the_frame
    assert_equal('0', Units.format(Float::NAN))
    assert_equal('0', Units.format(Float::INFINITY))
  end

  # Length#to_s prefixes ~ when the value does not fit the model's display
  # precision. A tilde that blinks in and out mid-drag reads as a glitch.
  def test_the_approximate_prefix_is_stripped
    HtuTest.length_format = ->(inches) { "~ #{inches.round(1)}mm" }
    assert_equal('3.5mm', Units.format(3.5))
  end

  # The one thing Tier 1 can prove about the real formatter: whatever it emits,
  # the label is drawable. A foot-and-inch string is the shape most likely to
  # carry marks the glyph subset does not have.
  def test_a_feet_and_inches_string_survives_the_pipeline
    HtuTest.length_format = ->(_inches) { "1′ 6″" }
    assert_equal(%(1' 6"), Units.format(18.0))
  end

  def test_a_formatter_that_raises_still_yields_a_true_statement
    HtuTest.length_format = ->(_inches) { raise 'units are confused' }
    assert_equal('18.000', Units.format(18.0))
  end

  # -------------------------------------------------------------------- parse

  def test_parse_reads_a_length
    assert_in_delta(12.0, Units.parse('12'))
    assert_in_delta(12.0, Units.parse('  12  '))
    assert_in_delta(12.0, Units.parse("1'"))
    assert_in_delta(1.0 / 25.4, Units.parse('1mm'))
  end

  def test_parse_refuses_rather_than_guessing
    assert_nil(Units.parse(''))
    assert_nil(Units.parse('   '))
    assert_nil(Units.parse(nil))
  end

  # A typo is the NORMAL path, not an exceptional one — which is why it must
  # not be logged and must not raise.
  def test_parse_returns_nil_on_garbage
    assert_nil(Units.parse('abc'))
    assert_nil(Units.parse('12 fathoms'))
  end

  def test_parse_multi_takes_one_or_three
    assert_equal([12.0], Units.parse_multi('12'))
    assert_equal([1.0, 2.0, 3.0], Units.parse_multi('1;2;3'))
  end

  # A partial apply — two axes moved, one silently left — is worse than a
  # refusal, because the user cannot see which axis was ignored.
  def test_parse_multi_refuses_two_or_four
    assert_nil(Units.parse_multi('1;2'))
    assert_nil(Units.parse_multi('1;2;3;4'))
  end

  def test_parse_multi_refuses_if_any_token_is_bad
    assert_nil(Units.parse_multi('1;;3'))
  end

  # Comma is the decimal separator in the locales most likely to type three
  # values, so `10,5` must stay ONE number.
  def test_a_comma_does_not_split
    assert_equal(['10,5'], '10,5'.split(Units::MULTI_SPLIT))
    assert_equal(%w[1 2 3], '1;2;3'.split(Units::MULTI_SPLIT))
  end

  # ------------------------------------------------------------------ factors

  # "2" as a factor means twice as big. to_l would read it as two inches and
  # silently resize a 4-foot cabinet to 2 inches.
  def test_a_factor_is_dimensionless
    assert_in_delta(2.0, Units.parse_factor('2'))
    assert_in_delta(0.5, Units.parse_factor('0.5'))
    assert_in_delta(-1.0, Units.parse_factor('-1'))
  end

  def test_a_factor_refuses_units_and_zero
    assert_nil(Units.parse_factor('2mm'))
    assert_nil(Units.parse_factor('0'))
    assert_nil(Units.parse_factor(''))
    assert_nil(Units.parse_factor('1,5'))
  end

  # ----------------------------------------------------------------- renderer

  def test_measure_scales_with_the_size
    small = Renderer.measure('1200', 12.0)
    large = Renderer.measure('1200', 24.0)
    assert_in_delta(small[:w] * 2.0, large[:w])
    assert_in_delta(small[:asc] * 2.0, large[:asc])
  end

  def test_measure_uses_the_real_advances
    one = Renderer.measure('1', 100.0)[:w]
    two = Renderer.measure('11', 100.0)[:w]
    assert_in_delta(one * 2.0, two)
    assert_in_delta(Font.default.advance('1') * 100.0, one)
  end

  # Metric, not ink: a box sized to the ink would breathe as the digits changed
  # from "100" to "1'0", on every frame of a drag.
  def test_ascent_and_descent_do_not_depend_on_the_string
    a = Renderer.measure('111', 15.0)
    b = Renderer.measure("2'g", 15.0)
    assert_in_delta(a[:asc], b[:asc])
    assert_in_delta(a[:desc], b[:desc])
  end

  def test_the_bucket_is_the_physical_pixel_size
    UI.scale_factor = 2.0
    assert_equal(30, Renderer.measure('1', 15.0)[:bucket])
  ensure
    UI.scale_factor = 1.0
  end

  def test_measure_survives_an_empty_string
    assert_in_delta(0.0, Renderer.measure('', 15.0)[:w])
  end

  # M4's draw ALWAYS falls back, and says so by returning false. M6 changes the
  # inside of this method and no call site.
  def test_draw_reports_that_it_fell_back
    canvas = RecordingCanvas.new
    refute(Renderer.draw(canvas, '120', 15.0, [10.0, 20.0], [1.0, 0.0], :colour))
    assert_equal([[10.0, 20.0, '120', 15.0]], canvas.texts)
  end

  def test_draw_refuses_an_empty_string_or_a_nil_origin
    canvas = RecordingCanvas.new
    refute(Renderer.draw(canvas, '', 15.0, [0.0, 0.0], [1.0, 0.0], :c))
    refute(Renderer.draw(canvas, '12', 15.0, nil, [1.0, 0.0], :c))
    assert_empty(canvas.texts)
  end

  def test_degradation_is_recorded_once
    refute(Renderer.degraded?)
    assert(Renderer.degrade!('tessellator raised'))
    refute(Renderer.degrade!('again'))
    assert_equal('tessellator raised', Renderer.degrade_reason)
  end

  # ----------------------------------------------------------------- fixtures

  class RecordingCanvas
    def texts
      @texts ||= []
    end

    def text_fallback(x, y, str, size, _color, _align = nil)
      texts << [x, y, str, size]
      true
    end
  end

end

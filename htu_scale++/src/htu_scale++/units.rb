# frozen_string_literal: true

module HtuScalePlusPlus
  # THE only public length formatter and the only length parser.
  #
  # One owner, because the alternative is what every version of this design
  # started with: `render/` calling `to_s`, the dialog calling `to_l`, and the
  # VCB doing its own thing — three code paths that agree until the user
  # switches the model to Fractional, at which point the label says `1'6"`, the
  # dialog says `18.0` and the favourite round-trips to `1.5`.
  #
  # WE NEVER FORMAT A LENGTH OURSELVES. `Length#to_s` honours the model's own
  # unit, format and precision settings — including Architectural and
  # Fractional, which no amount of sprintf reproduces — so the display path is
  # `Float -> Length -> String -> sanitise`, and the only thing we add is the
  # sanitise step, which exists because we may have to draw the result with a
  # 86-glyph font rather than the host's.
  module Units
    UNIT_SUFFIX = {
      0 => '"',
      1 => "'",
      2 => 'mm',
      3 => 'cm',
      4 => 'm',
      5 => 'yd'
    }.freeze

    # Length#to_s prefixes this when the value does not fit the model's display
    # precision. We strip it: the label is a rounded display of a number the
    # user is actively dragging, every value in it is approximate by
    # construction, and a tilde that appears and disappears mid-drag reads as a
    # glitch rather than as information. The underlying Float is never rounded —
    # only what is drawn.
    APPROX_PREFIX = /\A\s*~\s*/.freeze

    # A VCB entry of "10;20;30" sets all three axes. Semicolon first because
    # comma is the decimal separator in the locales most likely to type three
    # values, and `10,5` must stay one number there.
    MULTI_SPLIT = /[;]/.freeze

    class << self
      # @param inches [Numeric] world inches
      # @return [String] ready to draw
      def format(inches)
        value = inches.to_f
        return sanitize('0') unless value.finite?

        sanitize(value.to_l.to_s.sub(APPROX_PREFIX, ''))
      rescue StandardError => e
        Log.exception('Units.format', e)
        # Never return nil: a nil label crashes the renderer, and a raw decimal
        # is still a true statement about the object.
        sanitize(::Kernel.format('%.3f', inches.to_f))
      end

      # A viewport dimension carries the NUMBER only (D86, reversing D80): the
      # product owner's reference reads `800 / 400 / 386`, not `800 mm`.
      #
      # This has to STRIP, not merely refrain from adding. SketchUp's own
      # formatter emits `800 mm` on any model that has not ticked "Suppress
      # units display", so D80 — which appended a suffix only when one was
      # missing — was a no-op on every default model. The `mm` in the screenshot
      # came from SketchUp, and deleting D80 alone would have changed nothing at
      # all on screen. Measured before writing this, not assumed.
      #
      # IMPERIAL MARKS ARE NOT STRIPPED. `2' 6"` without them is `2 6`, which is
      # not a shorter label but a false one. Only word units come off.
      #
      # Driven by the model's declared unit rather than by "delete any trailing
      # letters", so a unit this table does not know keeps its suffix instead of
      # being silently mangled.
      IMPERIAL_MARKS = ['"', "'"].freeze

      def format_dimension(inches, model)
        text = format(inches)
        suffix = dimension_suffix(model)
        return text if suffix.nil? || IMPERIAL_MARKS.include?(suffix)

        stripped = text.sub(/\s*#{Regexp.escape(suffix)}\s*\z/i, '')
        stripped.strip.empty? ? text : sanitize(stripped)
      end

      # @return [Float, nil] inches. nil means "the user typed something that is
      #   not a length", which every caller reports rather than guessing at.
      def parse(str)
        text = str.to_s.strip
        return nil if text.empty?

        value = text.to_l
        return nil unless value.to_f.finite?

        value.to_f
      rescue ArgumentError
        # to_l raises ArgumentError on anything it cannot read. That is the
        # normal path for a typo, not an exceptional one, so it is not logged.
        nil
      rescue StandardError => e
        Log.exception('Units.parse', e)
        nil
      end

      # One value, or exactly three. Anything else is a typo, and a partial
      # apply — two axes moved, one silently left — is worse than a refusal.
      #
      # @return [Array<Float>, nil] one or three inch values
      def parse_multi(str)
        parts = str.to_s.split(MULTI_SPLIT).map(&:strip).reject(&:empty?)
        return nil unless [1, 3].include?(parts.size)

        out = parts.map { |part| parse(part) }
        out.include?(nil) ? nil : out
      end

      # A dimensionless multiplier: "2", "0.5", "1.25". Uses to_f, NOT to_l —
      # `2` typed as a factor means "twice as big", and to_l would read it as
      # two inches and silently resize a 4-foot cabinet to 2 inches.
      #
      # @return [Float, nil]
      def parse_factor(str)
        text = str.to_s.strip
        return nil unless text =~ /\A[+-]?(\d+\.?\d*|\.\d+)\z/

        value = text.to_f
        return nil unless value.finite? && !value.zero?

        value
      end

      private

      def dimension_suffix(model)
        options = model && model.options['UnitsOptions']
        code = options && options['LengthUnit']
        code.nil? ? nil : UNIT_SUFFIX[code.to_i]
      rescue StandardError => e
        Log.exception('Units.dimension_suffix', e)
        nil
      end

      def sanitize(str)
        Render::Text::LengthFormat.sanitize(str)
      end
    end
  end
end

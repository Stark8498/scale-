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

      # Main viewport dimensions always name their unit, as a dimension in a
      # screenshot has no surrounding Model Info panel to disambiguate it.
      # SketchUp's formatter still owns conversion, precision, decimal marks
      # and architectural/fractional notation; this only restores the current
      # unit suffix when "Suppress units display" removed it.
      def format_dimension(inches, model)
        text = format(inches)
        suffix = dimension_suffix(model)
        return text if suffix.nil? || suffix_present?(text, suffix)

        separator = suffix.length > 1 ? ' ' : ''
        sanitize("#{text}#{separator}#{suffix}")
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

      def suffix_present?(text, suffix)
        case suffix
        when '"' then text.include?('"')
        when "'" then text.include?("'") || text.include?('"')
        else text =~ /#{Regexp.escape(suffix)}\s*\z/i
        end
      end

      def sanitize(str)
        Render::Text::LengthFormat.sanitize(str)
      end
    end
  end
end

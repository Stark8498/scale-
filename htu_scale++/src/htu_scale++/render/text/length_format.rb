# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # What a length string is allowed to contain, and what to do about
      # anything else.
      #
      # THE RULE, and it is the one that decides the shape of this module: a
      # character we cannot draw becomes a VISIBLE marker, never a silent drop.
      # `150 mm` rendering as `150 m` is wrong data presented as correct, which
      # for a dimension tool is the worst failure available — worse than a
      # missing label, worse than a crash, because the user acts on it.
      #
      # The subset is DERIVED from the glyph asset's own keys rather than
      # hand-listed here, so the Ruby side cannot drift from what was actually
      # built. When the asset is unavailable the subset falls back to
      # ASCII_FALLBACK, which is what the fallback text path (draw_text with the
      # host font) can be relied on to have.
      module LengthFormat
        # The generator's CHARSET minus the two non-ASCII characters, used only
        # when the asset will not load — in which case we are drawing through
        # draw_text with the host's own font anyway.
        ASCII_FALLBACK = (
          " 0123456789abcdefghijklmnopqrstuvwxyz" \
          "ABCDEFGHIJKLMNOPQRSTUVWXYZ'\"()[]{}+-*/=.,:;?!#%"
        ).chars.freeze

        # Characters SketchUp's own Length#to_s can emit that the subset does
        # not carry, mapped to something it does. Written as escapes on purpose:
        # three of these are spaces that no diff can tell apart.
        #
        # The approximate-value marker `~` is deliberately NOT here. It is a
        # prefix meaning "rounded for display", and Units.format strips it
        # before sanitising — see the note there.
        TRANSLIT = {
          "″" => '"',  # double prime
          "“" => '"',  # left double quote
          "”" => '"',  # right double quote
          "′" => "'",  # prime
          "‘" => "'",  # left single quote
          "’" => "'",  # right single quote
          "–" => '-',  # en dash
          "—" => '-',  # em dash
          "−" => '-',  # minus sign
          " " => ' ',  # no-break space
          " " => ' ',  # thin space
          " " => ' '   # narrow no-break space
        }.freeze

        # The marker itself has to come from inside the subset, which rules out
        # the usual replacement box. `#` is unmistakable, is never produced by
        # Length#to_s, and survives the fallback path.
        TOFU = '#'

        class << self
          # @return [Array<String>] one-character strings
          def subset
            @subset ||= begin
              font = Font.default
              font.available? ? font.chars.dup.freeze : ASCII_FALLBACK
            end
          end

          def include?(char)
            subset_index.key?(char)
          end

          # Translit, then downcase, then mark anything still unrepresentable.
          #
          # Downcasing is deliberate: the asset carries both cases, but
          # Length#to_s emits no capitals of its own, so normalising means the
          # glyph cache holds one entry per digit rather than two.
          def sanitize(str)
            out = +''
            str.to_s.each_char do |raw|
              char = TRANSLIT.fetch(raw, raw).downcase
              if include?(char)
                out << char
              else
                note_missing(raw)
                out << TOFU
              end
            end
            out
          end

          # Every character that has ever been marked this session, with a
          # count. Surfaces in diagnostics: one user in a locale we did not
          # anticipate is worth more than any amount of guessing about what
          # Length#to_s can emit.
          def missing_report
            missing.dup
          end

          def missing?
            !missing.empty?
          end

          # Test seam, and a development reload after `rake glyphs`.
          def forget!
            @subset = nil
            @subset_index = nil
            @missing = nil
            self
          end

          private

          def subset_index
            @subset_index ||= subset.each_with_object({}) { |char, h| h[char] = true }
          end

          def missing
            @missing ||= {}
          end

          def note_missing(char)
            missing[char] = missing.fetch(char, 0) + 1
          end
        end
      end
    end
  end
end

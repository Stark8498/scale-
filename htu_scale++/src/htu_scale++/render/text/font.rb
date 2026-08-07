# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # The glyph asset, parsed once. THE only reader of
      # assets/glyphs/nunito-bold.json in the extension.
      #
      # Pulled forward from M6 into M4 (D44) for one reason: the dimension
      # label's box and hit quad have to be the size of the text they wrap, and
      # the asset already carries a real `adv` per glyph. Measuring from the
      # font we will eventually draw with beats an average-advance estimate that
      # M6 would then have to rip out — and it costs one JSON parse.
      #
      # What did NOT come forward is the risky half: flattening, ear clipping
      # and the glyph cache are still M6, and #commands exists here only so that
      # milestone has nothing left to add to this file.
      #
      # NEVER raises. A missing, truncated or wrong-format asset yields
      # `available? == false` and a `load_error` string; every consumer already
      # has a fallback path, because the whole text subsystem was designed
      # around the possibility that this file does not load.
      class Font
        FORMAT = 'htuscaleplusplus.glyphs/1'
        ASSET = 'nunito-bold.json'

        attr_reader :units_per_em, :ascender, :descender, :cap_height,
                    :x_height, :load_error, :family, :subfamily

        class << self
          # Memoised per process. The asset is ~50 KB of JSON and is parsed on
          # first use rather than at load time, so a session that never
          # activates the tool never pays for it.
          def default
            @default ||= new(asset_path)
          end

          def asset_path
            File.join(HtuScalePlusPlus::PATH, 'assets', 'glyphs', ASSET)
          end

          # Test seam, and a development reload after `rake glyphs`.
          def forget!
            @default = nil
          end
        end

        def initialize(path)
          @path = path
          @glyphs = {}
          @units_per_em = 1000
          @ascender = 1011
          @descender = -353
          @cap_height = 705
          @x_height = 484
          @load_error = nil
          load!
        end

        def available?
          @load_error.nil? && !@glyphs.empty?
        end

        # Every character the asset can draw, as one-character Strings.
        def chars
          @glyphs.keys
        end

        def glyph?(char)
          @glyphs.key?(char)
        end

        # @return [Float] advance width in EM units (1.0 == one em), or nil when
        #   the character is absent. Callers substitute their own fallback
        #   rather than being handed a silent zero, which would collapse the
        #   label box onto a string that still draws at full width.
        def advance(char)
          g = @glyphs[char]
          return nil if g.nil?

          g[:adv].to_f / @units_per_em
        end

        # @return [Array<Array>] ["M",x,y] / ["L",x,y] / ["Q",...] / ["C",...] /
        #   ["Z"] in raw font units with Y pointing UP. M6's flattener consumes
        #   this; nothing at M4 does.
        def commands(char)
          g = @glyphs[char]
          g ? g[:cmds] : nil
        end

        # Metric ascent/descent as a fraction of an em, which is what the
        # renderer scales by. Metric, not per-string ink: a label box that
        # breathed as the digits changed from "100" to "1'0" would jitter on
        # every mouse-move of a drag.
        def ascent_em
          @ascender.to_f / @units_per_em
        end

        def descent_em
          @descender.abs.to_f / @units_per_em
        end

        def to_s
          return "#<Font unavailable: #{@load_error}>" unless available?

          "#<Font #{@family} #{@subfamily} upem=#{@units_per_em} glyphs=#{@glyphs.size}>"
        end

        private

        def load!
          unless File.file?(@path)
            @load_error = "asset missing: #{@path}"
            return
          end

          absorb(JSON.parse(File.read(@path, :mode => 'r:UTF-8')))
        rescue JSON::ParserError => e
          @load_error = "asset is not valid JSON: #{e.message}"
          @glyphs = {}
          nil
        rescue StandardError => e
          @load_error = "#{e.class}: #{e.message}"
          @glyphs = {}
          nil
        end

        def absorb(data)
          @family = data['family']
          @subfamily = data['subfamily']
          upem = data['unitsPerEm'].to_i
          @units_per_em = upem.positive? ? upem : 1000
          @ascender = number(data['ascender'], @ascender)
          @descender = number(data['descender'], @descender)
          @cap_height = number(data['capHeight'], @cap_height)
          @x_height = number(data['xHeight'], @x_height)

          glyphs = data['glyphs']
          unless glyphs.is_a?(Hash)
            @load_error = 'asset has no glyphs table'
            return
          end

          glyphs.each do |char, entry|
            next unless entry.is_a?(Hash)

            @glyphs[char] = { :adv => number(entry['adv'], 0), :cmds => entry['cmds'] || [] }
          end
          @load_error = 'asset glyph table is empty' if @glyphs.empty?
        end

        def number(value, fallback)
          value.is_a?(Numeric) ? value : fallback
        end
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # THE text interface. Two methods, and every caller in the extension goes
      # through them.
      #
      # Two branches, and the second one always works. #draw tessellates when
      # the asset loaded and nothing has gone wrong; otherwise it hands the
      # string to Canvas#text_fallback, which is draw_text with the host's own
      # font, horizontal. The interface and #measure shipped at M4 (D44) and the
      # tessellated branch landed at M6 with NO CALL SITE CHANGES — putting the
      # riskiest subsystem in the extension (risk #4, hole bridging) on the
      # critical path to a working product was never justified, and building the
      # fallback first gave the tessellator a known-good build to be diffed
      # against.
      #
      # #measure is the same on both branches. It reads advances from the glyph
      # asset, so the label box and hit quad are the size of the text that gets
      # drawn. Under the fallback the host font's metrics differ slightly, and
      # the only consumer of the difference is a hit quad floored to a minimum
      # size anyway.
      module Renderer
        # Used only when the asset will not load. 0.55 em is Nunito Bold's mean
        # advance across the digits and the unit letters, measured from the
        # asset; it is a fallback for a fallback and never runs in a healthy
        # install.
        MEAN_ADVANCE_EM = 0.55
        FALLBACK_ASCENT_EM = 0.75
        FALLBACK_DESCENT_EM = 0.25
        # The same value every other two-pass stroke uses. Not fully opaque:
        # a solid white ring around every digit reads as a sticker, and the
        # halo's job is to separate the text from the model behind it, not to
        # replace it.
        HALO_ALPHA = 205

        class << self
          # @param str [String] already sanitised
          # @param size_lp [Float] em size in logical pixels
          # @return [Hash] w / asc / desc in LP, bucket for the glyph cache
          #
          # Ascent and descent are METRIC, not per-string ink extents. A box
          # sized to the ink would breathe as the digits changed from "100" to
          # "1'0" — on every frame of a drag.
          def measure(str, size_lp)
            size = size_lp.to_f
            font = font_or_nil
            em = if font
                   str.to_s.each_char.sum { |c| font.advance(c) || MEAN_ADVANCE_EM }
                 else
                   str.to_s.length * MEAN_ADVANCE_EM
                 end
            {
              :w => em * size,
              :asc => (font ? font.ascent_em : FALLBACK_ASCENT_EM) * size,
              :desc => (font ? font.descent_em : FALLBACK_DESCENT_EM) * size,
              # The SAME expression #draw will use, so the box always fits the
              # text it wraps rather than the text at some other zoom.
              :bucket => Cache.bucket_for(size)
            }
          rescue StandardError => e
            Log.exception('Renderer.measure', e)
            { :w => str.to_s.length * MEAN_ADVANCE_EM * size_lp.to_f,
              :asc => FALLBACK_ASCENT_EM * size_lp.to_f,
              :desc => FALLBACK_DESCENT_EM * size_lp.to_f,
              :bucket => 0 }
          end

          # @param origin_lp [Array(Float,Float)] the label's CENTRE
          # @param dir_lp [Array(Float,Float)] unit baseline direction; ignored
          #   on the fallback branch, which can only draw horizontally
          # @return [Boolean] false when the fallback was used
          #
          # THE OUTERMOST OF THREE FALLBACKS. Cache catches a per-glyph fault
          # and costs that character its fill; this catches everything Cache
          # could not localise and drops the whole session to the host font.
          # Session-wide and once, not per frame: a fault that happened on this
          # string will happen on the next one, and retrying it sixty times a
          # second turns one bad glyph into an unusable extension.
          def draw(canvas, str, size_lp, origin_lp, dir_lp, color, halo: true)
            return false if str.nil? || str.empty? || origin_lp.nil?

            if usable?
              begin
                return true if paint(canvas, str, size_lp.to_f, origin_lp, dir_lp, color, halo)
              rescue StandardError => e
                degrade!("#{e.class}: #{e.message}")
              end
            end
            canvas.text_fallback(origin_lp[0], origin_lp[1], str, size_lp, color)
            false
          end

          # True once the tessellated path has given up for this session.
          def degraded?
            @degraded ? true : false
          end

          # Idempotent and session-wide: one bad glyph must not make us retry
          # the tessellator sixty times a second for the rest of the session.
          def degrade!(reason)
            return false if @degraded

            @degraded = reason.to_s
            Log.warn("Renderer degraded: #{reason}")
            true
          end

          def degrade_reason
            @degraded
          end

          def forget!
            @degraded = nil
            self
          end

          private

          def usable?
            !degraded? && !font_or_nil.nil?
          end

          # THREE draw calls at the very worst, whatever the string length.
          #
          #   1. every contour of every glyph, stroked thick in the halo colour
          #   2. every trapezoid of every glyph, filled
          #   3. only if some glyph produced no fill: its contours again, in the
          #      text colour, so the character is outlined rather than absent (a
          #      dimension that silently loses a digit is the worst failure this
          #      extension has)
          #
          # The halo is the outline stroke, not a second text pass: a thick line
          # centred on the contour puts half its width outside the glyph, and
          # the fill then covers the half that fell inside. Batched GL_LINES,
          # never a strip — a strip would weld the end of every contour to the
          # start of the next and draw a web across the label.
          def paint(canvas, str, size, origin_lp, dir_lp, color, halo)
            font = Font.default
            bucket = Cache.bucket_for(size)
            Cache.sync_scale!
            run = accumulate(font, str, bucket, size, origin_lp, basis(dir_lp))
            return false if run[:fill].empty? && run[:outline].empty?

            if halo != false
              canvas.lines(run[:outline], Palette.color(:halo, :alpha => HALO_ALPHA),
                           Palette.halo_width(Metrics::GLYPH_OUTLINE_W))
            end
            canvas.quads(run[:fill], color)
            canvas.lines(run[:bare], color, Metrics::GLYPH_OUTLINE_W) unless run[:bare].empty?
            true
          end

          # Pen walks left to right in em; the string is centred on origin_lp,
          # which is what every caller means by "put the label here".
          def accumulate(font, str, bucket, size, origin_lp, basis)
            run = { :fill => [], :outline => [], :bare => [] }
            pen = -advance_em(font, str) * 0.5
            # Metric centring, matching #measure: the box is asc tall above the
            # baseline and desc below, so the baseline sits (asc - desc) / 2
            # below the box's middle.
            base = -(font.ascent_em - font.descent_em) * 0.5
            str.each_char do |char|
              fill = Cache.quads(char, bucket)
              outline = Cache.outline(char, bucket)
              place(outline, run[:outline], pen, base, size, origin_lp, basis)
              place(fill.empty? ? outline : fill,
                    fill.empty? ? run[:bare] : run[:fill], pen, base, size, origin_lp, basis)
              pen += font.advance(char) || MEAN_ADVANCE_EM
            end
            run
          end

          def advance_em(font, str)
            str.each_char.sum { |c| font.advance(c) || MEAN_ADVANCE_EM }
          end

          # The unit baseline direction and the glyph-up direction, in LP.
          # Screen y points DOWN and glyph y points UP, so "up" perpendicular to
          # (dx, dy) is (dy, -dx) — that one sign is the whole y flip, applied
          # per drawn vertex rather than baked into every cached glyph.
          def basis(dir_lp)
            dx = dir_lp ? dir_lp[0].to_f : 1.0
            dy = dir_lp ? dir_lp[1].to_f : 0.0
            len = Math.sqrt((dx * dx) + (dy * dy))
            return [1.0, 0.0] if len < 1.0e-9

            [dx / len, dy / len]
          end

          def place(src, out, pen, base, size, origin_lp, basis)
            return if src.nil? || src.empty?

            ox = origin_lp[0].to_f
            oy = origin_lp[1].to_f
            dx = basis[0]
            dy = basis[1]
            i = 0
            while i < src.size - 1
              gx = pen + src[i]
              gy = base + src[i + 1]
              out << ox + (size * ((gx * dx) + (gy * dy)))
              out << oy + (size * ((gx * dy) - (gy * dx)))
              i += 2
            end
          end

          def font_or_nil
            font = Font.default
            font.available? ? font : nil
          rescue StandardError
            nil
          end
        end
      end
    end
  end
end

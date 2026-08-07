# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # Tessellated glyphs, keyed by [char, bucket], in EM SPACE.
      #
      # Em space is what makes the cache worth having. A triangulation is
      # affine-invariant, so a glyph tessellated once at unit size serves every
      # size, every rotation and every position it will ever be drawn at — the
      # per-frame cost of a rotated label collapses to one 2x2 multiply per
      # vertex. The bucket is in the key only because the FLATTENING tolerance is
      # perceptual: the same glyph needs more segments at 40 px than at 12.
      #
      # A plain Hash, no LRU. The live working set is at most three text sizes
      # times a couple of device scales times the ~70 characters a dimension
      # label can contain; it never approaches a cap that eviction would help
      # with, and an evictor is one more thing that can be wrong.
      module Cache
        # A character with nothing to draw — a space, or one the asset does not
        # carry. Cached like any other so a miss is looked up once, not once per
        # frame; frozen so a caller cannot append to the shared blank.
        EMPTY = { :quads => [].freeze, :outline => [].freeze }.freeze

        class << self
          # THE bucket function, project-wide. Physical pixels, because the
          # question it answers — how finely must this curve be chopped before a
          # human stops seeing the facets — is a question about the panel, not
          # about the coordinate system we chose to work in.
          def bucket_for(size_lp)
            Px.device(size_lp).round
          end

          # @return [Array<Float>] 8 em-space Floats per filled trapezoid
          def quads(char, bucket)
            glyph(char, bucket)[:quads]
          end

          # @return [Array<Float>] em-space GL_LINES pairs around every contour
          def outline(char, bucket)
            glyph(char, bucket)[:outline]
          end

          # Both halves come out of ONE build. The obvious spelling — a store
          # entry per half, each filling itself on demand — flattens and
          # tessellates the same glyph twice, and tessellation is the single
          # most expensive thing this extension does.
          def glyph(char, bucket)
            store[[char, bucket]] ||= build(char, bucket)
          end

          def size
            store.size
          end

          def clear!
            @store = nil
            @scale = nil
            self
          end

          # The device scale is already inside the key by way of Px.device, so a
          # monitor change cannot serve stale geometry — it can only leave the
          # old monitor's entries behind. This drops them, and is the whole of
          # what it is for.
          def sync_scale!
            current = Px.scale
            clear! if @scale && (@scale - current).abs > 1.0e-6
            @scale = current
            self
          end

          private

          def store
            @store ||= {}
          end

          def build(char, bucket)
            font = Font.default
            cmds = font.available? ? font.commands(char) : nil
            return EMPTY if cmds.nil? || cmds.empty?

            upem = font.units_per_em.to_f
            # GLYPH_TOL_PX is physical pixels and the commands are font units,
            # so the tolerance crosses over here and nowhere else.
            tol = Metrics::GLYPH_TOL_PX / [bucket, 1].max.to_f * upem
            contours = Flatten.contours(cmds, tol)
            # The outline is taken FIRST and survives whatever happens to the
            # fill. A glyph that will not tessellate is still a glyph whose
            # shape we know, and the renderer draws that shape in the text
            # colour — an outlined digit is legible, and a missing one is a
            # dimension that reads as a different number.
            outline = to_em(outline_of(contours), upem)
            { :quads => to_em(fill_of(char, contours), upem), :outline => outline }
          rescue StandardError => e
            Log.warn("glyph cache failed for #{char.inspect}: #{e.class}: #{e.message}")
            EMPTY
          end

          def fill_of(char, contours)
            Tess.quads(contours)
          rescue StandardError => e
            Log.warn("glyph fill failed for #{char.inspect}: #{e.class}: #{e.message}")
            []
          end

          def outline_of(contours)
            out = []
            contours.each { |c| out.concat(Flatten.loop_lines(c)) }
            out
          end

          def to_em(flat, upem)
            return flat if upem <= 0.0

            inv = 1.0 / upem
            flat.map! { |v| v * inv }
          end
        end
      end
    end
  end
end

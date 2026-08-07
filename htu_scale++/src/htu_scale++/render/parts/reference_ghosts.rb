# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #12's visible half: the sizes of nearby objects, marked on the
      # dimension shaft you are dragging.
      #
      # It answers one question — *where would this be the same size as that?* —
      # and it answers it in place, on the rule the user is already reading,
      # rather than in a panel they would have to look away to consult.
      #
      # Layer 30, UNDER the dimension lines. A ghost is a reference mark, not a
      # dimension: if the shaft, the arrowheads or the label ever overlap one,
      # the real dimension must be the thing on top. That is also why it is drawn
      # in the leader grey and never in an axis colour.
      #
      # LABELS ARE CONDITIONAL. A tick you cannot label is still a useful tick,
      # but a label that collides with its neighbour is worse than no label at
      # all — so a ghost gets its text only when the gap to the nearest other
      # ghost is wide enough to hold it. On a crowded shaft that means a few
      # labels and many bare ticks, which is exactly how a drawing is annotated.
      module ReferenceGhosts
        Z = 30
        # Half-length of the tick, measured across the shaft. Deliberately
        # longer than a snap tick: there are tens of these, not hundreds, and
        # they have to read through the shaft they sit under.
        HALF = 7.0
        LINE_W = 1.0
        TEXT = 11.0
        # Clear air a label needs on each side before it is allowed to appear.
        LABEL_GAP = 4.0
        # Two ghosts closer together than this are ONE mark on the shaft, so the
        # second is dropped rather than composited into a smear. The header above
        # promises "tens of these, not hundreds"; `ReferenceDims` caps its scan at
        # REF_DIM_CAP = 200 rows, and nothing between the two enforced the
        # promise. Label thinning does not help — it thins the text and leaves
        # every tick (D75). Same rule, and the same reason, as SnapTicks'
        # MIN_TICK_SPACING_PX.
        MIN_GAP = 6.0
        # A ghost beyond this fraction of the current span is off the end of the
        # rule. Some headroom past 1.0, because growing towards a bigger sibling
        # is the common case and the mark has to be visible before you reach it.
        MAX_T = 1.35

        Mark = Struct.new(:x, :y, :nx, :ny, :label, :labelled, :keyword_init => true)

        class << self
          # @param dims [Array<Layout::DimPlacement>]
          # @param values [Array<Float>, nil] inches, from ReferenceDims.values
          # @return [Array<Mark>]
          def build(dims, values, text_size = TEXT)
            return [] if dims.nil? || dims.empty? || values.nil? || values.empty?

            out = []
            dims.each { |d| append_axis(out, d, values, text_size) }
            out
          end

          # Layer 30. Two calls at most: every tick on every axis in one batch,
          # then the labels that earned one.
          def paint(canvas, marks)
            return false if marks.nil? || marks.empty?

            segments = []
            marks.each do |m|
              segments << m.x - (m.nx * HALF) << m.y - (m.ny * HALF)
              segments << m.x + (m.nx * HALF) << m.y + (m.ny * HALF)
            end
            canvas.halo_lines(segments, Palette.color(:leader, :alpha => 200), LINE_W)
            paint_labels(canvas, marks)
            true
          end

          private

          def paint_labels(canvas, marks)
            marks.each do |m|
              next unless m.labelled

              Text::Renderer.draw(canvas, m.label, TEXT,
                                  [m.x + (m.nx * (HALF + 7.0)), m.y + (m.ny * (HALF + 7.0))],
                                  [1.0, 0.0], Palette.color(:leader))
            end
          end

          def append_axis(out, placement, values, text_size)
            span = placement.length_in.abs
            return if span < Metrics::MIN_EXTENT_IN

            ax, ay = placement.a_lp
            bx, by = placement.b_lp
            shaft = Geo::Vec2.len(bx - ax, by - ay)
            return if shaft < 1.0

            nx, ny = Geo::Vec2.perp((bx - ax) / shaft, (by - ay) / shaft)
            marks = place(values, span, [ax, ay], [bx - ax, by - ay], [nx, ny])
            label(marks, text_size)
            out.concat(marks)
          end

          # `values` arrives sorted ascending and de-duplicated from
          # ReferenceDims.values, so marks come out in shaft order — which both
          # the MIN_GAP thinning below and the neighbour comparison in `label`
          # depend on.
          def place(values, span, origin, along, normal)
            out = []
            values.each do |inches|
              t = inches / span
              next if t <= 0.0 || t > MAX_T

              x = origin[0] + (along[0] * t)
              y = origin[1] + (along[1] * t)
              last = out[-1]
              next if last && Geo::Vec2.len(x - last.x, y - last.y) < MIN_GAP

              out << Mark.new(:x => x, :y => y, :nx => normal[0], :ny => normal[1],
                              :label => Units.format(inches), :labelled => false)
            end
            out
          end

          # A label is allowed when both its neighbours are further away than
          # the text is wide. Measured in LP on the shaft, so the answer changes
          # with the zoom — which is right: the same two sizes are
          # distinguishable close up and are one mark from across the room.
          def label(marks, text_size)
            marks.each_with_index do |mark, i|
              width = Text::Renderer.measure(mark.label, text_size)[:w] + LABEL_GAP
              mark.labelled = gap(marks, i - 1, mark) > width && gap(marks, i + 1, mark) > width
            end
          end

          def gap(marks, index, mark)
            other = index.negative? ? nil : marks[index]
            return Float::INFINITY if other.nil?

            Geo::Vec2.len(other.x - mark.x, other.y - mark.y)
          end
        end
      end
    end
  end
end

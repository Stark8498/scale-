# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #14's visible half: the increment grid, drawn as short ticks
      # across each dimension shaft.
      #
      # NO ARITHMETIC HAPPENS HERE. `Model::Snapping` owns both the increment
      # and the tick VALUES; this module only converts inches to a position
      # along a shaft whose length is already known. One owner, because a tick
      # drawn at 1200 mm that the drag then snaps to 1199.9 mm is worse than no
      # tick — the user aims at the mark and the number disagrees with it.
      #
      # The density check is the other reason this is not just a loop. At a
      # millimetre grid on a wall-sized object the ticks are a fifth of a pixel
      # apart: thousands of segments composited into a grey smear that hides
      # the shaft it is annotating. Below MIN_TICK_SPACING_PX the axis simply
      # gets no ticks, which is honest — there is no grid you could aim at.
      module SnapTicks
        Z = 70

        class << self
          # @param dims [Array<Layout::DimPlacement>]
          # @param table [Hash{Integer=>Array<Float>}, nil] inches, from
          #   Model::Snapping.tick_table. nil means snapping is off.
          # @return [Array<Float>] flat LP pairs for one batched GL_LINES call
          def build(dims, table)
            return [] if dims.nil? || dims.empty? || table.nil?

            out = []
            dims.each do |d|
              values = table[d.axis]
              next if values.nil? || values.size < 2

              append_axis(out, d, values)
            end
            out
          end

          # Layer 70, one call for every tick on every axis.
          def paint(canvas, segments)
            return false if segments.nil? || segments.size < 4

            canvas.lines(segments, Palette.color(:snap_tick, :alpha => 210),
                         Metrics::SNAP_TICK_W)
            true
          end

          private

          def append_axis(out, placement, values)
            span = placement.length_in.abs
            return if span < 1.0e-9

            ax, ay = placement.a_lp
            bx, by = placement.b_lp
            shaft = Geo::Vec2.len(bx - ax, by - ay)
            return if shaft < 1.0

            # Spacing in LP, which is the only unit the legibility question can
            # be asked in: the same millimetre grid is useful zoomed in and
            # invisible zoomed out.
            spacing = shaft * (values[1] - values[0]).abs / span
            return if spacing < Model::Snapping::MIN_TICK_SPACING_PX

            nx, ny = Geo::Vec2.perp((bx - ax) / shaft, (by - ay) / shaft)
            values.each_with_index do |inches, index|
              t = inches / span
              next if t.negative? || t > 1.0

              # Every fifth tick is longer, exactly as a rule is graduated —
              # it is what makes a grid countable rather than merely present.
              half = (index % 5).zero? ? Metrics::SNAP_TICK_MAJOR : Metrics::SNAP_TICK_MINOR
              px = ax + ((bx - ax) * t)
              py = ay + ((by - ay) * t)
              out << px - (nx * half) << py - (ny * half)
              out << px + (nx * half) << py + (ny * half)
            end
          end
        end
      end
    end
  end
end

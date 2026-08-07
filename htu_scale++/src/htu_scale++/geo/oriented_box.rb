# frozen_string_literal: true

module HtuScalePlusPlus
  module Geo
    # The target's box, expressed in DEFINITION space.
    #
    # Built from definition.bounds and NOTHING else. instance.bounds is
    # axis-aligned to the PARENT frame, so for anything rotated it reports a box
    # that is too big, centred in the wrong place, and whose corners are not on
    # the object — every one of which silently produces a wrong scale factor
    # rather than an error. `rake verify` greps for it.
    #
    # In DEF space the box IS axis-aligned, which is what makes the solver pure
    # arithmetic: the orientation lives entirely in the instance transformation,
    # and we never have to build a world-space scaling operator (see D19).
    #
    # Coordinates come out as Geom::Point3d where a point is meant and as bare
    # Float triples where the solver consumes them, because Solver takes no
    # SketchUp types at all.
    class OrientedBox
      EPSILON = 1.0e-9

      attr_reader :min, :max

      # @param definition [Sketchup::ComponentDefinition]
      def self.from_definition(definition)
        new(definition.bounds)
      end

      # @param bounds [Geom::BoundingBox] in the definition's own frame
      def initialize(bounds)
        if bounds.nil? || bounds.empty?
          @min = [0.0, 0.0, 0.0]
          @max = [0.0, 0.0, 0.0]
        else
          lo = bounds.min
          hi = bounds.max
          @min = [lo.x.to_f, lo.y.to_f, lo.z.to_f]
          @max = [hi.x.to_f, hi.y.to_f, hi.z.to_f]
        end
        @spans = [0, 1, 2].map { |i| @max[i] - @min[i] }.freeze
        @min.freeze
        @max.freeze
      end

      def spans_def
        @spans
      end

      def center_def
        Geom::Point3d.new(*center_a)
      end

      def center_a
        [0, 1, 2].map { |i| (@min[i] + @max[i]) * 0.5 }
      end

      # An empty definition (a group containing nothing) or a perfectly flat
      # one. Both are legitimate model content and neither may raise: the tool
      # refuses the target with a status hint instead.
      def empty?
        [0, 1, 2].any? { |i| @spans[i].abs < EPSILON }
      end

      def degenerate_axes
        [0, 1, 2].select { |i| @spans[i].abs < EPSILON }
      end

      # ix/iy/iz in {0, 1}: 0 = the low side of that axis, 1 = the high side.
      def corner_a(ix, iy, iz)
        [side(0, ix), side(1, iy), side(2, iz)]
      end

      def corner_def(ix, iy, iz)
        Geom::Point3d.new(*corner_a(ix, iy, iz))
      end

      # L/R x F/B x B/T — x varies fastest, so the index is the bit triple
      # ix | iy<<1 | iz<<2, which is the SAME enumeration Parts::Handles and
      # Solver.grip use. One ordering, defined once, or a handle grabs the
      # opposite corner of the one under the cursor.
      def corners_a
        out = Array.new(8)
        [0, 1].each do |iz|
          [0, 1].each do |iy|
            [0, 1].each do |ix|
              out[ix | (iy << 1) | (iz << 2)] = corner_a(ix, iy, iz)
            end
          end
        end
        out
      end

      def corners_def
        corners_a.map { |a| Geom::Point3d.new(*a) }
      end

      # @param axis [Integer] 0..2, the axis the face is perpendicular to
      # @param side [Integer] 0 = low, 1 = high
      def face_center_a(axis, side_index)
        point = center_a
        point[axis] = side(axis, side_index)
        point
      end

      def face_center_def(axis, side_index)
        Geom::Point3d.new(*face_center_a(axis, side_index))
      end

      # @param axis [Integer] the axis the edge RUNS ALONG
      # @param s1 [Integer] side on the next axis (axis+1 mod 3)
      # @param s2 [Integer] side on the axis after that (axis+2 mod 3)
      def edge_center_a(axis, s1, s2)
        point = Array.new(3)
        point[axis] = (@min[axis] + @max[axis]) * 0.5
        point[(axis + 1) % 3] = side((axis + 1) % 3, s1)
        point[(axis + 2) % 3] = side((axis + 2) % 3, s2)
        point
      end

      def edge_center_def(axis, s1, s2)
        Geom::Point3d.new(*edge_center_a(axis, s1, s2))
      end

      # The point diametrically opposite `point` through the box centre. This is
      # the fixed point for the default 'opposite' origin mode, and expressing
      # it as a reflection rather than as a corner lookup means it is correct
      # for face and edge handles too, where "the opposite corner" is undefined.
      def opposite_a(point)
        c = center_a
        [0, 1, 2].map { |i| (2.0 * c[i]) - point[i] }
      end

      def side(axis, side_index)
        side_index.zero? ? @min[axis] : @max[axis]
      end

      def to_a
        { :min => @min.dup, :max => @max.dup, :spans => @spans.dup }
      end
    end
  end
end

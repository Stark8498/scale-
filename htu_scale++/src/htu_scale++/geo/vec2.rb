# frozen_string_literal: true

module HtuScalePlusPlus
  # HtuScalePlusPlus::Geo, never HtuScalePlusPlus::Geom.
  #
  # A module named Geom inside HtuScalePlusPlus shadows the top-level ::Geom for every
  # file in the extension, so `Geom::Point3d` would resolve to our module and
  # every projection in the codebase would break — with a NameError pointing at
  # the call site rather than at the cause.
  module Geo
    # Screen-space 2D helpers. Free functions over bare Floats, not a class:
    # these run in the per-frame layout pass over up to 26 handles and 3 labels,
    # and allocating two objects per operation to wrap two Floats is the kind of
    # waste that shows up as cursor-follow stutter rather than as a slow test.
    module Vec2
      # Unit vector, or [0.0, 0.0] when the input is degenerate.
      #
      # Returning zero rather than raising or producing NaN is deliberate: the
      # caller (handle displacement) has a meaningful fallback for "no
      # direction", while a NaN reaching view.draw2d raises every frame and
      # trips the breaker, which takes out the ENTIRE overlay rather than one
      # handle.
      def self.norm(dx, dy)
        length = Math.sqrt((dx * dx) + (dy * dy))
        return [0.0, 0.0] if length < 1.0e-9

        [dx / length, dy / length]
      end

      def self.len(dx, dy)
        Math.sqrt((dx * dx) + (dy * dy))
      end

      def self.len2(dx, dy)
        (dx * dx) + (dy * dy)
      end

      def self.dot(ax, ay, bx, by)
        (ax * bx) + (ay * by)
      end

      # Left-hand perpendicular. Screen Y points DOWN, so this is the clockwise
      # quarter turn on screen — which is what the dimension-offset direction
      # needs to be consistent about.
      def self.perp(dx, dy)
        [-dy, dx]
      end

      def self.add(ax, ay, bx, by)
        [ax + bx, ay + by]
      end

      def self.sub(ax, ay, bx, by)
        [ax - bx, ay - by]
      end

      def self.scale(dx, dy, factor)
        [dx * factor, dy * factor]
      end

      def self.lerp(ax, ay, bx, by, t)
        [ax + ((bx - ax) * t), ay + ((by - ay) * t)]
      end

      # Guards every value that is about to cross into view.draw2d. One NaN is
      # an exception per frame forever; one Infinity is a driver-dependent hang.
      def self.finite?(*values)
        values.all? { |v| v.is_a?(Numeric) && v.to_f.finite? }
      end
    end
  end
end

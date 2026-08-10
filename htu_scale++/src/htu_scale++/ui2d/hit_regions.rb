# frozen_string_literal: true

module HtuScalePlusPlus
  module UI2D
    # PickHelper and InputPoint cast a ray at MODEL geometry. There is no API
    # that can hit-test our own draw2d output. So every widget records its
    # screen-space shape as it is laid out, and onMouseMove / onLButtonDown do
    # plain 2D maths against the raw x,y (normalised through Px.in_xy).
    #
    # Drawing and hit-testing MUST consume the same numbers: parts/* read shapes
    # off the Layout structs, and the registry is filled from those same structs
    # in the same pass. Nothing re-derives a position.
    #
    # Z-layers are the Hud paint order, one list: silhouette 10, triad 15,
    # leaders 20, dimension lines 40, dimension text + active box 50, handles
    # 60, tooltip 90. 30, 70 and 80 are retired gaps — the reference ghosts, the
    # snap ruler and the pet toolbar (D104, D102, D43).
    class HitRegions
      Entry = Struct.new(:kind, :id, :payload, :z, :shape, :enabled,
                         keyword_init: true)

      def initialize
        @entries = []
      end

      def clear!
        @entries.clear
        self
      end

      def size
        @entries.size
      end

      def empty?
        @entries.empty?
      end

      def each(&block)
        @entries.each(&block)
      end

      def circle(kind:, id:, payload:, z:, cx:, cy:, r:, enabled: true)
        push(kind, id, payload, z, [:circle, cx.to_f, cy.to_f, r.to_f], enabled)
      end

      def rect(kind:, id:, payload:, z:, x:, y:, w:, h:, enabled: true)
        push(kind, id, payload, z, [:rect, x.to_f, y.to_f, w.to_f, h.to_f], enabled)
      end

      # pts: Array of 4 [x,y] in order, convex, wound consistently.
      def quad(kind:, id:, payload:, z:, pts:, enabled: true)
        push(kind, id, payload, z, [:quad, pts], enabled)
      end

      def hit(x, y)
        find_hit(x, y, true)
      end

      def hit_any(x, y)
        find_hit(x, y, false)
      end

      def find(id)
        @entries.find { |e| e.id == id }
      end

      private

      def push(kind, id, payload, z, shape, enabled)
        e = Entry.new(:kind => kind, :id => id, :payload => payload, :z => z,
                      :shape => shape, :enabled => enabled)
        @entries << e
        e
      end

      # Topmost wins. Ties break toward the LATER insertion, which matches the
      # painter order in Hud (later layers draw on top), so what looks
      # clickable is clickable.
      #
      # The whole list is walked; there is no early return. docs/PLAN.md §5.3
      # has `return e if best.nil? || e.z >= best.z` here, which returns on the
      # FIRST match and so never compares z at all — it silently degrades to
      # "last inserted wins", and a tooltip drawn over a handle would swallow
      # the handle's own clicks depending only on insertion order. Walking ~30
      # entries costs nothing; the bug costs a mis-grab.
      #
      # Strict `>` is what makes the tie break toward the later insertion:
      # walking backwards, the later entry is seen first and an equal z cannot
      # displace it.
      def find_hit(x, y, require_enabled)
        best = nil
        i = @entries.size - 1
        while i >= 0
          e = @entries[i]
          i -= 1
          next if require_enabled && !e.enabled
          next unless inside?(e.shape, x, y)

          best = e if best.nil? || e.z > best.z
        end
        best
      end

      def inside?(shape, x, y)
        case shape[0]
        when :circle
          dx = x - shape[1]
          dy = y - shape[2]
          (dx * dx) + (dy * dy) <= shape[3] * shape[3]
        when :rect
          x >= shape[1] && x <= shape[1] + shape[3] &&
            y >= shape[2] && y <= shape[2] + shape[4]
        when :quad
          point_in_quad?(shape[1], x, y)
        else
          false
        end
      end

      # Winding-agnostic convex test: all cross products share a sign. Winding
      # agnostic because a dimension label's box flips orientation with the
      # text, and a test that assumed counter-clockwise would go dead on
      # exactly the labels the user rotated the model to read.
      def point_in_quad?(pts, x, y)
        sign = 0
        i = 0
        while i < 4
          ax, ay = pts[i]
          bx, by = pts[(i + 1) % 4]
          cross = ((bx - ax) * (y - ay)) - ((by - ay) * (x - ax))
          if cross > 1e-9
            return false if sign.negative?

            sign = 1
          elsif cross < -1e-9
            return false if sign.positive?

            sign = -1
          end
          i += 1
        end
        true
      end
    end
  end
end

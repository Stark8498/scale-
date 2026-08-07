# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # DEF space -> logical pixels, for one frame.
    #
    # Built fresh each time the layout rebuilds, holding the composed
    # to_world matrix so a whole frame's projections share one multiplication
    # setup rather than recomposing per point.
    #
    # EVERY projection in the extension goes through here, for two reasons.
    # First, view.screen_coords returns nil for a point that cannot be
    # projected — behind the camera, or the eye itself — and a caller that
    # forgets produces a NoMethodError inside draw, every frame. Second, its
    # output is in the host's pixel convention, which is physical up to SU2024
    # and logical from SU2025; Px.in_screen_point is the single place that
    # knows.
    class Projector
      def initialize(view, to_world)
        @view = view
        @to_world = to_world
        @cache = {}
        @bottom_z = nil
      end

      attr_reader :view, :to_world

      # @param def_point [Array(Float,Float,Float), Geom::Point3d]
      # @return [Array(Float,Float), nil] nil when unprojectable — callers MUST
      #   handle it by omitting the element, never by substituting a zero point
      #   (which silently draws the whole overlay in the top-left corner).
      def to_lp(def_point)
        world_to_lp(Geom::Point3d.new(*coords(def_point)).transform(@to_world))
      rescue StandardError => e
        Log.exception('Projector.to_lp', e)
        nil
      end

      # Project a point already expressed in world space. Ground-plane
      # dimensions use this to derive a screen offset from a world-XY vector,
      # so they do not acquire a false negative-Z component on screen.
      def world_to_lp(world_point)
        lp = Px.in_screen_point(@view.screen_coords(world_point))
        return nil if lp.nil?
        return nil unless Geo::Vec2.finite?(lp[0], lp[1])

        lp
      rescue StandardError => e
        Log.exception('Projector.world_to_lp', e)
        nil
      end

      # Memoised by identity of the coordinate triple: the box centroid and the
      # face centres are asked for repeatedly within one frame.
      def to_lp_cached(def_point)
        key = coords(def_point)
        return @cache[key] if @cache.key?(key)

        @cache[key] = to_lp(key)
      end

      # @return [Array<Array(Float,Float), nil>] 8 entries, nil where a corner
      #   could not be projected.
      def corners_lp(box)
        box.corners_a.map { |corner| to_lp(corner) }
      end

      def centroid_lp(box)
        to_lp_cached(box.center_a)
      end

      # The mean of the projected corners, used when the true centroid itself
      # cannot be projected (the camera sits inside the box). Falls back to nil
      # only when NOTHING projected, at which point there is no frame to draw.
      def average_lp(points)
        valid = points.compact
        return nil if valid.empty?

        sx = 0.0
        sy = 0.0
        valid.each do |p|
          sx += p[0]
          sy += p[1]
        end
        [sx / valid.size, sy / valid.size]
      end

      def world_point(def_point)
        Geom::Point3d.new(*coords(def_point)).transform(@to_world)
      end

      # World Z of the box's lowest corner — the plane the object stands on.
      #
      # The two ground dimensions are drawn IN this plane rather than along the
      # edge they measure (D82). A tilted group has no horizontal bottom edge at
      # all, so "put the shaft on the lowest edge" cannot deliver what the
      # product owner asked for; "put the shaft in the lowest plane" can.
      #
      # Memoised because the projector lives for exactly one frame and the box
      # does not move inside it.
      #
      # @return [Float, nil] nil only when no corner projects, at which point
      #   the caller keeps the measured edge — the pre-D82 behaviour.
      def world_bottom_z(box)
        @bottom_z = compute_bottom_z(box) if @bottom_z.nil?
        @bottom_z
      end

      # Distance from the camera eye to a DEF-space point, for ordering things
      # by depth (D77 — which of four parallel edges is nearest the viewer).
      #
      # READING the eye is fine; what `Render::Extents` refuses is ADDING it to
      # a bounding box, which drags the near plane onto the camera and clips the
      # user's model. Different sin entirely.
      #
      # @return [Float, nil] nil when the host gives us no camera, which is not
      #   an error — the caller falls back to a depth-blind order.
      def camera_depth(def_point)
        camera = @view && @view.camera
        eye = camera && camera.eye
        return nil if eye.nil?

        eye.distance(world_point(def_point)).to_f
      rescue StandardError
        nil
      end

      private

      def compute_bottom_z(box)
        zs = box.corners_a.map { |corner| world_point(corner).z.to_f }
        zs.reject { |z| z.nan? || z.infinite? }.min
      rescue StandardError => e
        Log.exception('Projector.world_bottom_z', e)
        nil
      end

      def coords(def_point)
        return def_point if def_point.is_a?(Array)

        [def_point.x.to_f, def_point.y.to_f, def_point.z.to_f]
      end
    end
  end
end

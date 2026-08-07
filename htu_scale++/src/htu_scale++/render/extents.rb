# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # getExtents for both the Tool and the Overlay. One implementation, and it
    # CANNOT return an empty box.
    #
    # An empty bounding box from getExtents makes SketchUp compute a degenerate
    # near/far plane, and the symptom is the user's model clipping the moment
    # our tool is activated — reported as "this extension breaks my viewport",
    # which is fair.
    #
    # camera.eye is deliberately NOT added. Including it is a common recipe for
    # "make sure my drawing is not clipped", and it drags the near plane
    # forward onto the camera, clipping the model instead. We draw in 2D
    # through draw2d, which is not depth-tested at all, so our own graphics
    # cannot be clipped by this box in the first place — its only job is to
    # keep the TARGET inside the frustum.
    module Extents
      FALLBACK_IN = 1.0

      class << self
        # @param session [#target, #model] duck-typed: Session is L7 and this
        #   is L4, so the type is never named here.
        # @return [Geom::BoundingBox] guaranteed non-empty
        def for(session, view)
          box = Geom::BoundingBox.new
          add_target(box, session)
          add_model(box, session) if box.empty?
          around_camera(box, view) if box.empty?
          pad_degenerate!(box)
        rescue StandardError => e
          Log.exception('Extents.for', e)
          pad_degenerate!(around_camera(Geom::BoundingBox.new, view))
        end

        private

        # A zero-thickness panel is a legitimate target — it is precisely the
        # geometry the displaced-handle feature exists for — and its world box
        # is flat on one axis.
        #
        # Whether SketchUp's own BoundingBox#empty? counts a zero-VOLUME box as
        # empty is genuinely ambiguous across the documentation and community
        # reports (the documented example only covers a freshly constructed
        # one). Rather than depend on the answer, we give every degenerate axis
        # half an inch either side. That is far below anything visible in the
        # frustum calculation and removes the whole question — which is worth
        # more than being right about it, because guessing wrong shows up as
        # the user's model clipping.
        def pad_degenerate!(box)
          return box if box.empty?

          lo = box.min
          hi = box.max
          spans = [hi.x - lo.x, hi.y - lo.y, hi.z - lo.z]
          return box if spans.all? { |s| s.abs > 1.0e-6 }

          pad = spans.map { |s| s.abs > 1.0e-6 ? 0.0 : 0.5 }
          box.add(Geom::Point3d.new(lo.x - pad[0], lo.y - pad[1], lo.z - pad[2]))
          box.add(Geom::Point3d.new(hi.x + pad[0], hi.y + pad[1], hi.z + pad[2]))
          box
        end

        # The eight WORLD corners of the oriented box — not instance.bounds,
        # which is axis-aligned to the parent frame and over-reports for
        # anything rotated.
        def add_target(box, session)
          target = session.target
          return if target.nil? || !target.valid?

          to_world = target.to_world
          target.box.corners_a.each do |corner|
            box.add(Geom::Point3d.new(*corner).transform(to_world))
          end
        rescue StandardError => e
          Log.exception('Extents.add_target', e)
          nil
        end

        def add_model(box, session)
          model = session.model
          return if model.nil?

          bounds = model.bounds
          box.add(bounds.min, bounds.max) unless bounds.nil? || bounds.empty?
        rescue StandardError => e
          Log.exception('Extents.add_model', e)
          nil
        end

        # Last resort: a one-inch cube at whatever the camera is looking at.
        # Small on purpose — it must never be the thing that decides the
        # frustum, only the thing that stops it being empty.
        def around_camera(box, view)
          centre = camera_target(view)
          box.add(Geom::Point3d.new(centre[0] - FALLBACK_IN,
                                    centre[1] - FALLBACK_IN,
                                    centre[2] - FALLBACK_IN))
          box.add(Geom::Point3d.new(centre[0] + FALLBACK_IN,
                                    centre[1] + FALLBACK_IN,
                                    centre[2] + FALLBACK_IN))
          box
        end

        def camera_target(view)
          point = view && view.camera && view.camera.target
          point ? [point.x.to_f, point.y.to_f, point.z.to_f] : [0.0, 0.0, 0.0]
        rescue StandardError
          [0.0, 0.0, 0.0]
        end
      end
    end
  end
end

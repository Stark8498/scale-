# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # The target's OWN three axes, drawn from the centre of its box out to the
      # middle of each positive face.
      #
      # Asked for as *"thiếu trục toạ độ trong vật thể"* — the coordinate axes
      # inside the object are missing (D92). Nothing in the extension said which
      # way the object was oriented: the dimension colours name an axis, but a
      # colour is not a direction, and on a rotated group the red dimension can
      # run in any screen direction at all.
      #
      # FROM THE BOX CENTRE, not from the group's true origin. The origin of a
      # Group or ComponentInstance is wherever whoever made it left it — it can
      # sit metres from the geometry, or off screen entirely, and an axis triad
      # the user cannot see is worse than none. The box centre is always inside
      # the thing being scaled, which is what was asked for.
      #
      # EACH AXIS RUNS TO BOTH OF ITS FACE HANDLES — six rays, three full lines
      # through the centre — and it runs to where that handle is actually DRAWN,
      # not to the point it means (D93). On a fat box the two are the same. On a
      # sliver, where the face handles have to fan out to stay separable, an axis
      # that stopped at the anchor pointed at empty space while the handle it was
      # about sat somewhere else with its own dotted leader: two lines saying the
      # same thing and disagreeing about it.
      #
      # So the triad is exactly half the box when nothing has moved, and follows
      # the controls when something has. Either way it grows and shrinks with the
      # object during a drag rather than floating at a fixed screen size.
      #
      # Drawn from PROJECTED points like everything else here, so it is visible
      # through the object's own geometry — the same reason the silhouette is
      # not a 3D draw. An axis triad that vanished inside a solid would be
      # decoration only for hollow models.
      module Axes
        Z = 15

        class << self
          # Layout half — pure geometry, no view.draw* of any kind.
          #
          # @param axis_lock [String, nil] draws only the locked axis when one
          #   is set (D95): under a lock the other two are not merely unused,
          #   they are unreachable, and a triad that still showed them would be
          #   pointing at controls that are not on screen.
          # @param handles [Array<Layout::Handle>, nil] this frame's handles, so
          #   an axis can end on the face handle where it is DRAWN rather than
          #   where it means. Falls back to the projected face centre for any
          #   handle that is absent — a handle set without faces, or one that
          #   failed to project.
          # @return [Array<Array>] one [axis, [x0, y0, x1, y1]] per drawable
          #   half-axis, up to six; fewer when a projection fails or a half is
          #   seen exactly end-on, and [] when the centre itself will not
          #   project.
          def build(box, projector, handles = nil, axis_lock = nil)
            centre = projector.to_lp(box.center_a)
            return [] if centre.nil?

            drawn = face_handles(handles)
            out = []
            AxisLock.visible_axes(axis_lock).each do |axis|
              [0, 1].each do |side|
                tip = drawn[(axis * 2) + side] ||
                      projector.to_lp(box.face_center_a(axis, side))
                next if tip.nil?
                # A half-axis pointing at the camera projects to a dot. Drawing
                # it would be a stray pixel of colour at the centre of the
                # triad, which reads as dirt rather than as an axis.
                next if Geo::Vec2.len(tip[0] - centre[0], tip[1] - centre[1]) < 1.0

                out << [axis, [centre[0], centre[1], tip[0], tip[1]]]
              end
            end
            out
          end

          # Keyed by `axis * 2 + side`, which is the face handle's own index
          # offset by 8 — the enumeration Handles publishes and Solver.grip
          # shares. Derived from the index rather than parsed out of the id, so
          # there is still exactly one place that decides what handle 11 is.
          #
          # @return [Hash{Integer=>Array(Float,Float)}]
          def face_handles(handles)
            out = {}
            return out if handles.nil?

            handles.each do |h|
              next unless h.role == :face

              out[h.index - 8] = h.draw_lp
            end
            out
          end

          # Layer 15: under the leaders, under the dimensions, under the
          # handles. Three calls, one per axis — three colours cannot be one
          # batch, and the alternative is a triad in a single neutral colour,
          # which would say the orientation without saying which axis is which.
          #
          # No halo. This sits INSIDE the object, under everything else, and a
          # white casing here would fight the label plates and the handles for
          # the same pixels. It is a hint about orientation, not a measurement.
          def paint(canvas, axes)
            return false if axes.nil? || axes.empty?

            # Both halves of an axis are one colour, so they are one call. Six
            # segments still cost three.
            by_axis = {}
            axes.each { |axis, seg| (by_axis[axis] ||= []).concat(seg) }
            by_axis.each do |axis, flat|
              canvas.lines(flat, Palette.axis(axis, :alpha => Palette::ALPHA[:axis_hint]),
                           Metrics::AXIS_LINE_W, Canvas::DASHED)
            end
            true
          end
        end
      end
    end
  end
end

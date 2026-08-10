# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #2: the amber outline of the target's oriented box.
      #
      # Drawn with draw2d from PROJECTED corners, not with 3D view.draw. That
      # is deliberate and is what the word "silhouette" in the requirement
      # means: it is always visible, including through the object's own
      # geometry and through anything in front of it. A depth-tested 3D box
      # would disappear behind the very thing it is outlining, which is exactly
      # when the user needs to see what is selected.
      #
      # Two draw calls for all twelve edges, ever: one halo pass, one colour
      # pass, each a single batched GL_LINES.
      module Silhouette
        Z = 10

        # Layout half — pure geometry, no view.draw* of any kind.
        def self.build(box, projector)
          corners = projector.corners_lp(box)
          centroid = projector.centroid_lp(box) || projector.average_lp(corners)
          {
            :corners_lp => corners,
            :segments => Prims.box_edges(corners),
            :centroid_lp => centroid
          }
        end

        # Paint half. ONE call: the yellow stroke, bare (D87).
        #
        # There WAS a dark halo here, and it was the one place in the extension
        # where the two-pass technique inverted — a white halo under amber on
        # SketchUp's near-white default sky is two invisible strokes stacked, so
        # this one went dark instead. The product owner's reference has no dark
        # edge on its yellow box, so the halo is gone.
        #
        # The cost is real and is accepted rather than hidden: bare yellow on a
        # white or pale-yellow face has very little contrast, and the silhouette
        # is what tells the user WHICH object is selected. If that turns out to
        # matter on real models, the fix is a halo again, not a different
        # yellow — no yellow is legible on yellow.
        def self.paint(canvas, segments)
          return false if segments.nil? || segments.size < 4

          canvas.lines(segments, Palette.color(:selection), Metrics::SILHOUETTE_W)
          true
        end
      end
    end
  end
end

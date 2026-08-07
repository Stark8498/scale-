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

        # Paint half.
        #
        # The halo is DARK here, not white. Everywhere else in the extension a
        # white halo separates a coloured stroke from the model behind it, but
        # amber under white on SketchUp's near-white default sky is two
        # invisible strokes stacked. This is the one place the technique has to
        # invert.
        def self.paint(canvas, segments)
          return false if segments.nil? || segments.size < 4

          canvas.halo_lines(segments,
                            Palette.color(:selection),
                            Metrics::SILHOUETTE_W,
                            Canvas::SOLID,
                            :halo => Palette.color(:bbox_halo))
          true
        end
      end
    end
  end
end

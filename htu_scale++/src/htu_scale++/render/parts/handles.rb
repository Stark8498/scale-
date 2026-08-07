# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #6: handles displaced by a FIXED NUMBER OF PIXELS away from the
      # box, joined back to their true positions by dotted leaders.
      #
      # The point is thin objects. A 0.01" panel projects its eight corners into
      # a cluster a few pixels across at any useful zoom, and eight overlapping
      # grab targets are one grab target. Displacing radially by a constant
      # screen distance fans them out at every zoom level without changing what
      # they mean — the leader keeps the meaning attached.
      #
      # Two failure modes, both handled here rather than discovered in the
      # viewport:
      #
      #   1. A handle that projects ONTO the centroid has no radial direction.
      #      Normalising a zero vector yields NaN, one NaN coordinate makes
      #      draw2d raise, and the breaker then disables the entire HUD for one
      #      bad handle. FALLBACK_ANGLE covers it.
      #   2. Radial displacement alone does NOT separate handles that project to
      #      nearly the same point — they share a radial direction and move
      #      together. That is Top/Front/Side view, which is where users live.
      #      One relaxation pass fixes it (risk #5).
      module Handles
        Z = 60

        # One fill per state. The glyph is a disc, so there are no faces to
        # shade — state is carried by hue alone, which is what survives being
        # 12 logical pixels across (D76).
        FILL = {
          :idle => :handle_fill,
          :hover => :accent_hover,
          :active => :accent
        }.freeze

        # The ring and cross stay dark through every state: they are what makes
        # the disc read as a control rather than a dot, and losing them on hover
        # would make the hovered handle the least legible one on screen.
        OUTLINE = { :idle => :handle_edge, :hover => :handle_edge,
                    :active => :handle_edge }.freeze

        STATES = %i[idle hover active].freeze

        # One deterministic angle per handle index, used when the radial vector
        # degenerates. Golden angle, so no two indices in 0..25 collide and the
        # fan looks deliberate rather than random.
        FALLBACK_ANGLE = Array.new(Metrics::HANDLE_CAP) { |i| i * 2.399963229728653 }

        # THE enumeration, and it is stable across frames and shared with
        # Solver.grip through the Handle struct:
        #
        #   0..7    corners   index = ix | iy<<1 | iz<<2   (Geo::OrientedBox's order)
        #   8..13   faces     index = 8  + axis*2 + side
        #   14..25  edges     index = 14 + axis*4 + s1*2 + s2
        #
        # Defined once, or a handle grabs the opposite corner of the one under
        # the cursor and the object grows the wrong way.
        #
        # 'faces' is the six face centres ALONE. It is here because SketchUp's
        # own Scale tool can be reduced to exactly that set, and people who work
        # that way want it — but the native route is `Behavior#no_scale_mask`,
        # which is written into the ComponentDefinition and therefore saved in
        # the .skp. Ours is a render-time filter over the same enumeration: the
        # document is never touched, and turning it off cannot destroy a mask
        # somebody else set (D74).
        SETS = {
          'corners' => (0..7),
          'faces' => (8..13),
          'corners_faces' => (0..13),
          'all' => (0..25)
        }.freeze

        class << self
          # Layout half — pure geometry, no view.draw* of any kind.
          #
          # @param centroid_lp [Array(Float,Float), nil] already computed by the
          #   silhouette pass; passed in rather than reprojected so the leaders
          #   converge on exactly the point the box is drawn around.
          # @return [Array<Layout::Handle>]
          def build(target, input, projector, registry, centroid_lp)
            box = target.box
            items = []
            return items if centroid_lp.nil?

            cx, cy = centroid_lp
            enumerate(box, input.handle_set).each do |d|
              anchor = projector.to_lp(d[:anchor_def])
              # An unprojectable handle is OMITTED, and no hit region is
              # registered for it. Substituting a zero point would put a
              # clickable target in the top-left corner of the viewport.
              next if anchor.nil?

              items << place(d, anchor, cx, cy)
            end

            separate!(items, Metrics::HANDLE_SIZE + 2.0)
            finish!(items, input, registry)
            items
          end

          # @return [Array<Hash>] the handle definitions for this set, in index
          #   order.
          def enumerate(box, handle_set)
            wanted = SETS.fetch(handle_set.to_s, SETS['corners_faces'])
            out = []
            corners(box) { |d| out << d if wanted.include?(d[:index]) }
            faces(box) { |d| out << d if wanted.include?(d[:index]) }
            edges(box) { |d| out << d if wanted.include?(d[:index]) }
            out
          end

          # Relaxation, to convergence rather than to a fixed count.
          #
          # A fixed pixel offset along the RADIAL direction makes the offset
          # zoom-independent, but two handles that project to nearly the same
          # screen point share that direction and stay coincident after
          # offsetting.
          #
          # THE DESIGN SAID ONE PASS, AND ONE PASS IS NOT ENOUGH (D76). Pushing
          # A off B moves A into C, and a single sweep never revisits A. With
          # fourteen handles that left the odd near-miss; with all twenty-six it
          # left EIGHT handles whose own centre, clicked, grabs a different
          # handle — measured on a plain 10x4x2 box, not a contrived one. Since
          # a handle is the one thing here that edits geometry, grabbing the
          # wrong one silently resizes the wrong axis.
          #
          # Iterating fixes it because each sweep strictly reduces the total
          # overlap. MAX_PASSES is a guard against a pathological arrangement
          # that oscillates, not an expected limit — 26 items converge in three
          # or four, and a sweep is microseconds.
          MAX_PASSES = 8

          def separate!(items, min_d)
            n = items.size
            return items if n < 2

            items.sort_by! { |h| h.draw_lp[0] }
            MAX_PASSES.times do
              moved = false
              i = 0
              while i < n - 1
                j = i + 1
                while j < n
                  moved = true if push_apart(items[i].draw_lp, items[j].draw_lp, min_d)
                  j += 1
                end
                i += 1
              end
              break unless moved
            end
            items
          end

          # ------------------------------------------------------------- paint

          # Layer 20: every leader in ONE stippled GL_LINES call, plus every
          # anchor dot in one GL_TRIANGLES call. Interleaving per handle would
          # cost 52 draw calls to say the same thing.
          def paint_leaders(canvas, items)
            return false if items.nil? || items.empty?

            lines = []
            dots = []
            items.each do |h|
              next if same_point?(h.anchor_lp, h.draw_lp)

              lines << h.anchor_lp[0] << h.anchor_lp[1] << h.draw_lp[0] << h.draw_lp[1]
              dots.concat(Prims.disc_tris(h.anchor_lp[0], h.anchor_lp[1],
                                          Metrics::ANCHOR_DOT_R, 8))
            end
            canvas.lines(lines, Palette.color(:leader, :alpha => 175),
                         Metrics::LEADER_W, Canvas::DOTTED)
            canvas.tris(dots, Palette.color(:leader, :alpha => 200))
            true
          end

          # Layer 60. Batched by state so the whole set costs a fixed number of
          # calls no matter how many handles are on screen: one fill per state
          # present, then one halo pass and one colour pass per state for every
          # ring and cross.
          #
          # The glyph geometry is built ONCE per handle and threaded through
          # both passes. Rebuilding it per pass was the same trig twice a frame
          # for identical numbers.
          def paint(canvas, items)
            return false if items.nil? || items.empty?

            pairs = items.map { |h| [h, Prims.disc_glyph(h.draw_lp[0], h.draw_lp[1],
                                                         Metrics::HANDLE_SIZE)] }
            by_state = pairs.group_by { |h, _glyph| h.state }
            STATES.each do |state|
              group = by_state[state]
              paint_fills(canvas, group, state) unless group.nil? || group.empty?
            end
            paint_strokes(canvas, pairs, by_state)
            true
          end

          private

          # ------------------------------------------------------- enumeration

          def corners(box)
            [0, 1].each do |iz|
              [0, 1].each do |iy|
                [0, 1].each do |ix|
                  index = ix | (iy << 1) | (iz << 2)
                  anchor = box.corner_a(ix, iy, iz)
                  yield(:id => :"c#{index}", :role => :corner, :index => index,
                        :axes => [0, 1, 2], :uniform => true,
                        :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
                end
              end
            end
          end

          def faces(box)
            [0, 1, 2].each do |axis|
              [0, 1].each do |side|
                anchor = box.face_center_a(axis, side)
                yield(:id => :"f#{axis}#{side}", :role => :face,
                      :index => 8 + (axis * 2) + side,
                      :axes => [axis], :uniform => false,
                      :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
              end
            end
          end

          # `axis` is the one the edge RUNS ALONG, so the two axes an edge
          # handle can drive are the other two.
          def edges(box)
            [0, 1, 2].each do |axis|
              [0, 1].each do |s1|
                [0, 1].each do |s2|
                  anchor = box.edge_center_a(axis, s1, s2)
                  yield(:id => :"e#{axis}#{s1}#{s2}", :role => :edge,
                        :index => 14 + (axis * 4) + (s1 * 2) + s2,
                        :axes => [(axis + 1) % 3, (axis + 2) % 3], :uniform => false,
                        :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
                end
              end
            end
          end

          # ---------------------------------------------------------- placement

          def place(d, anchor, cx, cy)
            ux, uy = radial(anchor, cx, cy, d[:index])
            off = Metrics::HANDLE_OFFSET
            Layout::Handle.new(
              :id => d[:id], :role => d[:role], :index => d[:index],
              :axes => d[:axes], :uniform => d[:uniform],
              :anchor_def => d[:anchor_def], :opposite_def => d[:opposite_def],
              :anchor_lp => anchor,
              :draw_lp => [anchor[0] + (ux * off), anchor[1] + (uy * off)],
              :radius_lp => (Metrics::HANDLE_SIZE * 0.5) + Metrics::HANDLE_HIT_SLOP,
              :state => :idle
            )
          end

          def radial(anchor, cx, cy, index)
            rx = anchor[0] - cx
            ry = anchor[1] - cy
            len = Math.sqrt((rx * rx) + (ry * ry))
            # Below half a pixel there is no direction to speak of, and the
            # normalisation that would produce one produces NaN instead.
            return [Math.cos(FALLBACK_ANGLE[index]), Math.sin(FALLBACK_ANGLE[index])] if len < 0.5

            [rx / len, ry / len]
          end

          # @return [Boolean] whether the pair actually had to be moved, which is
          #   what tells `separate!` it has not converged yet.
          def push_apart(a, b, min_d)
            dx = b[0] - a[0]
            dy = b[1] - a[1]
            d = Math.sqrt((dx * dx) + (dy * dy))
            return false if d >= min_d

            if d < 1.0e-6
              # Exactly coincident: any direction will do, but it has to be the
              # SAME direction every frame or the pair vibrates.
              ux = 1.0
              uy = 0.0
            else
              ux = dx / d
              uy = dy / d
            end
            push = (min_d - d) * 0.5
            a[0] -= ux * push
            a[1] -= uy * push
            b[0] += ux * push
            b[1] += uy * push
            true
          end

          # State and hit regions come AFTER relaxation, so what is registered
          # is where the handle actually ends up.
          def finish!(items, input, registry)
            items.each do |h|
              h.state = if input.dragging_handle_id == h.id then :active
                        elsif input.hover_id == h.id then :hover
                        else :idle
                        end
              registry.circle(:kind => :handle, :id => h.id, :payload => h, :z => Z,
                              :cx => h.draw_lp[0], :cy => h.draw_lp[1], :r => h.radius_lp)
            end
            items
          end

          # ------------------------------------------------------------- paint

          def paint_fills(canvas, group, state)
            flat = []
            group.each { |_h, glyph| flat.concat(glyph[:fill]) }
            canvas.tris(flat, Palette.color(FILL.fetch(state, :handle_fill)))
          end

          # The halo goes under EVERY outline in one pass before any coloured
          # stroke lands, because draw2d composites in call order with no depth
          # test: interleaving per handle would let each halo gnaw the outline
          # of the handle drawn before it.
          def paint_strokes(canvas, pairs, by_state)
            all = []
            pairs.each { |_h, glyph| all.concat(glyph[:outline]) }
            canvas.lines(all, Palette.color(:halo, :alpha => 205),
                         Palette.halo_width(Metrics::HANDLE_OUTLINE_W))

            STATES.each do |state|
              group = by_state[state]
              next if group.nil? || group.empty?

              outline = []
              spokes = []
              group.each do |_h, glyph|
                outline.concat(glyph[:outline])
                spokes.concat(glyph[:spokes])
              end
              colour = Palette.color(OUTLINE.fetch(state, :handle_edge))
              canvas.lines(spokes, colour, Metrics::HANDLE_SPOKE_W)
              canvas.lines(outline, colour, Metrics::HANDLE_OUTLINE_W)
            end
          end

          def same_point?(a, b)
            (a[0] - b[0]).abs < 0.5 && (a[1] - b[1]).abs < 0.5
          end
        end
      end
    end
  end
end

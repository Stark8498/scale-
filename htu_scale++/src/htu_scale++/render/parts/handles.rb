# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #6: handles drawn ON the box, moved off it only where they would
      # otherwise collide, and joined back to their true positions by dotted
      # leaders when they are.
      #
      # D90 REVERSED THE DEFAULT. Every handle used to be displaced 34 LP
      # radially outward from the centroid, unconditionally. The reason was thin
      # objects — a 0.01" panel projects its eight corners into a cluster a few
      # pixels across at any useful zoom, and eight overlapping grab targets are
      # one grab target — and the reason is still true. But applying the cure to
      # every object gave an ordinary box a rosette of twenty-six dots floating
      # in its middle, attached to nothing the eye could see, and the handles
      # stopped drawing the shape of the thing being scaled.
      #
      # `separate!` already fixes the thin-panel case, and it is the ONLY thing
      # that needs to: it moves a handle exactly when a handle is too close to
      # another one. So the displacement is now entirely its output. On a fat box
      # nothing moves, no leader is drawn, and the handles sit on the corners,
      # edge midpoints and face centres they mean.
      #
      # The failure mode that remains is the one relaxation exists for: handles
      # that project to nearly the same point. That is Top/Front/Side view, which
      # is where users live. It needs SEVERAL passes, not one (D76).
      #
      # The NaN that FALLBACK_ANGLE used to guard is gone with the radial vector
      # that produced it — there is no longer a direction to normalise.
      module Handles
        Z = 60

        # One fill per state. The glyph is a flat square, so there are no faces
        # to shade — state is carried by hue alone, which is what survives being
        # 9 logical pixels across (D76).
        FILL = {
          :idle => :handle_fill,
          :hover => :accent_hover,
          :active => :accent,
          # D105: the pointer is on a dimension number, so it is not on any of
          # these. They stay drawn and stay clickable — muting is emphasis, not
          # a mode.
          :muted => :handle_muted
        }.freeze

        # The outline stays dark through every state: it is what makes the
        # square read as a control rather than a dot, and losing it on hover
        # would make the hovered handle the least legible one on screen.
        OUTLINE = { :idle => :handle_edge, :hover => :handle_edge,
                    :active => :handle_edge, :muted => :handle_edge }.freeze

        STATES = %i[idle hover active muted].freeze

        # Most capable first. A corner drives three axes, an edge two, a face
        # one — so when several handles land on one place, the corner is the one
        # worth keeping (D100).
        ROLE_RANK = { :corner => 0, :edge => 1, :face => 2 }.freeze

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

        # AN AXIS LOCK COLLAPSES THE SET TO TWO (D94), and it OVERRIDES the
        # handle_set rather than intersecting with it. Which tokens count is
        # Render::AxisLock's to say, not this module's (D95).
        #
        # Under `axis_lock` = 'x' every handle does the same thing: it scales X
        # about the reflection of itself, and for X that reflection is the same
        # point for every handle on the same side. The four corners with ix=1,
        # the four edges, the face — one behaviour, nine grab targets, and
        # twenty-six on screen saying there were twenty-six choices. That is
        # what was reported: *"tôi chuyển sang X only vẫn nhiều điểm point"*.
        #
        # An override, not an intersection, because `handle_set` = 'corners' has
        # no face handles in it and the intersection would be EMPTY — an object
        # with an axis lock and no way to drag it.
        #
        # 'xyz' is deliberately NOT collapsed: under uniform scaling the fixed
        # point differs in all three coordinates, so all twenty-six really are
        # twenty-six distinct results. The rule is "show a handle when it does
        # something no other handle does", and only x/y/z fail it.

        class << self
          # Layout half — pure geometry, no view.draw* of any kind.
          #
          # Took the projected centroid until D90, to displace radially away
          # from it. Nothing displaces radially any more, so it does not — and a
          # box whose centroid failed to project no longer loses its handles.
          #
          # @return [Array<Layout::Handle>]
          def build(target, input, projector, registry)
            box = target.box
            items = []
            flat = flat_axes(box, projector)
            collapse(enumerate(box, input.handle_set, input.axis_lock), flat).each do |d|
              anchor = projector.to_lp(d[:anchor_def])
              # An unprojectable handle is OMITTED, and no hit region is
              # registered for it. Substituting a zero point would put a
              # clickable target in the top-left corner of the viewport.
              next if anchor.nil?

              items << place(d, anchor)
            end

            separate!(items, Metrics::HANDLE_MIN_GAP)
            finish!(items, input, registry)
            items
          end

          # The largest distance any handle was actually displaced this frame,
          # which is 0.0 on any box with room. The dimensions are placed from it
          # (D91): a shaft only has to clear where the handles ARE, and on the
          # common case that is the box edge itself.
          #
          # @return [Float] 0.0 for an empty or nil set
          def fan_lp(items)
            return 0.0 if items.nil? || items.empty?

            items.map do |h|
              Geo::Vec2.len(h.draw_lp[0] - h.anchor_lp[0], h.draw_lp[1] - h.anchor_lp[1])
            end.max.to_f
          end

          # WHICH AXES CANNOT SEPARATE THEIR OWN HANDLES (D100).
          #
          # Measured, per frame, as the screen distance between an axis's two
          # face centres — which is exactly the object's thickness along that
          # axis, in the pixels the user actually has. Below HANDLE_MIN_GAP, two
          # handles that differ only along that axis cannot both be drawn where
          # they mean: the relaxation has to shove them apart, and what the user
          # gets is a stack of squares beside a dotted leader.
          #
          # Measured on a real slab: 848 x 1074 x 17 mm projects its Z axis to
          # 6.3 LP, and all twenty-six handles end up displaced. The same slab
          # at 100 mm projects Z to 37 LP and nothing moves at all. The
          # threshold is not a taste — it is the width of a handle.
          #
          # @return [Array<Integer>] axis indices, usually empty
          def flat_axes(box, projector)
            [0, 1, 2].reject do |axis|
              a = projector.to_lp(box.face_center_a(axis, 0))
              b = projector.to_lp(box.face_center_a(axis, 1))
              # Unprojectable: say nothing rather than collapse the set on a
              # measurement we could not take.
              next true if a.nil? || b.nil?

              Geo::Vec2.len(b[0] - a[0], b[1] - a[1]) >= Metrics::HANDLE_MIN_GAP
            end
          end

          # Handles that differ ONLY along a flat axis are one place on screen,
          # so they are one handle. The rule is D94's, applied to what the
          # camera allows rather than to what the geometry means: show a handle
          # when it does something no other handle does.
          #
          # The survivor of each group is the most capable — a corner drives
          # three axes, an edge two, a face one — and ties break on the lowest
          # index, so the choice is stable frame to frame and does not depend on
          # enumeration order.
          #
          # WHAT IT COSTS, stated rather than discovered: on a flat slab you can
          # no longer choose WHICH end stays fixed while you drag the thickness.
          # The surviving handle still drives that axis — the centre keeps a
          # face handle, which is the one that does — so nothing becomes
          # impossible; the anchor is simply always the far side.
          def collapse(defs, flat_axes)
            return defs if flat_axes.empty?

            best = {}
            defs.each do |d|
              key = d[:pos].each_with_index.map { |v, i| flat_axes.include?(i) ? 0.5 : v }
              rank = [ROLE_RANK.fetch(d[:role], 9), d[:index]]
              best[key] = [rank, d] if best[key].nil? || (best[key][0] <=> rank) == 1
            end
            best.values.map(&:last).sort_by { |d| d[:index] }
          end

          # @param axis_lock [String, nil] free | x | y | z | xyz
          # @return [Array<Hash>] the handle definitions for this set, in index
          #   order.
          def enumerate(box, handle_set, axis_lock = nil)
            wanted = AxisLock.face_range(axis_lock) ||
                     SETS.fetch(handle_set.to_s, SETS['corners_faces'])
            out = []
            corners(box) { |d| out << d if wanted.include?(d[:index]) }
            faces(box) { |d| out << d if wanted.include?(d[:index]) }
            edges(box) { |d| out << d if wanted.include?(d[:index]) }
            out
          end

          # Relaxation, to convergence rather than to a fixed count. Since D90
          # this is the ONLY thing that ever moves a handle off the point it
          # means, so a handle that has room stays exactly where it belongs.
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
              items.each { |h| leash!(h) }
              break unless moved
            end
            items
          end

          # No handle may end up further than HANDLE_FAN_MAX from the point it
          # means, however hard the relaxation pushes. Applied after EVERY pass
          # rather than once at the end, so the next pass separates the clamped
          # positions rather than positions nobody will draw.
          #
          # This is what makes HANDLE_REACH — and therefore DIM_OFFSET, and
          # therefore feature #5 being clickable at all — a bound instead of an
          # assumption. Before D90 nothing stopped a crowded relaxation from
          # walking a handle straight through the dimension labels.
          def leash!(handle)
            dx = handle.draw_lp[0] - handle.anchor_lp[0]
            dy = handle.draw_lp[1] - handle.anchor_lp[1]
            d = Math.sqrt((dx * dx) + (dy * dy))
            return false if d <= Metrics::HANDLE_FAN_MAX

            k = Metrics::HANDLE_FAN_MAX / d
            handle.draw_lp[0] = handle.anchor_lp[0] + (dx * k)
            handle.draw_lp[1] = handle.anchor_lp[1] + (dy * k)
            true
          end

          # ------------------------------------------------------------- paint

          # Layer 20: every leader in ONE stippled GL_LINES call, plus every
          # anchor dot in one GL_TRIANGLES call. Interleaving per handle would
          # cost 52 draw calls to say the same thing.
          #
          # Faint since D92 — alpha 90, down from 175. On a sliver where a dozen
          # handles have to fan, the leaders converge into a star that read as
          # the loudest thing on screen while saying the least. They still have
          # to be there: without one, a displaced handle claims to mean wherever
          # the relaxation left it, and the user grabs the wrong axis.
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
            canvas.lines(lines, Palette.color(:leader, :alpha => Palette::ALPHA[:leader]),
                         Metrics::LEADER_W, Canvas::DOTTED)
            canvas.tris(dots, Palette.color(:leader, :alpha => Palette::ALPHA[:leader_dot]))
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

            pairs = items.map { |h| [h, Prims.handle_glyph(h.draw_lp[0], h.draw_lp[1],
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
                        :axes => [0, 1, 2], :uniform => true, :pos => [ix, iy, iz],
                        :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
                end
              end
            end
          end

          def faces(box)
            [0, 1, 2].each do |axis|
              [0, 1].each do |side|
                anchor = box.face_center_a(axis, side)
                pos = [0.5, 0.5, 0.5]
                pos[axis] = side
                yield(:id => :"f#{axis}#{side}", :role => :face,
                      :index => 8 + (axis * 2) + side,
                      :axes => [axis], :uniform => false, :pos => pos,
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
                  pos = [0.5, 0.5, 0.5]
                  pos[(axis + 1) % 3] = s1
                  pos[(axis + 2) % 3] = s2
                  yield(:id => :"e#{axis}#{s1}#{s2}", :role => :edge,
                        :index => 14 + (axis * 4) + (s1 * 2) + s2,
                        :axes => [(axis + 1) % 3, (axis + 2) % 3], :uniform => false,
                        :pos => pos,
                        :anchor_def => anchor, :opposite_def => box.opposite_a(anchor))
                end
              end
            end
          end

          # ---------------------------------------------------------- placement

          def place(d, anchor)
            Layout::Handle.new(
              :id => d[:id], :role => d[:role], :index => d[:index],
              :axes => d[:axes], :uniform => d[:uniform],
              :anchor_def => d[:anchor_def], :opposite_def => d[:opposite_def],
              :anchor_lp => anchor,
              # A COPY. `separate!` mutates draw_lp in place, and sharing the
              # array would drag the anchor along with it — the leader would
              # then join a point to itself and the handle would claim to mean
              # wherever the relaxation happened to leave it.
              :draw_lp => anchor.dup,
              :radius_lp => (Metrics::HANDLE_SIZE * 0.5) + Metrics::HANDLE_HIT_SLOP,
              :state => :idle
            )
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
            muted = on_a_number?(input)
            items.each do |h|
              h.state = if input.dragging_handle_id == h.id then :active
                        elsif input.hover_id == h.id then :hover
                        # A drag beats everything: a handle being dragged does
                        # not go grey because the pointer wandered over a label.
                        elsif muted then :muted
                        else :idle
                        end
              registry.circle(:kind => :handle, :id => h.id, :payload => h, :z => Z,
                              :cx => h.draw_lp[0], :cy => h.draw_lp[1], :r => h.radius_lp)
            end
            items
          end

          # Is the pointer on a dimension NUMBER? The id is the one Layout
          # registers for a label — `:dim0`, `:dim1`, `:dim2` — and no handle id
          # can collide with it: handles are `c0`, `f01`, `e000`.
          #
          # Read off the id rather than being handed a flag, because the flag
          # would be a second thing to keep in step with the registry, and this
          # is already the single place that decides what a handle looks like.
          def on_a_number?(input)
            id = input.hover_id
            !id.nil? && id.to_s.start_with?('dim')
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
              group.each { |_h, glyph| outline.concat(glyph[:outline]) }
              canvas.lines(outline, Palette.color(OUTLINE.fetch(state, :handle_edge)),
                           Metrics::HANDLE_OUTLINE_W)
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

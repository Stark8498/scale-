# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      # Feature #3: one dimension per DEF axis — two witness lines, an offset
      # shaft that crosses them in a tick at each end, and a label carrying the
      # live world length.
      #
      # WHICH of the four parallel edges gets dimensioned is the whole design
      # problem. The three axes are assigned together to left/front/right slots
      # from their screen projection (D79); each slot then chooses its own edge.
      # This keeps height left, width at the front and depth at the right instead
      # of letting three independent nearest-edge choices crowd one corner.
      #
      # The two ground dimensions are then built ENTIRELY IN WORLD SPACE and
      # projected at the end (D82, D83): dropped onto the bottom plane, pushed
      # sideways along a world-horizontal perpendicular. They lie in that plane
      # by construction, for a tilted target too — one that has no horizontal
      # bottom edge for them to lie along at all. The upright dimension keeps a
      # screen-space offset, which is what a standing dimension wants.
      #
      # Flip hysteresis lives in Layout, not here and not in the text renderer,
      # so the shaft, the label box and the hit quad all derive from ONE
      # direction vector and cannot disagree.
      module Dimensions
        LINE_Z = 40
        TEXT_Z = 50

        # Ground candidates use world Z, not the box's own third axis: "on the
        # ground" is a fact about the world, and a group rotated on its side
        # still has a bottom (D78, retained inside D79's slot layout).
        LOW_TIE = 1.0e-3

        # THE THREE SLOTS (D79), which is the layout the product owner specified
        # and the one CAD tools use:
        #
        #   :left   height — the leftmost of the four upright edges
        #   :front  width  — the frontmost GROUND edge, nearest the viewer
        #   :right  depth  — the rightmost GROUND edge
        #
        # Assigned by how each axis PROJECTS, never by its index. The object's
        # own axis 0 may point left, right or away depending on where the camera
        # is standing, so `if axis == 0 then front` would be right in one view
        # and wrong in the next. The most upright axis on screen takes :left; of
        # the remaining two, the one whose ground edges sit lower on screen is
        # nearer the viewer and takes :front; the last takes :right.
        #
        # This replaced "nearest the camera for all three" (D77/D78), which put
        # height and depth on the SAME corner of the box — two dimensions and
        # their labels stacked on each other, which is what the drawing showed.
        SLOT_LEFT = :left
        SLOT_FRONT = :front
        SLOT_RIGHT = :right
        # Weight on camera depth when two ground edges sit at the same height on
        # screen — a tie-break, never the main term, or a distant model's
        # absolute depth would swamp the screen position it is breaking a tie on.
        DEPTH_TIE = 1.0e-3

        class << self
          # Which two box coordinates are held fixed while an edge runs along
          # `axis`: the other two, in ascending order.
          def cross_axes(axis)
            [(axis + 1) % 3, (axis + 2) % 3].sort
          end

          # @param flip_state [Hash{Integer=>Boolean}] owned by Layout, mutated
          #   here. Passing the hash rather than returning flips keeps the
          #   hysteresis in one place across frames.
          # @param centroid_lp [Array(Float,Float), nil]
          # @return [Array<Layout::DimPlacement>] 0..3 entries
          # @param fan_lp [Float] how far the handles actually had to move this
          #   frame, from Layout. Zero on any box with room, which is the common
          #   case since D90 — and the whole reason the shaft can now sit close.
          def build(target, input, projector, flip_state, centroid_lp, fan_lp = 0.0)
            out = []
            return out if centroid_lp.nil?

            box = target.box
            size = input.text_size || Metrics::TEXT_SIZE['medium']
            slots = assign_slots(box, projector, centroid_lp)
            # A lock hides the axes it forbids (D95). Slots are still assigned
            # for all three: which SIDE of the box the surviving dimension sits
            # on depends on where the other two would have gone, and a lock that
            # also moved the remaining line would read as two changes.
            AxisLock.visible_axes(input.axis_lock).each do |axis|
              placement = place(target, box, axis, projector, centroid_lp, flip_state, size,
                                slots[axis], fan_lp)
              out << placement unless placement.nil?
            end
            out.each do |d|
              d.active = (input.active_dim == d.axis)
              # The registry id, spelled the same way Layout registers it. This
              # is the wire D105 added and the reason tc_dimensions gates it:
              # one assignment nobody's unit test would miss.
              d.hovered = (input.hover_id == :"dim#{d.axis}")
            end
            out
          end

          # Layer 40, three calls per dimension: witness lines, shaft halo,
          # shaft colour. Nine for a full set, down from eleven — the arrowhead
          # batch is gone and the witness lines no longer need their own pass.
          #
          # The witness lines are in the AXIS COLOUR now (D89), not the grey
          # leader colour, so a dimension reads as one object. That costs them
          # the shared batch, since three colours cannot be one call — but they
          # also lost their halo, which was two calls for a 1 LP line and is not
          # what the reference draws. Net: fewer calls than before.
          #
          # No halo on a witness line is a real trade: on a dark model a thin
          # red line on a dark red face will be hard to see. The shaft, which is
          # the part that carries the measurement, keeps its casing.
          def paint_lines(canvas, dims)
            return false if dims.nil? || dims.empty?

            dims.each do |d|
              alpha = d.active ? 255 : Palette::ALPHA[:dim_inactive]
              colour = Palette.axis(d.axis, :alpha => alpha)
              canvas.lines(d.ext_a_lp + d.ext_b_lp, colour, Metrics::DIM_EXT_W)
              canvas.halo_lines(shaft_stroke(d), colour, Metrics::DIM_LINE_W,
                                :ratio => Metrics::DIM_HALO_RATIO)
            end
            true
          end

          # The DRAWN shaft, which runs a little past each extension line so the
          # two cross (D89). `a_lp` and `b_lp` stay exactly where the object
          # ends — they are the measurement, and the overshoot is a stroke.
          #
          # Arrowheads are gone. A tick crossing is what a CAD dimension uses at
          # this size: two arrowheads 8 LP long on a shaft whose whole label is
          # 12 LP tall were competing with the number for the reader's attention.
          def shaft_stroke(dim)
            over = Metrics::DIM_TICK_OVER
            dx = dim.dir_lp[0] * over
            dy = dim.dir_lp[1] * over
            [dim.a_lp[0] - dx, dim.a_lp[1] - dy,
             dim.b_lp[0] + dx, dim.b_lp[1] + dy]
          end

          # Layer 50. Text goes through Render::Text::Renderer, which is the
          # fallback path at M4 and the tessellated one at M6 — this call site
          # does not change.
          # Layer 50, first pass: an opaque plate under every number (D87).
          #
          # The label sits INSIDE the shaft now, which means it sits over the
          # object — over a face, over an edge, over whatever texture the model
          # happens to have there. A halo around the glyph outlines is not
          # enough at that point; the number needs its own ground.
          #
          # `box_quad_lp` was already being computed for every dimension and
          # painted by nobody. This is the job it was shaped for.
          def paint_label_plates(canvas, dims)
            return false if dims.nil? || dims.empty?

            flat = []
            dims.each { |d| flat.concat(Prims.quad_tris(d.box_quad_lp)) }
            canvas.tris(flat, Palette.color(:label_plate))
            true
          end

          # D105. The pointer is on a number: draw the box that says so.
          #
          # IT IS THE HIT QUAD, exactly — not a rectangle sized to the ink. The
          # target has a floor (`DIM_HIT_MIN_W/H`) so a label reading `2'` stays
          # clickable, and drawing the ink instead would show a box smaller than
          # the thing that responds. One rectangle, one meaning: this is what
          # you are pointing at and this is where it answers.
          #
          # In the AXIS COLOUR, at 1.5 LP, and it is the only hover feedback the
          # dimension gets — the number itself does not move, change size or
          # change colour, because a number that redraws itself when the pointer
          # passes over it is a number you cannot read while reaching for it.
          def paint_hover_box(canvas, dims)
            hovered = dims.find(&:hovered)
            return false if hovered.nil? || hovered.hit_quad_lp.empty?

            canvas.lines(Prims.quad_outline(hovered.hit_quad_lp),
                         Palette.axis(hovered.axis), Metrics::DIM_HOVER_BOX_W)
            true
          end

          def paint_text(canvas, dims, size_lp)
            return false if dims.nil? || dims.empty?

            paint_label_plates(canvas, dims)
            # Between the plate and the glyphs: the box is a frame around the
            # number, so the number is drawn last and reads over it.
            paint_hover_box(canvas, dims)
            dims.each do |d|
              Text::Renderer.draw(canvas, d.label, size_lp, d.mid_lp, d.dir_lp,
                                  Palette.axis(d.axis))
            end
            true
          end

          private

          # rubocop:disable Metrics/AbcSize
          def place(target, box, axis, projector, centroid, flip_state, size, slot, fan)
            candidate = best_candidate(box, axis, projector, centroid, slot)
            return nil if candidate.nil?

            # MEASURED FIRST, because the offset is derived from it (D91). The
            # shaft is pushed out by this dimension's own number, not by the
            # tallest number any setting could ever produce.
            length_in = target.live_length(axis)
            label = Units.format_dimension(length_in, target.model)
            m = Text::Renderer.measure(label, size)
            offset = Metrics.dim_offset(m[:asc] + m[:desc], fan)

            laid = ground_layout(candidate, box, projector, centroid, offset) if
              [SLOT_FRONT, SLOT_RIGHT].include?(slot)
            laid ||= screen_layout(candidate, centroid, offset)
            return nil if laid.nil?

            a, b, flipped = orient(laid[:bases][0], laid[:bases][1], axis, flip_state)
            anchor_a, anchor_b = flipped ? laid[:anchors].reverse : laid[:anchors]
            shaft_a, shaft_b = flipped ? laid[:shafts].reverse : laid[:shafts]
            dir = Geo::Vec2.norm(shaft_b[0] - shaft_a[0], shaft_b[1] - shaft_a[1])
            return nil if dir[0].zero? && dir[1].zero?

            screen_n = outward_normal(dir, shaft_a, shaft_b, centroid)

            # INWARD, between the shaft and the object it measures (D87), and
            # hung from the shaft by the label's OWN measured height (D88) —
            # a fixed gap parks a small label in mid-air and lets a large one
            # cover the line it is labelling.
            gap = -(((m[:asc] + m[:desc]) * 0.5) + Metrics::LABEL_PLATE_PAD +
                    Metrics::DIM_LABEL_CLEAR)
            mid = [(shaft_a[0] + shaft_b[0]) * 0.5 + (screen_n[0] * gap),
                   (shaft_a[1] + shaft_b[1]) * 0.5 + (screen_n[1] * gap)]

            Layout::DimPlacement.new(
              :axis => axis, :length_in => length_in, :label => label,
              :a_lp => shaft_a, :b_lp => shaft_b,
              :ext_a_lp => extension(anchor_a, a, shaft_a),
              :ext_b_lp => extension(anchor_b, b, shaft_b),
              :mid_lp => mid, :dir_lp => dir, :flipped => flipped,
              :text_w => m[:w], :text_asc => m[:asc], :text_desc => m[:desc],
              # The plate, tight to the ink (D88). NOT ACTIVE_BOX_PAD, which is
              # the generous padding a hit target wants — the two used to share
              # a constant and pulled in opposite directions.
              :box_quad_lp => quad(mid, dir, screen_n, m[:w], m[:asc] + m[:desc],
                                   Metrics::LABEL_PLATE_PAD),
              :hit_quad_lp => hit_quad(mid, dir, screen_n, m),
              :active => false, :hovered => false
            )
          end
          # rubocop:enable Metrics/AbcSize

          # The witness line runs from the bounding-box extreme ITSELF to just
          # past the shaft — not from wherever the shaft happens to start.
          #
          # The two are the same point for an upright target, and they are NOT
          # the same once the shaft has been dropped into the ground plane
          # (D82): there the witness line is what carries the eye from the
          # corner being measured down to the number, and drawing it from the
          # dropped point would leave the dimension attached to nothing.
          def extension(anchor, base, shaft_end)
            n = Geo::Vec2.norm(shaft_end[0] - base[0], shaft_end[1] - base[1])
            over = Metrics::DIM_EXT_OVERSHOOT
            [anchor[0], anchor[1],
             shaft_end[0] + (n[0] * over), shaft_end[1] + (n[1] * over)]
          end

          # THE GROUND DIMENSION IS CONSTRUCTED IN WORLD SPACE, then projected
          # (D83). The shaft's two ends are the measured edge's ends moved down
          # onto the bottom plane and then sideways along a world-horizontal
          # perpendicular. It therefore lies in that plane by construction, at a
          # true right angle to what it measures, and it converges toward the
          # same vanishing point as the edge — which is what actually reads as
          # "flat on the ground" in a perspective view.
          #
          # The D81/D82 version instead added a fixed vector IN SCREEN SPACE.
          # That is only equivalent under an affine projection, and the whole
          # Tier 1 fixture is affine, which is why 781 green tests said nothing.
          #
          # @return [Hash, nil] nil whenever any step cannot be trusted; the
          #   caller then falls back to `screen_layout`.
          def ground_layout(candidate, box, projector, centroid, offset)
            z0 = projector.world_bottom_z(box)
            return nil if z0.nil?

            base_w = candidate[:world_pts].map do |w|
              Geom::Point3d.new(w.x.to_f, w.y.to_f, z0)
            end
            base_lp = base_w.map { |w| projector.world_to_lp(w) }
            return nil if base_lp.any?(&:nil?)

            span = ground_span(base_w, base_lp)
            return nil if span.nil?

            shafts = ground_shafts(base_w, base_lp, span, projector, centroid, offset)
            return nil if shafts.nil?

            { :anchors => candidate[:pts], :bases => base_lp, :shafts => shafts }
          end

          # The edge's horizontal direction and length, rejected when either the
          # world edge or its image has collapsed — an almost-vertical "ground"
          # edge on a badly tilted target, or one seen exactly end-on.
          def ground_span(base_w, base_lp)
            ex = base_w[1].x.to_f - base_w[0].x.to_f
            ey = base_w[1].y.to_f - base_w[0].y.to_f
            len = Math.sqrt((ex * ex) + (ey * ey))
            return nil if len <= 1.0e-9
            return nil if Geo::Vec2.len(base_lp[1][0] - base_lp[0][0],
                                        base_lp[1][1] - base_lp[0][1]) < 1.0e-6

            { :h => [-ey / len, ex / len], :len => len }
          end

          def ground_shafts(base_w, base_lp, span, projector, centroid, offset)
            h = span[:h]
            probe = shift_lp(base_w, h, span[:len], projector)
            return nil if probe.nil?

            h = [-h[0], -h[1]] if inward?(base_lp, probe, centroid)
            reach = ground_reach(base_w, base_lp, h, projector, span[:len], offset)
            # One refinement: the first pass measures the screen scale over a
            # whole edge length, the second over the distance actually used.
            if reach
              reach = ground_reach(base_w, base_lp, h, projector, reach, offset) || reach
            end
            return nil if reach.nil?

            shafts = shift_lp(base_w, h, reach, projector)
            return nil if shafts.nil?
            return nil if runaway?(base_lp, shafts, offset)

            shafts
          end

          # How far to travel along `h` IN WORLD so the shaft clears the handle
          # ring by `offset` at BOTH ends. Taken from the end where a world
          # step buys the fewest pixels, so under perspective the near end sits
          # further out rather than the far end sitting too close to grab —
          # the offset is a clickability guarantee (D76), not a decoration.
          def ground_reach(base_w, base_lp, h, projector, guess, offset)
            return nil if guess.nil? || guess <= 0.0

            probe = shift_lp(base_w, h, guess, projector)
            return nil if probe.nil?

            scale = [0, 1].map do |i|
              Geo::Vec2.len(probe[i][0] - base_lp[i][0], probe[i][1] - base_lp[i][1]) / guess
            end.min
            return nil if scale <= 1.0e-12

            offset / scale
          end

          def shift_lp(base_w, h, distance, projector)
            pts = base_w.map do |w|
              projector.world_to_lp(Geom::Point3d.new(w.x.to_f + (h[0] * distance),
                                                      w.y.to_f + (h[1] * distance),
                                                      w.z.to_f))
            end
            pts.any?(&:nil?) ? nil : pts
          end

          def inward?(base_lp, moved, centroid)
            bx = (base_lp[0][0] + base_lp[1][0]) * 0.5
            by = (base_lp[0][1] + base_lp[1][1]) * 0.5
            mx = ((moved[0][0] + moved[1][0]) * 0.5) - bx
            my = ((moved[0][1] + moved[1][1]) * 0.5) - by
            ((mx * (bx - centroid[0])) + (my * (by - centroid[1]))).negative?
          end

          # A camera lying in the bottom plane makes a horizontal step buy almost
          # no pixels at one end, and the reach needed there throws the other end
          # off the screen. Bail rather than draw it.
          def runaway?(base_lp, shafts, offset)
            [0, 1].any? do |i|
              Geo::Vec2.len(shafts[i][0] - base_lp[i][0],
                            shafts[i][1] - base_lp[i][1]) > offset * 20.0
            end
          end

          # The upright dimension, and the fallback for a ground dimension whose
          # world construction bailed: a fixed offset perpendicular to the shaft
          # on screen.
          def screen_layout(candidate, centroid, off)
            pa, pb = candidate[:pts]
            dir = Geo::Vec2.norm(pb[0] - pa[0], pb[1] - pa[1])
            return nil if dir[0].zero? && dir[1].zero?

            n = outward_normal(dir, pa, pb, centroid)
            { :anchors => candidate[:pts], :bases => candidate[:pts],
              :shafts => [[pa[0] + (n[0] * off), pa[1] + (n[1] * off)],
                          [pb[0] + (n[0] * off), pb[1] + (n[1] * off)]] }
          end

          # WHICH AXIS GETS WHICH SLOT, decided once per frame from the three
          # projected directions rather than per axis, because the answer for
          # one axis depends on the other two (D79).
          #
          # @return [Hash{Integer=>Symbol}]
          def assign_slots(box, projector, centroid)
            info = {}
            [0, 1, 2].each { |ax| info[ax] = edge_candidates(box, ax, projector, centroid) }
            usable = info.reject { |_ax, c| c.empty? }.keys
            return default_slots(info) if usable.size < 3

            up = usable.max_by { |ax| uprightness(info[ax]) }
            rest = usable - [up]
            # Lower on screen is nearer the viewer: screen y grows downward.
            front = rest.max_by { |ax| frontness(lowest(info[ax])) }
            { up => SLOT_LEFT, front => SLOT_FRONT, (rest - [front]).first => SLOT_RIGHT }
          end

          # An axis that does not project — seen exactly end-on — has no
          # direction to classify, so the remaining ones keep the slots they
          # would have had and the missing one is dropped downstream anyway.
          def default_slots(info)
            out = {}
            info.each_key { |ax| out[ax] = SLOT_FRONT }
            out
          end

          # |dy| of the axis's screen direction: 1.0 straight up the screen,
          # 0.0 flat across it.
          def uprightness(candidates)
            pa, pb = candidates.first[:pts]
            d = Geo::Vec2.norm(pb[0] - pa[0], pb[1] - pa[1])
            d[1].abs
          end

          def frontness(candidates)
            candidates.map { |c| c[:mid][1] }.max
          end

          # WHICH of the four parallel edges carries the dimension.
          #
          # `:front` and `:right` are restricted to the GROUND edges first
          # (D78 — a plan drawing puts width and depth against the base, not
          # floating at mid-height); `:left` is not, because the upright edges
          # all share one height and restricting them would be meaningless.
          def best_edge(box, axis, projector, centroid, slot)
            candidate = best_candidate(box, axis, projector, centroid, slot)
            candidate && candidate[:pts]
          end

          def best_candidate(box, axis, projector, centroid, slot)
            candidates = edge_candidates(box, axis, projector, centroid)
            return nil if candidates.empty?

            case slot
            when SLOT_LEFT  then pick_candidate(candidates) { |c| -c[:mid][0] }
            when SLOT_RIGHT then pick_candidate(lowest(candidates)) { |c| c[:mid][0] }
            else                 pick_candidate(lowest(candidates)) { |c| nearness(c) }
            end
          end

          # The frontmost ground edge, with depth as the tie-break for a view
          # where two edges sit at the same height on screen.
          def nearness(candidate)
            candidate[:mid][1] - (candidate[:depth] * DEPTH_TIE)
          end

          # The edges sitting on the ground. For a vertical axis every midpoint
          # is at the same height, the span is zero, and this correctly returns
          # all four rather than picking one arbitrarily.
          def lowest(candidates)
            zs = candidates.map { |c| c[:world_z] }
            cut = zs.min + ((zs.max - zs.min) * LOW_TIE)
            candidates.select { |c| c[:world_z] <= cut }
          end

          # Strict >: ties keep the FIRST edge found, and the iteration order is
          # fixed, so a perfectly symmetric view picks the same edge every frame
          # instead of flickering between two.
          def pick_candidate(list)
            best = nil
            best_score = nil
            list.each do |c|
              score = yield(c)
              next unless best.nil? || score > best_score

              best = c
              best_score = score
            end
            best
          end

          def edge_candidates(box, axis, projector, centroid)
            u, v = cross_axes(axis)
            out = []
            [0, 1].each do |su|
              [0, 1].each do |sv|
                lo = endpoint(box, axis, u, su, v, sv, 0)
                hi = endpoint(box, axis, u, su, v, sv, 1)
                pa = projector.to_lp(lo)
                pb = projector.to_lp(hi)
                next if pa.nil? || pb.nil?

                out << describe_edge(pa, pb, centroid, projector, lo, hi)
              end
            end
            out
          end

          # A missing camera is not an error — every edge simply scores the same
          # depth, and the choice falls back to the pre-D77 spread rule.
          def describe_edge(pa, pb, centroid, projector, lo, hi)
            mid_def = midpoint(lo, hi)
            world_lo = projector.world_point(lo)
            world_hi = projector.world_point(hi)
            mid = [(pa[0] + pb[0]) * 0.5, (pa[1] + pb[1]) * 0.5]
            { :pts => [pa, pb], :mid => mid,
              :depth => projector.camera_depth(mid_def) || 0.0,
              :world_z => projector.world_point(mid_def).z.to_f,
              :world_pts => [world_lo, world_hi],
              :world_mid => projector.world_point(mid_def),
              :spread => Geo::Vec2.len(mid[0] - centroid[0], mid[1] - centroid[1]) }
          end

          def midpoint(lo, hi)
            [(lo[0] + hi[0]) * 0.5, (lo[1] + hi[1]) * 0.5, (lo[2] + hi[2]) * 0.5]
          end

          def endpoint(box, axis, u, su, v, sv, side)
            point = Array.new(3)
            point[axis] = box.side(axis, side)
            point[u] = box.side(u, su)
            point[v] = box.side(v, sv)
            point
          end

          # Text must read left to right. A shaft running right-to-left gets its
          # endpoints swapped — but only once it is decisively past vertical, or
          # a near-vertical shaft strobes as sub-pixel camera jitter pushes it
          # back and forth across the boundary.
          def orient(pa, pb, axis, flip_state)
            dx = pb[0] - pa[0]
            was = flip_state.fetch(axis, false)
            flipped = if dx > Metrics::FLIP_HYSTERESIS
                        false
                      elsif dx < -Metrics::FLIP_HYSTERESIS
                        true
                      else
                        was
                      end
            flip_state[axis] = flipped
            flipped ? [pb, pa, true] : [pa, pb, false]
          end

          # Perpendicular to the shaft, pointing AWAY from the box centroid, so
          # the dimension is always drawn on the outside.
          #
          # AWAY FROM THE CENTROID IS NOT NEGOTIABLE, and the first attempt at
          # D77 learned that the hard way: forcing the normal upward whenever it
          # pointed down put the shaft, and its label, straight across the object
          # it was measuring. `tc_dimensions` caught it in one run. "Do not point
          # downward" is therefore a preference expressed when CHOOSING the edge
          # — see `edge_candidates` — where it costs nothing, and not a
          # correction applied afterwards, where it costs correctness.
          def outward_normal(dir, a, b, centroid)
            n = Geo::Vec2.perp(dir[0], dir[1])
            mx = ((a[0] + b[0]) * 0.5) - centroid[0]
            my = ((a[1] + b[1]) * 0.5) - centroid[1]
            # A shaft whose midpoint IS the centroid (looking straight down the
            # axis) has no outward side; either normal is as good as the other,
            # and picking one deterministically beats picking NaN.
            (n[0] * mx) + (n[1] * my) < 0.0 ? [-n[0], -n[1]] : n
          end

          def quad(centre, dir, n, w, h, pad)
            hw = (w * 0.5) + pad
            hh = (h * 0.5) + pad
            [[centre[0] - (dir[0] * hw) - (n[0] * hh), centre[1] - (dir[1] * hw) - (n[1] * hh)],
             [centre[0] + (dir[0] * hw) - (n[0] * hh), centre[1] + (dir[1] * hw) - (n[1] * hh)],
             [centre[0] + (dir[0] * hw) + (n[0] * hh), centre[1] + (dir[1] * hw) + (n[1] * hh)],
             [centre[0] - (dir[0] * hw) + (n[0] * hh), centre[1] - (dir[1] * hw) + (n[1] * hh)]]
          end

          # A label reading 2' is four pixels wide. Floored, or the shortest
          # dimensions — which are exactly the ones on a thin panel — become
          # unclickable.
          def hit_quad(centre, dir, n, m)
            w = [m[:w], Metrics::DIM_HIT_MIN_W].max
            h = [m[:asc] + m[:desc], Metrics::DIM_HIT_MIN_H].max
            quad(centre, dir, n, w, h, Metrics::ACTIVE_BOX_PAD)
          end
        end
      end
    end
  end
end

# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Layout + Projector + Canvas + Hud, asserted at the view boundary — the place
# SketchUp actually is. Recording there rather than behind a canvas double is
# what lets these tests prove the batching law, the pen memoisation and the Px
# conversion at the same time as the geometry.
class TcLayout < Minitest::Test
  Layout = HtuScalePlusPlus::Render::Layout
  Hud = HtuScalePlusPlus::Render::Hud
  Canvas = HtuScalePlusPlus::Render::Canvas
  Projector = HtuScalePlusPlus::Render::Projector
  Session = HtuScalePlusPlus::Session
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new
  end

  # ------------------------------------------------------------- fixtures

  def build_session(min: [0, 0, 0], max: [10, 4, 2], t0: nil)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    group = Sketchup::Group.new(definition, t0 || Geom::Transformation.new)
    model = Sketchup::Model.new
    model.selection = Sketchup::Selection.new([group])
    session = Session.new(model)
    session.refresh_target!
    session
  end

  def paint(session)
    @view.reset_calls!
    Hud.draw(session, @view, :active)
    @view
  end

  # Handles and dimensions land on top of the silhouette from M4 onward, so a
  # test about the silhouette's own draw calls has to say which layer it means.
  # Turning them off through the real Settings rather than stubbing the parts
  # keeps the gate honest: it is the same switch the user has.
  def silhouette_only!
    HtuScalePlusPlus::Settings.handles_visible = false
    HtuScalePlusPlus::Settings.show_dimensions = false
  end

  # --------------------------------------------------- shaft offset (D91)

  # THE COUPLING D91 INTRODUCED, asserted end to end because it cannot be seen
  # from either part alone: the dimension shaft is placed from where the handles
  # ACTUALLY are this frame, not from where they could ever be.
  #
  # On a box with room the handles do not move and the shaft sits close. On a
  # sliver they fan out to stay separable, and the shaft has to move out with
  # them or the number lands under a handle and feature #5 dies (D76).
  def shaft_gap(session)
    session.layout.ensure!(@view, session.layout_input)
    d = session.layout.dims.find { |dim| dim.axis.zero? }
    refute_nil(d, 'the axis 0 dimension is missing')
    [HtuScalePlusPlus::Geo::Vec2.len(d.ext_a_lp[2] - d.ext_a_lp[0],
                                     d.ext_a_lp[3] - d.ext_a_lp[1]) -
       Metrics::DIM_EXT_OVERSHOOT,
     Metrics.dim_offset(d.text_asc + d.text_desc)]
  end

  def test_a_fanned_out_handle_set_pushes_the_shaft_out_with_it
    @view.axonometric!
    HtuScalePlusPlus::Settings.handle_set = 'all'

    roomy, roomy_floor = shaft_gap(build_session(:max => [40, 30, 20]))
    assert_in_delta(roomy_floor, roomy, 1.0e-6,
                    'a box with room must sit at the bare minimum offset')

    thin, thin_floor = shaft_gap(build_session(:max => [40, 30, 1.2]))
    assert_operator(thin, :>, thin_floor + 1.0,
                    'the sliver fanned its handles and left the shaft behind')
    assert_operator(thin, :>, roomy, 'the sliver must push the shaft further out')
  end

  # ------------------------------------- no graduations on the shaft (D104)

  # D75 made the reference ghosts appear only while the user was AIMING, which
  # is the moment the user then reported them from: "I drag and they still show
  # up". D102 deleted the other ruler and left these, so the shaft still wore
  # graduations at exactly the moment anyone would notice.
  #
  # THE GATE IS A FRAME-TO-FRAME DIFFERENCE, not a shape. My first instinct was
  # to look for a batch of short parallel strokes, and that is the heuristic
  # that already caught the dimension text's halo pass once (D102). A count that
  # does not move cannot be fooled by what the batches contain.

  # A context with siblings, so there are reference sizes to draw. Without them
  # this gate would pass on an extension that still had every mark.
  def crowded_session
    target = neighbour('Target', [10, 4, 2])
    others = [neighbour('Wall', [96, 3.5, 108]), neighbour('Shelf', [36, 12, 1]),
              neighbour('Chair', [18, 18, 34])]
    model = Sketchup::Model.new
    entities = Sketchup::Entities.new([target] + others)
    model.entities = entities
    model.selection = Sketchup::Selection.new([target])
    holder = Sketchup::ComponentDefinition.new('Context')
    holder.entities = entities
    ([target] + others).each { |e| e.parent = holder if e.respond_to?(:parent=) }
    session = Session.new(model)
    session.refresh_target!
    session
  end

  def neighbour(name, size)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(*size))
    g = Sketchup::Group.new(Sketchup::ComponentDefinition.new("#{name}Def", bounds),
                            Geom::Transformation.new)
    g.name = name
    g
  end

  def frame_shape(session)
    session.invalidate(:frame)
    @view.reset_calls!
    Hud.draw(session, @view, :active)
    @view.draws.map { |c| [c.mode, c.points.size] }
  end

  def test_a_drag_puts_no_marks_on_the_dimension_shaft
    HtuScalePlusPlus::Settings.reference_dims_enabled = true
    HtuScalePlusPlus::Settings.handles_visible = false
    session = crowded_session
    refute_empty(session.reference_values,
                 'no nearby sizes, so this fixture would pass with every ghost intact')

    idle = frame_shape(session)
    refute_empty(idle, 'nothing was painted, so this gate saw nothing')

    session.dragging_handle_id = :c0
    assert_equal(idle, frame_shape(session), 'the drag drew marks along the shaft')
  end

  # ------------------------------------------------------------ projection

  def test_the_projector_returns_lp_pairs
    session = build_session
    projector = Projector.new(@view, session.target.to_world)
    assert_equal([800.0, 450.0], projector.to_lp([0.0, 0.0, 0.0]))
    assert_equal([900.0, 410.0], projector.to_lp([10.0, 4.0, 0.0]))
  end

  # screen_coords is documented to return nil for an unprojectable point, and
  # substituting a zero point there would silently draw the whole overlay in
  # the top-left corner instead of making the failure visible.
  def test_an_unprojectable_point_stays_nil
    session = build_session
    @view.projection = ->(_point) { nil }
    projector = Projector.new(@view, session.target.to_world)
    assert_nil(projector.to_lp([0.0, 0.0, 0.0]))
    assert_nil(projector.centroid_lp(session.target.box))
  end

  def test_a_non_finite_projection_is_treated_as_unprojectable
    session = build_session
    @view.projection = ->(_p) { Geom::Point3d.new(Float::NAN, 0, 0) }
    projector = Projector.new(@view, session.target.to_world)
    assert_nil(projector.to_lp([0.0, 0.0, 0.0]))
  end

  def test_the_projector_honours_the_instance_transformation
    session = build_session(:t0 => Geom::Transformation.translation([100, 0, 0]))
    projector = Projector.new(@view, session.target.to_world)
    assert_equal([1800.0, 450.0], projector.to_lp([0.0, 0.0, 0.0]))
  end

  # ---------------------------------------------------------------- layout

  def test_the_silhouette_has_all_twelve_edges
    session = build_session
    assert(session.layout.ensure!(@view, session.layout_input))
    assert_equal(12 * 4, session.layout.silhouette_segments.size,
                 '12 edges x 2 endpoints x 2 coordinates')
    assert_equal(8, session.layout.corners_lp.size)
    assert_equal([850.0, 430.0], session.layout.centroid_lp)
  end

  def test_no_target_means_nothing_to_draw
    model = Sketchup::Model.new
    session = Session.new(model)
    session.refresh_target!
    session.layout.ensure!(@view, session.layout_input)
    assert(session.layout.empty?)
    assert_nil(session.layout.centroid_lp)
    refute_nil(session.status_reason, 'the user must be told why nothing happened')
  end

  def test_an_unchanged_frame_is_not_rebuilt
    session = build_session
    assert(session.layout.ensure!(@view, session.layout_input), 'first call builds')
    refute(session.layout.ensure!(@view, session.layout_input), 'second call is cached')
  end

  def test_orbiting_rebuilds_the_frame
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    @view.camera.eye = Geom::Point3d.new(10, -100, 50)
    assert(session.layout.ensure!(@view, session.layout_input),
           'a camera move must invalidate every projected position')
  end

  def test_moving_the_target_rebuilds_the_frame
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    session.target.entity.transformation = Geom::Transformation.translation([5, 0, 0])
    assert(session.layout.ensure!(@view, session.layout_input))
  end

  def test_invalidate_forces_a_rebuild
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    session.layout.invalidate!(:frame)
    assert(session.layout.dirty?)
    assert(session.layout.ensure!(@view, session.layout_input))
    refute(session.layout.dirty?)
  end

  # ------------------------------------------------- degenerate geometry

  def test_a_zero_thickness_panel_still_draws_twelve_edges
    session = build_session(:max => [48, 96, 0])
    view = paint(session)
    assert_equal(12 * 4, session.layout.silhouette_segments.size)
    assert(view.drawn_coordinates.all?(&:finite?))
  end

  # Looking straight down an axis collapses four corners onto the other four.
  # The edges between the coincident pairs become zero-length, which must be
  # harmless rather than a NaN source.
  def test_an_edge_on_view_produces_no_nan
    session = build_session
    @view.projection = lambda do |point|
      Geom::Point3d.new((point[0] * 10.0) + 800.0, 450.0, 0)
    end
    view = paint(session)
    refute_empty(view.draws)
    assert(view.drawn_coordinates.all?(&:finite?))
  end

  def test_corners_behind_the_camera_drop_only_their_own_edges
    session = build_session
    # Refuse to project anything with a positive x in DEF space: 4 of 8 corners.
    @view.projection = lambda do |point|
      next nil if point[0] > 5.0

      Geom::Point3d.new((point[0] * 10.0) + 800.0, (point[1] * -10.0) + 450.0, 0)
    end
    session.layout.ensure!(@view, session.layout_input)
    # 4 corners survive; the surviving box face keeps its own 4 edges.
    assert_equal(4 * 4, session.layout.silhouette_segments.size)
    assert(session.layout.centroid_lp, 'the centroid falls back to the projected mean')
  end

  def test_nothing_projectable_means_nothing_drawn_and_no_raise
    session = build_session
    @view.projection = ->(_point) { nil }
    view = paint(session)
    assert_empty(view.draws)
    assert(session.layout.empty?)
  end

  # ----------------------------------------------------- axis lock (D94)

  # THE WIRING, end to end. `enumerate` takes the lock, and `build` passes
  # `input.axis_lock` into it — one line, and the unit tests of either side can
  # be written without it. Same hole as D91 and D93; gated on the first pass
  # this time.
  def test_an_axis_lock_reaches_the_handles_through_a_full_layout
    @view.axonometric!
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session = build_session(:max => [40, 30, 20])
    session.layout.ensure!(@view, session.layout_input)
    assert_equal(26, session.layout.handles.size)

    # NO explicit invalidate!. The lock decides which handles exist, so it is
    # part of the frame key and the layout must notice it on its own — in
    # production ModelBinding also marks the session dirty on a settings
    # change, but a cache that only happens to be correct is not a cache.
    HtuScalePlusPlus::Settings.axis_lock = 'x'
    assert(session.layout.ensure!(@view, session.layout_input),
           'the layout served a cached frame across an axis-lock change')
    assert_equal(%i[f00 f01], session.layout.handles.map(&:id).sort)
    # And the twenty-four that went are not still grabbing clicks. The registry
    # also holds the dimension labels, so this asks about handles specifically.
    corner = session.layout.corners_lp.first
    entry = session.layout.registry.hit(corner[0], corner[1])
    refute_equal(:handle, entry && entry.kind, 'a hidden handle is still clickable')
  end

  # D95. "ví dụ Ox thì chỉ Ox được nhìn thấy" — under a lock the other two axes
  # are not merely unused, they are UNREACHABLE: no handle drives them and no
  # label can be typed into to change them. Asserted through a full layout,
  # because the rule lives in one module and three parts have to obey it.
  def test_a_lock_leaves_only_its_own_axis_on_screen
    @view.axonometric!
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session = build_session(:max => [40, 30, 20])
    session.layout.ensure!(@view, session.layout_input)
    assert_equal([0, 1, 2], session.layout.dims.map(&:axis).sort, 'unlocked shows all three')
    assert_equal([0, 1, 2], session.layout.axes.map(&:first).uniq.sort)

    { 'x' => 0, 'y' => 1, 'z' => 2 }.each do |token, axis|
      HtuScalePlusPlus::Settings.axis_lock = token
      session.layout.ensure!(@view, session.layout_input)
      assert_equal([axis], session.layout.dims.map(&:axis),
                   "lock #{token} still draws another dimension")
      assert_equal([axis], session.layout.axes.map(&:first).uniq,
                   "lock #{token} still draws another axis")
      assert_equal([axis], session.layout.handles.map { |h| Array(h.axes) }.flatten.uniq,
                   "lock #{token} still draws another handle")
    end
  end

  # ...and 'xyz' is not a lock: uniform scaling reaches every axis, so hiding
  # two thirds of the HUD there would hide sizes the user is actively changing.
  def test_uniform_is_not_a_lock
    @view.axonometric!
    session = build_session(:max => [40, 30, 20])
    HtuScalePlusPlus::Settings.axis_lock = 'xyz'
    session.layout.ensure!(@view, session.layout_input)
    assert_equal([0, 1, 2], session.layout.dims.map(&:axis).sort)
    assert_equal([0, 1, 2], session.layout.axes.map(&:first).uniq.sort)
  end

  # ---------------------------------------------------- axis triad (D92)

  # It is drawn at layer 15 — after the silhouette, before every leader, label
  # and handle. Asserted through a FULL PAINT rather than on the constant,
  # because the constant is a comment and the call order is the behaviour.
  def test_the_triad_is_painted_under_everything_but_the_silhouette
    @view.axonometric!
    HtuScalePlusPlus::Settings.handle_set = 'all'
    # The band fixture, so at least one handle fans and there IS a leader to be
    # drawn under. On anything thicker D100 leaves nothing to fan.
    session = build_session(:max => [40, 30, 1.2])
    view = paint(session)
    triad = HtuScalePlusPlus::Palette::ALPHA[:axis_hint]
    first_axis = view.draws.index { |c| c.color.alpha == triad && c.stipple == '-' }
    refute_nil(first_axis, 'the triad was not painted at all')
    last_axis = view.draws.rindex { |c| c.color.alpha == triad && c.stipple == '-' }
    leader = view.draws.index { |c| c.stipple == '.' }
    refute_nil(leader, 'this fixture must fan at least one handle to be a real gate')
    assert_operator(first_axis, :>, 0, 'the silhouette must still be first')
    assert_operator(last_axis, :<, leader, 'the triad is drawn over the leaders')
  end

  # THE WIRING, end to end. Axes.build takes the handles so a half-axis can end
  # where its face handle is DRAWN (D93) — and passing them is a line in Layout
  # that every unit test of either part is blind to. Trip: dropping the argument
  # left all 812 green.
  def test_the_triad_follows_the_handles_it_points_at
    @view.axonometric!
    HtuScalePlusPlus::Settings.handle_set = 'all'
    session = build_session(:max => [40, 30, 1.2])
    session.layout.ensure!(@view, session.layout_input)

    moved = session.layout.handles.select { |h| h.role == :face && h.anchor_lp != h.draw_lp }
    refute_empty(moved, 'this fixture must fan a face handle to be a real gate')
    tips = session.layout.axes.map { |_a, seg| [seg[2].round(6), seg[3].round(6)] }
    moved.each do |h|
      assert_includes(tips, [h.draw_lp[0].round(6), h.draw_lp[1].round(6)],
                      "the triad ignored where #{h.id} was drawn")
    end
  end

  # Tied to the handles: the triad points at the positive face handle to say
  # which control drives which axis, so with no handles it explains nothing.
  def test_hiding_the_handles_hides_the_triad
    session = build_session
    session.layout.ensure!(@view, session.layout_input)
    refute_empty(session.layout.axes)

    HtuScalePlusPlus::Settings.handles_visible = false
    session.layout.invalidate!
    session.layout.ensure!(@view, session.layout_input)
    assert_empty(session.layout.axes)
  end

  # ------------------------------------------------------------------ hud

  # ONE call for all twelve edges. It was two until D87 removed the dark
  # halo the product owner's reference does not have.
  def test_the_whole_silhouette_costs_exactly_one_draw_call
    silhouette_only!
    session = build_session
    view = paint(session)
    assert_equal(1, view.draws.size, 'twelve edges, one batched call')
    assert(view.draws.all? { |c| c.mode == GL_LINES })
  end

  # BARE yellow, no casing (D87). Asserted as an absence, because the thing
  # that would come back is a second GL_LINES call in a different colour and
  # nothing else in this suite would notice it.
  def test_the_silhouette_is_bare_yellow_with_no_dark_casing
    session = build_session
    view = paint(session)
    assert_equal(HtuScalePlusPlus::Palette.color(:selection).to_a, view.draws.first.color.to_a)
    refute(view.draws.any? { |c| c.color.to_a == HtuScalePlusPlus::Palette.color(:bbox_halo).to_a },
           'the dark casing is back')
  end

  def test_the_stroke_width_is_the_metric
    silhouette_only!
    session = build_session
    view = paint(session)
    assert_in_delta(Metrics::SILHOUETTE_W, view.draws.last.width)
  end

  def test_the_pen_is_restored_so_stipple_never_leaks_to_another_overlay
    session = build_session
    view = paint(session)
    assert_equal('', view.calls.select { |c| c.kind == :stipple }.last.stipple)
    assert_in_delta(1.0, view.calls.select { |c| c.kind == :width }.last.width)
  end

  def test_passive_mode_still_draws_the_silhouette
    session = build_session
    @view.reset_calls!
    Hud.draw(session, @view, :passive)
    assert_equal(1, @view.draws.size)
  end

  def test_hud_draws_nothing_without_a_target
    model = Sketchup::Model.new
    session = Session.new(model)
    refute(Hud.draw(session, @view, :active))
    assert_empty(@view.draws)
  end

  # ---------------------------------------------------------------- canvas

  def test_the_canvas_memoises_pen_state
    canvas = Canvas.new(@view)
    color = HtuScalePlusPlus::Palette.color(:selection)
    3.times { canvas.lines([0.0, 0.0, 1.0, 1.0], color, 2.0, '') }
    assert_equal(3, @view.draws.size)
    assert_equal(3, @view.pen_changes, 'colour, width and stipple set once each')
  end

  def test_the_canvas_refuses_a_degenerate_batch
    canvas = Canvas.new(@view)
    color = HtuScalePlusPlus::Palette.color(:selection)
    canvas.lines([1.0, 2.0], color, 1.0)
    canvas.tris([1.0, 2.0, 3.0, 4.0], color)
    canvas.quads([1.0, 2.0, 3.0, 4.0, 5.0, 6.0], color)
    assert_empty(@view.draws)
  end

  def test_line_width_never_goes_below_one
    canvas = Canvas.new(@view)
    canvas.lines([0.0, 0.0, 1.0, 1.0], HtuScalePlusPlus::Palette.color(:selection), 0.1)
    assert_in_delta(1.0, @view.draws.first.width)
  end

  # On SU2023/2024 draw2d wants PHYSICAL pixels, so a 2x display must double
  # every coordinate on the way out. Getting this wrong is invisible on the
  # newest SketchUp and wrong on the two oldest.
  def test_coordinates_are_converted_for_the_host
    canvas = Canvas.new(@view)
    UI.scale_factor = 2.0
    canvas.lines([10.0, 20.0, 30.0, 40.0], HtuScalePlusPlus::Palette.color(:selection), 1.0)
    points = @view.draws.first.points
    expected = HtuScalePlusPlus::Px::NATIVE_LOGICAL ? [10.0, 20.0] : [20.0, 40.0]
    assert_equal(expected, [points.first.x, points.first.y])
  ensure
    UI.scale_factor = 1.0
  end

  # -------------------------------------------------------------- breaker

  # A draw failure repeats every frame. Swallowing it would log sixty times a
  # second; the breaker has to stop trying and leave the rest of the frame
  # working.
  def test_a_raising_view_trips_the_breaker_instead_of_flooding
    session = build_session
    @view.raise_on_draw = true
    tool = HtuScalePlusPlus::Interact::ScaleTool.new(session)
    5.times { tool.draw(@view) }
    assert(session.breaker.tripped?('hud.active'))
    assert_equal(3, session.breaker.failures('hud.active'))
  end
end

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

  # ------------------------------------------------- reference ghosts (D75)

  # A nearby object's size is actionable in exactly two moments: mid-drag, where
  # it is a snap candidate, and with a dimension armed, where it is a number the
  # user is about to type. Drawn at any other time it is graduation marks over
  # the measurement they annotate — which is what shipped, and what a real
  # screenshot caught.
  def ghost_input(session, overrides = {})
    base = {
      :target => session.target, :machine_state => :idle, :hover_id => nil,
      :active_dim => nil, :dragging_handle_id => nil, :cursor_lp => nil,
      :axis_lock => 'free', :origin_mode => 'opposite',
      :show_dimensions => true, :handles_visible => false,
      :handle_set => 'corners', :text_size => 15.0, :tooltips_visible => false,
      :snap_ticks => nil, :reference_values => [2.0, 5.0, 8.0], :epoch => 1
    }
    Layout::Input.new(base.merge(overrides))
  end

  def ghosts_for(overrides)
    layout = Layout.new
    layout.ensure!(@view, ghost_input(build_session, overrides))
    layout.ghosts
  end

  def test_an_idle_shaft_wears_no_graduations
    assert_empty(ghosts_for({}), 'the dimension was annotated before the user asked anything')
  end

  def test_a_drag_brings_the_nearby_sizes_out
    refute_empty(ghosts_for(:dragging_handle_id => :c0, :epoch => 2))
  end

  def test_arming_a_dimension_brings_them_out_too
    refute_empty(ghosts_for(:active_dim => 0, :epoch => 3))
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

  # ------------------------------------------------------------------ hud

  def test_the_whole_silhouette_costs_exactly_two_draw_calls
    silhouette_only!
    session = build_session
    view = paint(session)
    assert_equal(2, view.draws.size, 'one halo pass, one colour pass — batched')
    assert(view.draws.all? { |c| c.mode == GL_LINES })
  end

  # The halo is a THICK pass underneath, so it has to be issued first: draw2d
  # composites in call order with no depth test, and reversing them paints the
  # halo over the stroke it exists to separate.
  def test_the_halo_pass_is_first_thicker_and_dark
    session = build_session
    view = paint(session)
    halo, main = view.draws
    assert_operator(halo.width, :>, main.width)
    assert_equal(HtuScalePlusPlus::Palette.color(:bbox_halo).to_a, halo.color.to_a)
    assert_equal(HtuScalePlusPlus::Palette.color(:selection).to_a, main.color.to_a)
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
    assert_equal(2, @view.draws.size)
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

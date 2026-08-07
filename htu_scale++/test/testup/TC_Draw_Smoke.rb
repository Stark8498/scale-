# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — every Parts module, every degenerate target, against a real View.
#
# `draw` runs sixty times a second. A raise inside it is not one bad frame: the
# breaker trips and the ENTIRE HUD goes dark for the rest of the session, so the
# user's report is "the tool stopped working", with no way to say when.
#
# Tier 1 paints onto a FakeCanvas that accepts anything. A real `view.draw2d`
# does not: it rejects an empty point array, it rejects NaN, and a zero-length
# vector reaches it as NaN from any normalisation upstream. Those are exactly
# what the degenerate fixtures below produce.
#
# Nothing here checks that the output LOOKS right — that is Tier 3, and no
# automated test can do it. This checks only that we never raise and never trip
# the breaker, which is the cheap half and the half that fails silently.
class TC_Draw_Smoke < TestUp::TestCase

  # Every fixture is a shape that has broken a renderer at some point in this
  # project's design, plus the camera angles that collapse a projection.
  FIXTURES = {
    'ordinary box' => ->(e) { box(e, 10, 6, 4) },
    'zero thickness' => ->(e) { box(e, 10, 6, 0) },
    'hairline panel' => ->(e) { box(e, 40, 40, 0.01) },
    'huge' => ->(e) { box(e, 1000, 1000, 1000) },
    'tiny' => ->(e) { box(e, 0.02, 0.02, 0.02) },
    'empty definition' => ->(e) { e.add_group },
    'mirrored' => lambda { |e|
      g = box(e, 10, 6, 4)
      g.transformation = g.transformation * Geom::Transformation.scaling(ORIGIN, -1, 1, 1)
      g
    },
    'rotated off-axis' => lambda { |e|
      g = box(e, 10, 6, 4)
      g.transformation = Geom::Transformation.rotation(ORIGIN, Geom::Vector3d.new(1, 1, 1), 37.degrees)
      g
    }
  }.freeze

  CAMERAS = {
    'iso' => [Geom::Point3d.new(80, -80, 60), ORIGIN],
    'top' => [Geom::Point3d.new(0, 0, 100), ORIGIN],
    'front' => [Geom::Point3d.new(0, -100, 0), ORIGIN],
    'side' => [Geom::Point3d.new(100, 0, 0), ORIGIN],
    'edge on' => [Geom::Point3d.new(100, 0, 0.0001), ORIGIN]
  }.freeze

  def self.box(entities, x, y, z)
    group = entities.add_group
    face = group.entities.add_face([0, 0, 0], [x, 0, 0], [x, y, 0], [0, y, 0])
    face.pushpull(z) if z.abs > 1.0e-9 && face
    group
  end

  def setup
    @model = Sketchup.active_model
    @model.start_operation('TC_Draw_Smoke', true)
    @view = @model.active_view
    @camera_backup = [@view.camera.eye, @view.camera.target, @view.camera.up]
    @session = HtuScalePlusPlus::App::Session.for(@model)
  end

  def teardown
    @view.camera.set(*@camera_backup) if @camera_backup
    @model.abort_operation
    HtuScalePlusPlus::Model::Applier.forget_all!
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  # ---------------------------------------------------------- the whole grid
  # One test rather than forty, because a failure needs the WHOLE list of what
  # broke: fixing them one rebuild at a time is the slowest possible loop when
  # each run needs SketchUp restarted.
  def test_every_fixture_paints_in_both_modes_from_every_camera
    failures = []

    FIXTURES.each do |shape_name, build|
      group = build.call(@model.entities)
      @model.selection.clear
      @model.selection.add(group)
      @session.refresh_target!

      CAMERAS.each do |camera_name, (eye, target)|
        @view.camera.set(eye, target, Z_AXIS)

        %i[active passive].each do |mode|
          @session.tool_state = mode == :active ? :active : :none
          @session.breaker.reset!
          @session.invalidate(:selection)

          where = "#{shape_name} / #{camera_name} / #{mode}"
          begin
            HtuScalePlusPlus::Render::Hud.draw(@session, @view, mode)
          rescue StandardError => e
            failures << "#{where}: RAISED #{e.class}: #{e.message}"
            next
          end

          failures << "#{where}: breaker tripped" if @session.degraded?
        end
      end

      group.erase! if group.valid?
    end

    assert(failures.empty?, "#{failures.size} draw failure(s):\n  #{failures.join("\n  ")}")
  end

  # A target scrolled entirely off screen still projects — to coordinates far
  # outside the viewport. Nothing may clamp them into view (that would draw a
  # HUD for an object the user cannot see) and nothing may divide by the
  # off-screen distance.
  def test_an_off_screen_target_paints_without_raising
    group = self.class.box(@model.entities, 10, 6, 4)
    group.transformation = Geom::Transformation.translation(Geom::Vector3d.new(50_000, 0, 0))
    @model.selection.clear
    @model.selection.add(group)
    @session.refresh_target!
    @session.tool_state = :active
    @session.breaker.reset!

    HtuScalePlusPlus::Render::Hud.draw(@session, @view, :active)

    refute(@session.degraded?, "off-screen target tripped the breaker: #{@session.diagnostics.inspect}")
  end

  # With nothing selected there is no target and no layout, and `draw` must
  # return false rather than paint an empty frame or raise on nil.
  def test_no_selection_paints_nothing_and_does_not_raise
    @model.selection.clear
    @session.refresh_target!
    @session.breaker.reset!

    refute(HtuScalePlusPlus::Render::Hud.draw(@session, @view, :active),
           'the HUD claims it painted something with nothing selected')
    refute(@session.degraded?)
  end

  # The pen state is shared with every other extension drawing in the same
  # frame. Leaving stipple or a fat line width behind corrupts THEIR output, and
  # the bug report goes to them.
  def test_the_pen_is_restored_after_a_paint
    group = self.class.box(@model.entities, 10, 6, 4)
    @model.selection.clear
    @model.selection.add(group)
    @session.refresh_target!
    @session.tool_state = :active

    HtuScalePlusPlus::Render::Hud.draw(@session, @view, :active)

    assert_equal('', @view.line_stipple.to_s,
                 'stipple was left set — the next overlay in this frame inherits it')
    assert_in_delta(1.0, @view.line_width.to_f, 1.0e-6,
                    'line width was left fat — the next overlay inherits it')
  end

end

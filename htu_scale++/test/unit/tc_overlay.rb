# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Interact::ScaleOverlay and OverlayInstaller.
#
# THE ENABLED STATE IS NOT OURS (§6.3). It lives with the in-memory model, the
# user toggles it in SketchUp's own Overlays panel, and there is no callback
# when they do. Everything here is about respecting that: seed once on a fresh
# add, sample thereafter, never assert.
#
# The other half is the tri-state that decides who draws. Two drawers in one
# frame is double-strength halo and doubled cost; zero is an extension that
# looks broken while the user orbits to judge the scale they just applied.
class TcOverlay < Minitest::Test
  Installer = HtuScalePlusPlus::Interact::OverlayInstaller
  ScaleOverlay = HtuScalePlusPlus::Interact::ScaleOverlay
  Session = HtuScalePlusPlus::Session
  Settings = HtuScalePlusPlus::Settings

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new
    @view.axonometric!
  end

  def build_session(select: true)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(10, 4, 2))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    entity = Sketchup::Group.new(definition, Geom::Transformation.new)
    model = Sketchup::Model.new
    model.active_view = @view
    model.selection = Sketchup::Selection.new(select ? [entity] : [])
    session = Session.for(model)
    session.refresh_target!
    [session, model]
  end

  # ------------------------------------------------------------ installing

  def test_ensure_adds_exactly_one
    session, model = build_session
    overlay = Installer.ensure(model, session)
    refute_nil(overlay)
    assert_equal(1, model.overlays.size)
    assert_same(overlay, Installer.ensure(model, session))
    assert_equal(1, model.overlays.size)
  end

  def test_a_second_ensure_repoints_the_session
    session, model = build_session
    overlay = Installer.ensure(model, session)
    other, = build_session
    assert_same(other, Installer.ensure(model, other).session)
    assert_same(overlay, Installer.find(model))
  end

  # A development reload leaves an overlay with the right id and the WRONG
  # class, drawing with a dead session on every frame. Restarting SketchUp is
  # the only other cure.
  def test_a_stale_overlay_from_a_previous_class_is_replaced
    session, model = build_session
    stale = Sketchup::Overlay.new(Installer::OVERLAY_ID, 'old')
    model.overlays.add(stale)
    overlay = Installer.ensure(model, session)
    assert_equal(1, model.overlays.size)
    refute_same(stale, overlay)
    assert_instance_of(ScaleOverlay, overlay)
  end

  def test_another_vendors_overlay_is_left_alone
    session, model = build_session
    theirs = Sketchup::Overlay.new('com.example.other', 'Theirs')
    model.overlays.add(theirs)
    Installer.ensure(model, session)
    assert_equal(2, model.overlays.size)
    assert_includes(model.overlays.to_a, theirs)
  end

  # `enabled=` raises on an overlay that has not been added yet, so the order
  # in `add` is mandatory rather than stylistic.
  def test_the_fresh_add_is_seeded_from_the_persisted_default
    Settings.overlay_enabled_default = false
    session, model = build_session
    refute(Installer.ensure(model, session).enabled?)
    Settings.overlay_enabled_default = true
    session2, model2 = build_session
    assert(Installer.ensure(model2, session2).enabled?)
  end

  # THE USER'S CHOICE WINS. They unchecked us for this model; a second ensure
  # must not put it back.
  def test_an_existing_overlay_is_never_re_enabled
    Settings.overlay_enabled_default = true
    session, model = build_session
    overlay = Installer.ensure(model, session)
    overlay.enabled = false
    Installer.ensure(model, session)
    refute(overlay.enabled?, 'we overrode a choice the user made in the Overlays panel')
  end

  # No callback exists for the panel checkbox, so sample at the moments we are
  # guaranteed to run and persist it as the default for the NEXT new model.
  def test_sampling_records_what_the_user_left_it_at
    Settings.overlay_enabled_default = true
    session, model = build_session
    Installer.ensure(model, session).enabled = false
    assert(Installer.sample_enabled(model))
    refute(Settings.overlay_enabled_default)
  end

  def test_sampling_a_model_with_no_overlay_changes_nothing
    Settings.overlay_enabled_default = true
    _session, model = build_session
    refute(Installer.sample_enabled(model))
    assert(Settings.overlay_enabled_default)
  end

  def test_a_model_that_cannot_hold_overlays_is_not_an_error
    session, = build_session
    assert_nil(Installer.ensure(Object.new, session))
    assert_nil(Installer.ensure(nil, session))
    assert_nil(Installer.find(Object.new))
  end

  def test_removing_takes_ours_and_only_ours
    session, model = build_session
    theirs = Sketchup::Overlay.new('com.example.other', 'Theirs')
    model.overlays.add(theirs)
    Installer.ensure(model, session)
    assert(Installer.remove(model))
    assert_equal([theirs], model.overlays.to_a)
    refute(Installer.remove(model))
  end

  # ---------------------------------------------------------- the drawing

  def paint(session, model)
    overlay = Installer.ensure(model, session)
    @view.reset_calls!
    overlay.draw(@view)
    @view
  end

  # EXACTLY ONE DRAWER PER FRAME. The Tool draws when it is active; this draws
  # otherwise. A suspended Tool receives no draw at all, which is why gating on
  # :active alone keeps the HUD up through an orbit.
  def test_the_overlay_stands_down_while_the_tool_is_active
    session, model = build_session
    session.tool_state = :active
    assert_empty(paint(session, model).draws)
  end

  def test_the_overlay_draws_when_the_tool_is_not
    session, model = build_session
    session.tool_state = :none
    refute_empty(paint(session, model).draws)
  end

  def test_the_overlay_keeps_drawing_through_a_suspend
    session, model = build_session
    session.tool_state = :suspended
    refute_empty(paint(session, model).draws,
                 'the HUD went dark during the orbit that judges the scale')
  end

  # Passive means the silhouette and nothing else. Handles you cannot grab and
  # a dimension you cannot click are furniture.
  def test_passive_paints_the_silhouette_and_nothing_else
    session, model = build_session
    session.tool_state = :none
    view = paint(session, model)
    assert_equal(1, view.draws.size, 'one batched silhouette call, and no more')
    assert(view.draws.all? { |c| c.mode == GL_LINES })
  end

  def test_nothing_selected_draws_nothing
    session, model = build_session(:select => false)
    session.tool_state = :none
    assert_empty(paint(session, model).draws)
  end

  # The breaker is the OUTERMOST wrapper, so a raise from Layout or any Parts
  # module is contained where it would otherwise repeat sixty times a second.
  def test_a_raising_layout_trips_the_breaker_instead_of_the_frame
    session, model = build_session
    session.tool_state = :none
    overlay = Installer.ensure(model, session)
    session.layout.define_singleton_method(:ensure!) { |*| raise 'layout on fire' }
    5.times { overlay.draw(@view) }
    assert_operator(session.breaker.failures['hud.passive'], :>=,
                    HtuScalePlusPlus::DrawBreaker::TRIP_AFTER)
  end

  def test_a_nil_session_does_not_raise_out_of_draw
    overlay = ScaleOverlay.new(nil)
    assert_nil(overlay.draw(@view))
  end

  # getExtents is called before draw and must never be empty, or SketchUp
  # clips the HUD away at some camera angles.
  def test_extents_are_never_empty
    session, model = build_session
    overlay = Installer.ensure(model, session)
    box = overlay.getExtents
    refute(box.empty?, 'an empty extents box lets SketchUp clip the HUD away')
  end

  def test_it_identifies_itself
    session, model = build_session
    overlay = Installer.ensure(model, session)
    assert_equal(Installer::OVERLAY_ID, overlay.overlay_id)
    assert_match(/ScaleOverlay/, overlay.to_s)
  end
end

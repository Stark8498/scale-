# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — risk #9.
#
# The passive HUD depends on exactly one overlay staying attached to the model
# and staying enabled. Two things about the Overlay API are load-bearing here and
# neither is provable outside SketchUp:
#
#   1. `enabled=` raises on an overlay that has not been added yet. The whole
#      ORDER of `OverlayInstaller#add` exists for that one sentence. If it is not
#      true, the ordering is cargo cult. If it IS true and we ever reorder, the
#      overlay installs disabled and the HUD is silently dead.
#
#   2. File ▸ New on Windows reuses the same `Sketchup::Model` object while
#      resetting `model.overlays`. Our binding keys off the model object, so it
#      believes it is still installed while the overlay is gone.
#
# The failure mode for both is the same and it is the worst kind: nothing raises,
# nothing logs, the HUD just stops appearing.
class TC_Overlay_Install < TestUp::TestCase

  def setup
    @model = Sketchup.active_model
    @session = HtuScalePlusPlus::App::Session.for(@model)
    HtuScalePlusPlus::Interact::OverlayInstaller.remove(@model)
  end

  def teardown
    HtuScalePlusPlus::Interact::OverlayInstaller.remove(@model)
  end

  def installer
    HtuScalePlusPlus::Interact::OverlayInstaller
  end

  # ------------------------------------------------------- the ordering rule
  # Directly, with a bare overlay, no installer involved. This is the assertion
  # the installer's comment makes; if it stops holding, the comment is a lie and
  # the reader will believe it.
  def test_enabled_before_add_raises
    overlay = HtuScalePlusPlus::Interact::ScaleOverlay.new(@session)

    assert_raises(RuntimeError,
                  'enabled= on an unattached overlay no longer raises — ' \
                  'OverlayInstaller#add orders itself around this being true') do
      overlay.enabled = true
    end
  ensure
    installer.remove(@model)
  end

  def test_add_then_enable_is_accepted
    overlay = installer.ensure(@model, @session)

    refute_nil(overlay, 'the overlay did not install')
    assert(overlay.valid?, 'the overlay installed but reports itself invalid')
    assert_equal(HtuScalePlusPlus::Interact::OverlayInstaller::OVERLAY_ID, overlay.overlay_id)
  end

  # ----------------------------------------------------------- id uniqueness
  # SketchUp refuses a duplicate overlay id. `ensure` must therefore be
  # idempotent by finding, not by adding and hoping.
  def test_ensure_is_idempotent
    first = installer.ensure(@model, @session)
    second = installer.ensure(@model, @session)

    assert_same(first, second, 'ensure added a second overlay instead of finding the first')
    matching = @model.overlays.select do |o|
      o.overlay_id == HtuScalePlusPlus::Interact::OverlayInstaller::OVERLAY_ID
    end
    assert_equal(1, matching.size, "#{matching.size} overlays share our id")
  end

  # `ensure` re-points the session on an overlay it finds. After a development
  # reload the overlay outlives the Session object, and an overlay drawing from
  # a dead session is a raise every frame.
  def test_ensure_repoints_the_session_on_an_existing_overlay
    overlay = installer.ensure(@model, @session)
    HtuScalePlusPlus::App::Session.forget(@model)
    fresh = HtuScalePlusPlus::App::Session.for(@model)
    refute_same(@session, fresh, 'expected a genuinely new Session for this test')

    again = installer.ensure(@model, fresh)

    assert_same(overlay, again)
    assert_same(fresh, again.session, 'ensure did not re-point the session')
  end

  # ------------------------------------------------------- the enabled state
  # §6.3: seed once on a FRESH add, sample thereafter, never assert. So a user
  # who unchecks us must STAY unchecked across an `ensure`.
  def test_ensure_does_not_re_enable_an_overlay_the_user_disabled
    overlay = installer.ensure(@model, @session)
    overlay.enabled = false

    installer.ensure(@model, @session)

    refute(overlay.enabled?,
           'ensure re-asserted the enabled state — the Overlays-panel checkbox ' \
           'is the user\'s, and there is no callback to tell us they moved it')
  end

  def test_sample_enabled_persists_what_it_found_as_the_next_default
    original = HtuScalePlusPlus::Settings.overlay_enabled_default
    overlay = installer.ensure(@model, @session)
    overlay.enabled = false

    assert(installer.sample_enabled(@model))
    refute(HtuScalePlusPlus::Settings.overlay_enabled_default,
           'sampling did not record the disabled state for the next new model')
  ensure
    HtuScalePlusPlus::Settings.overlay_enabled_default = original
  end

  # ------------------------------------------------------------- File ▸ New
  # THE ONE THIS SUITE EXISTS FOR.
  #
  # Cannot be automated end-to-end: `Sketchup.file_new` shows a save prompt and
  # TestUp cannot dismiss it. So it is scripted for a human and the assertions
  # run after they do the step. Marked `skip` unless the runner opts in, because
  # an unattended run must not hang on a modal.
  def test_survives_file_new
    unless ENV['HTU_MANUAL_FILE_NEW']
      skip('set HTU_MANUAL_FILE_NEW=1 and run interactively: this test does File > New')
    end

    installer.ensure(@model, @session)
    before = @model.object_id

    Sketchup.file_new

    model = Sketchup.active_model
    puts "\nmodel object reused across File > New: #{model.object_id == before}\n"

    # Whether or not the object was reused, the contract is the same: after the
    # app observer rebinds, the overlay is present again.
    HtuScalePlusPlus::App::ModelBinding.attach(model)
    session = HtuScalePlusPlus::App::Session.for(model)
    overlay = installer.ensure(model, session)

    refute_nil(overlay, 'no overlay after File > New — the passive HUD is dead')
    assert(installer.find(model), 'the overlay is not findable on the new model')
  end

  # The same shape as File ▸ New, without the modal: clear the overlays behind
  # the installer's back and prove `ensure` recovers rather than believing its
  # own memory. This is the automatable half of risk #9.
  def test_ensure_recovers_when_the_overlay_disappears_behind_us
    installer.ensure(@model, @session)
    @model.overlays.each { |o| @model.overlays.remove(o) }
    assert_nil(installer.find(@model), 'setup failed — the overlay is still there')

    recovered = installer.ensure(@model, @session)

    refute_nil(recovered, 'ensure did not re-add after the overlay vanished')
  end

  # ------------------------------------------------------------------ stale
  # A reload leaves an overlay that matches the id but is an instance of the OLD
  # class object. `add` removes it first. Simulated with a throwaway subclass,
  # since a real reload cannot happen inside one test.
  def test_a_stale_same_id_overlay_is_replaced
    stale_class = Class.new(Sketchup::Overlay) do
      def initialize
        super(HtuScalePlusPlus::Interact::OverlayInstaller::OVERLAY_ID, 'Stale HtuScalePlusPlus')
      end
    end
    stale = stale_class.new
    @model.overlays.add(stale)

    fresh = HtuScalePlusPlus::Interact::OverlayInstaller.ensure(@model, @session)

    refute_nil(fresh, 'the installer gave up rather than replacing the stale overlay')
    assert_kind_of(HtuScalePlusPlus::Interact::ScaleOverlay, fresh)
    assert_equal(1, @model.overlays.count do |o|
      o.overlay_id == HtuScalePlusPlus::Interact::OverlayInstaller::OVERLAY_ID
    end)
  end

  def test_getExtents_returns_a_usable_bounding_box
    overlay = installer.ensure(@model, @session)
    box = overlay.getExtents

    assert_kind_of(Geom::BoundingBox, box)
  end

end

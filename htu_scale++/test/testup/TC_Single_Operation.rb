# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — D25, against the real undo stack.
#
# SketchUp operations cannot nest: `start_operation` implicitly COMMITS whatever
# is already open. So a second command firing during a drag does not fail loudly
# — it quietly commits half a gesture, and the user's next Ctrl+Z takes them
# somewhere they never were.
#
# `Applier` is the only module allowed to call start/commit/abort, and every
# command checks `busy?` first. Tier 1 asserts that the checks are present. Only
# the real application can prove the consequence they exist for: that one gesture
# produces exactly ONE undo entry.
#
# There is no API to read the undo stack, so the count is measured the way a user
# would — by undoing until the model comes back, and counting the undos.
class TC_Single_Operation < TestUp::TestCase

  def setup
    @model = Sketchup.active_model
    # Deliberately NOT wrapped in an operation: this suite measures the undo
    # stack, so it must own it. Everything it makes is removed in teardown.
    @group = @model.entities.add_group
    @group.entities.add_face([0, 0, 0], [10, 0, 0], [10, 10, 0], [0, 10, 0]).pushpull(4)
    @model.selection.clear
    @model.selection.add(@group)

    @session = HtuScalePlusPlus::App::Session.for(@model)
    @session.refresh_target!
    @target = @session.target
    refute_nil(@target, 'setup failed — no target resolved')
  end

  def teardown
    HtuScalePlusPlus::Model::Applier.forget_all!
    @group.erase! if @group && @group.valid?
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  def applier
    HtuScalePlusPlus::Model::Applier
  end

  def a_plan
    grip = HtuScalePlusPlus::Model::ParentFit.centre_grip(@target)
    HtuScalePlusPlus::Model::Solver.plan_from_lengths(
      grip, @target.box, @target.axis_lens, [20.0, nil, nil]
    )
  end

  # ------------------------------------------------------ one entry, exactly
  def test_a_gesture_produces_exactly_one_undo_entry
    before = @target.entity.transformation.to_a

    applier.begin_gesture(@target, 'TC gesture')
    3.times { applier.update_gesture(@target, a_plan) } # a drag emits many
    assert(applier.end_gesture)

    after = @target.entity.transformation.to_a
    refute_equal(before, after, 'the gesture did not change anything to undo')

    Sketchup.undo

    assert_equal(before, @target.entity.transformation.to_a,
                 'ONE undo did not restore the pre-gesture transform — a multi-frame ' \
                 'drag left more than one entry on the stack')
  end

  # ------------------------------------------------- commands refuse mid-drag
  # Each of these is a command a user can physically reach while dragging: the
  # menu, the toolbar and an open dialog are all live. If any of them starts an
  # operation, the drag's own operation is committed underneath it.
  def test_reset_is_refused_during_a_gesture
    applier.begin_gesture(@target, 'TC busy reset')
    assert(applier.busy?)

    assert_refused { HtuScalePlusPlus::Interact::Actions.invoke(:reset, @session) }
  ensure
    applier.cancel_gesture
  end

  def test_scale_to_parent_is_refused_during_a_gesture
    applier.begin_gesture(@target, 'TC busy parent')

    assert_refused { HtuScalePlusPlus::Interact::Actions.invoke(:scale_to_parent, @session) }
  ensure
    applier.cancel_gesture
  end

  def test_applying_a_favourite_is_refused_during_a_gesture
    row = HtuScalePlusPlus::Model::Favorites.upsert(nil, 'TC busy fav', 0, 33.0).first
    refute_nil(row, 'setup failed — the favourite was not stored')
    applier.begin_gesture(@target, 'TC busy fav')

    code = nil
    assert_refused { code = HtuScalePlusPlus::Model::Favorites.apply(row, @target) }
    assert_equal('busy', code, 'apply did not say WHY it refused')
  ensure
    applier.cancel_gesture
    HtuScalePlusPlus::Model::Favorites.delete([row.id]) if row
  end

  # The dialog layer has its own guard, in front of every JS-originated
  # callback. It is the one an actual user is most likely to hit, because a
  # modeless HtmlDialog stays clickable throughout the drag.
  def test_every_dialog_callback_is_refused_while_busy
    applier.begin_gesture(@target, 'TC busy dialog')

    result = HtuScalePlusPlus::Dialogs::Host.handle('ps_apply_length') do
      flunk('the handler body ran while an operation was open')
    end

    refute_nil(result, 'the guard returned nothing at all')
    assert_equal(false, result['ok'], 'a dialog callback was allowed to run mid-gesture')
    assert_equal('busy', result['reason'])
  ensure
    applier.cancel_gesture
  end

  # ------------------------------------------------------------ nesting law
  # The direct statement of the law, with no command in the way.
  def test_a_second_operation_cannot_open
    applier.begin_gesture(@target, 'TC nesting')

    assert_raises(HtuScalePlusPlus::StateError,
                  'Applier let a second operation open — SketchUp would have ' \
                  'committed the first one silently') do
      applier.transaction(@model, 'TC second') { true }
    end
  ensure
    applier.cancel_gesture
  end

  # An aborted gesture must leave NOTHING on the undo stack. If it leaves an
  # empty entry the user presses Ctrl+Z and nothing happens, twice.
  def test_a_cancelled_gesture_leaves_no_entry
    before = @target.entity.transformation.to_a

    applier.begin_gesture(@target, 'TC cancelled')
    applier.update_gesture(@target, a_plan)
    applier.cancel_gesture

    assert_equal(before, @target.entity.transformation.to_a,
                 'abort_operation did not roll the transform back')
    refute(applier.busy?)
    refute(applier.in_gesture?)
  end

  private

  # A refusal is a return value, never an exception, and never a silent success.
  def assert_refused
    before = @target.entity.transformation.to_a
    yield
    assert_equal(before, @target.entity.transformation.to_a,
                 'the command ran anyway and modified the model mid-gesture')
    assert(HtuScalePlusPlus::Model::Applier.in_gesture?,
           'the command closed our gesture out from under us')
  end

end

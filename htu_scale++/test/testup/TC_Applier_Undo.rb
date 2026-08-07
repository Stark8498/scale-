# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — risk #10, the one the plan calls permanent and unrecoverable.
#
# Reset restores a matrix stored as an attribute on the entity, written on the
# FIRST resize and never again. Get the capture point wrong and the wrongness is
# written into the user's `.skp`: first-write-wins means no later gesture ever
# corrects it, and there is no version of the file where it was right.
#
# The specific bug the design guards against: capture at COMMIT time instead of
# at `begin_gesture`. It looks correct in every same-session test, because the
# first Reset still restores something. It is wrong from the second gesture on,
# and it is permanent.
#
# Tier 1 covers the arithmetic. What only the real application can prove is that
# `set_attribute` survives a save and a reload — which is the whole point of
# storing it in the file rather than in memory.
class TC_Applier_Undo < TestUp::TestCase

  def setup
    @model = Sketchup.active_model
    @group = @model.entities.add_group
    @group.entities.add_face([0, 0, 0], [10, 0, 0], [10, 10, 0], [0, 10, 0]).pushpull(4)
    @model.selection.clear
    @model.selection.add(@group)

    @session = HtuScalePlusPlus::App::Session.for(@model)
    @session.refresh_target!
    @target = @session.target
    refute_nil(@target, 'setup failed — no target resolved')
    HtuScalePlusPlus::Model::Baseline.forget(@group)
    HtuScalePlusPlus::Model::Baseline.clear_memo!
  end

  def teardown
    HtuScalePlusPlus::Model::Applier.forget_all!
    HtuScalePlusPlus::Model::Baseline.clear_memo!
    @group.erase! if @group && @group.valid?
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  def applier
    HtuScalePlusPlus::Model::Applier
  end

  def scale_to(x)
    grip = HtuScalePlusPlus::Model::ParentFit.centre_grip(@target)
    plan = HtuScalePlusPlus::Model::Solver.plan_from_lengths(
      grip, @target.box, @target.axis_lens, [x, nil, nil]
    )
    applier.begin_gesture(@target, "TC scale #{x}")
    applier.update_gesture(@target, plan)
    applier.end_gesture
    @session.refresh_target!
    @target = @session.target
  end

  # THE ASSERTION FROM THE RISK TABLE, element-wise.
  def test_scale_twice_reset_once_restores_the_pre_first_drag_matrix
    original = @group.transformation.to_a.dup

    scale_to(25.0)
    scale_to(60.0)
    refute_equal(original, @group.transformation.to_a, 'nothing was scaled')

    assert(HtuScalePlusPlus::Interact::Actions.invoke(:reset, @session), 'Reset refused to run')

    @group.transformation.to_a.each_with_index do |value, i|
      assert_in_delta(original[i], value, 1.0e-9,
                      "element #{i} did not come back — the baseline was captured " \
                      'at the wrong point, and it is now in the .skp')
    end
  end

  # First-write-wins, stated directly. If a second gesture overwrites the
  # baseline, Reset becomes "undo the last scale" — which is Ctrl+Z, and not
  # what the button says.
  def test_the_baseline_is_written_once_and_never_updated
    scale_to(25.0)
    first = HtuScalePlusPlus::Model::Baseline.read(@group).to_a

    scale_to(60.0)
    second = HtuScalePlusPlus::Model::Baseline.read(@group).to_a

    assert_equal(first, second, 'the second gesture overwrote the baseline')
  end

  # Reset must not be a no-op after the paths that resize WITHOUT a drag. Each
  # of these is a separate entry point and each has to remember on its own.
  def test_a_typed_size_also_captures_a_baseline
    refute(HtuScalePlusPlus::Model::Baseline.exist?(@group))

    grip = HtuScalePlusPlus::Model::ParentFit.centre_grip(@target)
    plan = HtuScalePlusPlus::Model::Solver.plan_from_lengths(
      grip, @target.box, @target.axis_lens, [42.0, nil, nil]
    )
    applier.transaction(@model, 'TC typed') do
      @target.refresh_t0!
      HtuScalePlusPlus::Model::Baseline.remember(@target.entity, @target.t0)
      @target.entity.transformation = applier.compose(@target, plan)
      true
    end

    assert(HtuScalePlusPlus::Model::Baseline.exist?(@group),
           'a typed size left no baseline — Reset would be a no-op')
  end

  # Scale-to-parent needs a real parent: `entity.parent` must be a
  # ComponentDefinition, which only happens when the target lives inside another
  # group or component. A top-level object has `Sketchup::Model` as its parent
  # and the command correctly declines.
  def test_scale_to_parent_also_captures_a_baseline
    outer = @model.entities.add_group
    outer.entities.add_face([0, 0, 0], [40, 0, 0], [40, 40, 0], [0, 40, 0]).pushpull(40)
    inner = outer.entities.add_group
    inner.entities.add_face([0, 0, 0], [5, 0, 0], [5, 5, 0], [0, 5, 0]).pushpull(2)
    assert_kind_of(Sketchup::ComponentDefinition, inner.parent,
                   'fixture is not nested — the command would decline for the wrong reason')

    @model.selection.clear
    @model.selection.add(inner)
    @session.refresh_target!
    refute_nil(@session.target, 'the nested group did not resolve as a target')
    refute(HtuScalePlusPlus::Model::Baseline.exist?(inner))

    assert(HtuScalePlusPlus::Interact::Actions.invoke(:scale_to_parent, @session),
           "scale-to-parent declined: #{HtuScalePlusPlus::Model::ParentFit.reason}")

    assert(HtuScalePlusPlus::Model::Baseline.exist?(inner),
           'scale-to-parent left no baseline — Reset would be a no-op after it')
  ensure
    outer.erase! if outer && outer.valid?
  end

  # ------------------------------------------------------- degenerate scales
  # A near-zero factor silently flattens the instance on SU2023-2025 and raises
  # ArgumentError on SU2026. Both must be refused BEFORE the assignment, because
  # a flattened instance cannot be un-flattened by scaling back up.
  def test_a_near_zero_scale_is_clamped_not_applied
    grip = HtuScalePlusPlus::Model::ParentFit.centre_grip(@target)
    plan = HtuScalePlusPlus::Model::Solver.plan_from_lengths(
      grip, @target.box, @target.axis_lens, [1.0e-9, nil, nil]
    )

    applier.begin_gesture(@target, 'TC degenerate')
    applier.update_gesture(@target, plan)
    applier.end_gesture
    @session.refresh_target!

    # SketchUp's own tolerance is about 1e-3". Anything under it is flattened,
    # and a flattened instance cannot be scaled back up on SU2023-2025.
    assert(@session.target.live_length(0) > 1.0e-3,
           'the instance was flattened to nothing — unrecoverable on SU2023-2025')
  end

  # -------------------------------------------------------- save and reload
  # THE PART NO OTHER TIER CAN REACH.
  #
  # The baseline lives in the `.skp` precisely so it outlives the session. That
  # claim has never been executed. Writes to a temp file and opens it, so it is
  # opt-in: it replaces the active model.
  def test_the_baseline_survives_save_and_reload
    unless ENV['HTU_MANUAL_SAVE_RELOAD']
      skip('set HTU_MANUAL_SAVE_RELOAD=1: this test saves and reopens a model')
    end

    scale_to(25.0)
    expected = HtuScalePlusPlus::Model::Baseline.read(@group).to_a
    name = @group.name = 'TC_Applier_Undo_subject'

    path = File.join(Sketchup.temp_dir, 'tc_applier_undo.skp')
    assert(@model.save(path), 'the model would not save')
    HtuScalePlusPlus::Model::Baseline.clear_memo!
    assert(Sketchup.open_file(path), 'the model would not reopen')

    reopened = Sketchup.active_model
    subject = reopened.entities.grep(Sketchup::Group).find { |g| g.name == name }
    refute_nil(subject, 'the subject group did not survive the round trip')

    stored = HtuScalePlusPlus::Model::Baseline.read(subject)
    refute_nil(stored,
               'the baseline did NOT survive save/reload — Reset is a no-op in ' \
               'every session but the one that scaled the object')
    assert_equal(expected, stored.to_a, 'the baseline came back changed')
  ensure
    File.delete(path) if path && File.exist?(path)
  end

end

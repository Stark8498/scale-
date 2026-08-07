# frozen_string_literal: true

require_relative '../support/su_stub'

# Risk #10: the baseline capture point. Getting it wrong is PERMANENT — the
# value persists in the .skp and first-write-wins means later gestures never
# correct it, so Reset is a no-op for the lifetime of the file.
#
# Risk #4 in the API sense: one undo entry per gesture. Operations cannot nest,
# so a second manager anywhere would silently commit half a drag.
#
# Both are provable here, with a Model double, at Tier 1 — years before
# TestUp gets a chance.
class TcApplier < Minitest::Test
  Applier = HtuScalePlusPlus::Model::Applier
  Baseline = HtuScalePlusPlus::Model::Baseline
  Target = HtuScalePlusPlus::Model::Target
  Solver = HtuScalePlusPlus::Model::Solver

  # Records whether the gesture marker was still set when commit_operation ran.
  # Since SU2016 every queued observer event fires DURING commit, so a marker
  # still set at that moment suppresses the post-commit re-snapshot that keeps
  # the layout in step with what was just applied.
  class RecordingModel < Sketchup::Model
    attr_reader :in_gesture_at_commit

    def commit_operation
      @in_gesture_at_commit = HtuScalePlusPlus::Model::Applier.in_gesture?
      super
    end
  end

  def setup
    HtuTest.reset!
    @t0 = Geom::Transformation.translation([12, 0, 0])
    @target = build_target(@t0)
  end

  def build_target(t0, model = nil)
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(10, 4, 2))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    group = Sketchup::Group.new(definition, t0)
    model ||= RecordingModel.new
    Target.new(group, model)
  end

  def plan(factors, fixed = [0.0, 0.0, 0.0])
    Solver::Plan.new(:axes => [0, 1, 2], :factors => factors,
                     :fixed_def => fixed, :lengths => [0.0, 0.0, 0.0])
  end

  # -------------------------------------------------------------- one undo

  def test_a_gesture_produces_exactly_one_committed_operation
    Applier.begin_gesture(@target, 'HtuScalePlusPlus Scale')
    3.times { |i| Applier.update_gesture(@target, plan([1.0 + i, 1.0, 1.0])) }
    Applier.end_gesture

    operations = @target.model.operations
    assert_equal(1, operations.size)
    assert_equal(:committed, operations.first[:state])
    assert_equal('HtuScalePlusPlus Scale', operations.first[:name])
    # disable_ui, because a drag emits an update every frame.
    assert_equal(true, operations.first[:disable_ui])
  end

  def test_busy_is_true_only_while_an_operation_is_open
    refute(Applier.busy?)
    Applier.begin_gesture(@target, 'Scale')
    assert(Applier.busy?)
    assert(Applier.in_gesture?)
    Applier.end_gesture
    refute(Applier.busy?)
    refute(Applier.in_gesture?)
  end

  def test_a_second_gesture_cannot_open_over_the_first
    Applier.begin_gesture(@target, 'Scale')
    assert_raises(HtuScalePlusPlus::StateError) { Applier.begin_gesture(@target, 'Scale again') }
    assert_raises(HtuScalePlusPlus::StateError) { Applier.transaction(@target.model, 'Reset') { true } }
  ensure
    Applier.cancel_gesture
  end

  def test_updating_without_a_gesture_is_a_state_error
    assert_raises(HtuScalePlusPlus::StateError) { Applier.update_gesture(@target, plan([2.0, 1.0, 1.0])) }
  end

  def test_the_gesture_marker_is_cleared_before_the_commit_fires_observers
    Applier.begin_gesture(@target, 'Scale')
    Applier.update_gesture(@target, plan([2.0, 1.0, 1.0]))
    Applier.end_gesture
    assert_equal(false, @target.model.in_gesture_at_commit,
                 'in_gesture? was still true during commit_operation')
  end

  def test_cancel_aborts_the_operation
    Applier.begin_gesture(@target, 'Scale')
    Applier.update_gesture(@target, plan([2.0, 1.0, 1.0]))
    assert(Applier.cancel_gesture)
    assert_equal(:aborted, @target.model.operations.first[:state])
    refute(Applier.busy?)
  end

  # External undo (onCancel reason 2): the operation is already gone, and
  # aborting one that no longer exists raises. So forget, do not abort.
  def test_forget_does_not_touch_the_model
    Applier.begin_gesture(@target, 'Scale')
    assert(Applier.forget_gesture)
    refute(Applier.busy?)
    assert_empty(@target.model.operations)
    assert(@target.model.operation_open?, 'forget_gesture must not close the operation itself')
  end

  # ------------------------------------------------------------ transaction

  def test_transaction_commits_on_a_truthy_result
    model = Sketchup::Model.new
    assert_equal('done', Applier.transaction(model, 'Reset') { 'done' })
    assert_equal(:committed, model.operations.first[:state])
  end

  def test_transaction_aborts_on_a_falsy_result
    model = Sketchup::Model.new
    refute(Applier.transaction(model, 'Reset') { false })
    assert_equal(:aborted, model.operations.first[:state])
  end

  def test_transaction_aborts_and_re_raises
    model = Sketchup::Model.new
    assert_raises(RuntimeError) { Applier.transaction(model, 'Reset') { raise 'boom' } }
    assert_equal(:aborted, model.operations.first[:state])
    refute(Applier.busy?, 'the open marker leaked after a raising transaction')
  end

  # ------------------------------------------------------------- baselines

  def test_the_baseline_is_the_matrix_from_before_the_first_gesture
    Applier.begin_gesture(@target, 'Scale')
    Applier.update_gesture(@target, plan([2.0, 1.0, 1.0]))
    Applier.end_gesture

    stored = Baseline.read(@target.entity)
    refute_nil(stored)
    assert_equal(@t0.to_a, stored.to_a)
  end

  def test_first_write_wins_across_several_gestures
    2.times do |i|
      Applier.begin_gesture(@target, "Scale #{i}")
      Applier.update_gesture(@target, plan([2.0, 1.0, 1.0]))
      Applier.end_gesture
    end
    assert_equal(@t0.to_a, Baseline.read(@target.entity).to_a)
  end

  # THE Reset proof: scale twice, reset once, and the matrix is element-wise
  # the one from before the first drag.
  def test_scale_twice_then_reset_restores_the_original_matrix
    2.times do
      Applier.begin_gesture(@target, 'Scale')
      Applier.update_gesture(@target, plan([1.5, 1.5, 1.5]))
      Applier.end_gesture
    end
    refute_equal(@t0.to_a, @target.entity.transformation.to_a)

    restored = Baseline.read(@target.entity)
    Applier.transaction(@target.model, 'HtuScalePlusPlus Reset') do
      @target.entity.transformation = restored
      true
    end
    assert_equal(@t0.to_a, @target.entity.transformation.to_a)
  end

  def test_forget_removes_the_baseline_and_the_memo
    Applier.begin_gesture(@target, 'Scale')
    Applier.end_gesture
    assert(Baseline.exist?(@target.entity))
    Baseline.forget(@target.entity)
    refute(Baseline.exist?(@target.entity))
    assert_nil(Baseline.read(@target.entity))
  end

  def test_a_corrupt_stored_baseline_is_treated_as_absent
    @target.entity.set_attribute(Baseline::DICT, Baseline::KEY_TF, 'not a matrix')
    Baseline.clear_memo!
    refute(Baseline.exist?(@target.entity))
    assert_nil(Baseline.read(@target.entity))
  end

  # -------------------------------------------------------------- compose

  def test_compose_is_pure
    before = @target.entity.transformation.to_a
    Applier.compose(@target, plan([2.0, 2.0, 2.0]))
    assert_equal(before, @target.entity.transformation.to_a)
    refute(Applier.busy?)
    assert_empty(@target.model.operations)
  end

  def test_update_recomputes_from_t0_rather_than_accumulating
    Applier.begin_gesture(@target, 'Scale')
    Applier.update_gesture(@target, plan([2.0, 1.0, 1.0]))
    once = @target.entity.transformation.to_a
    5.times { Applier.update_gesture(@target, plan([2.0, 1.0, 1.0])) }
    assert_equal(once, @target.entity.transformation.to_a,
                 'repeated identical updates drifted — deltas are being accumulated')
    Applier.end_gesture
  end
end

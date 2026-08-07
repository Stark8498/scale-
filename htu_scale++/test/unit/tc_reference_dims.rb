# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Model::ReferenceDims — feature #12.
#
# The two things that can go wrong here are both quiet: measuring the WRONG
# neighbours (the whole model instead of the context, or the target itself), and
# measuring too many of them inside a draw callback. So every test is about the
# boundary of the scan rather than about the arithmetic, which Target already
# owns and tc_target already proves.
class TcReferenceDims < Minitest::Test
  ReferenceDims = HtuScalePlusPlus::Model::ReferenceDims
  Target = HtuScalePlusPlus::Model::Target
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Settings.reference_dims_enabled = true
  end

  # ------------------------------------------------------------- fixtures

  def group(name, size, at = [0, 0, 0])
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(*size))
    definition = Sketchup::ComponentDefinition.new("#{name}Def", bounds)
    g = Sketchup::Group.new(definition, Geom::Transformation.translation(at))
    g.name = name
    g
  end

  # A model whose active context holds the target plus `others`.
  def context(target_entity, others)
    model = Sketchup::Model.new
    entities = Sketchup::Entities.new([target_entity] + others)
    model.entities = entities
    model.selection = Sketchup::Selection.new([target_entity])
    holder = Sketchup::ComponentDefinition.new('Context')
    holder.entities = entities
    ([target_entity] + others).each { |e| e.parent = holder if e.respond_to?(:parent=) }
    [model, Target.new(target_entity, model)]
  end

  def rows_for(others)
    entity = group('Target', [10, 4, 2])
    _model, target = context(entity, others)
    ReferenceDims.rows(target)
  end

  # -------------------------------------------------------------- the scope

  def test_a_sibling_contributes_its_three_lengths
    rows = rows_for([group('Wall', [96, 3.5, 108])])
    assert_equal(3, rows.size)
    assert_equal([0, 1, 2], rows.map(&:axis))
    assert_in_delta(96.0, rows[0].inches)
    assert_in_delta(3.5, rows[1].inches)
    assert_in_delta(108.0, rows[2].inches)
    assert(rows.all? { |r| r.source_name == 'Wall' })
  end

  # Measuring yourself and then offering it as a size to match is a tool
  # telling the user their object is the same size as itself.
  def test_the_target_is_never_its_own_reference
    rows = rows_for([])
    assert_empty(rows)
  end

  def test_a_label_comes_with_every_row
    rows = rows_for([group('Wall', [96, 3.5, 108])])
    assert(rows.all? { |r| r.label.is_a?(String) && !r.label.empty? })
  end

  # Two siblings the same size are ONE reference. The list is a set of sizes to
  # match, and forty copies of a chair would otherwise bury every other number.
  def test_identical_siblings_collapse_to_one_row
    rows = rows_for(Array.new(5) { |i| group("Chair#{i}", [18, 18, 34]) })
    assert_equal(3, rows.size)
  end

  def test_a_non_instance_sibling_is_skipped
    rows = rows_for([Sketchup::Entity.new, group('Wall', [96, 3.5, 108])])
    assert_equal(3, rows.size)
  end

  # A definition that raises is a real thing — a broken proxy, a corrupt file.
  # One of them must not cost the user the other hundred.
  def test_one_unreadable_sibling_does_not_lose_the_rest
    broken = group('Broken', [1, 1, 1])
    def broken.definition
      raise 'this component is not available'
    end
    rows = rows_for([broken, group('Wall', [96, 3.5, 108])])
    assert_equal(3, rows.size)
    assert(rows.all? { |r| r.source_name == 'Wall' })
  end

  def test_a_zero_thickness_sibling_contributes_only_its_real_axes
    rows = rows_for([group('Panel', [48, 96, 0])])
    assert_equal(2, rows.size)
    assert_equal([0, 1], rows.map(&:axis))
  end

  # -------------------------------------------------------------- the limits

  def test_the_row_cap_is_enforced
    many = (0...400).map { |i| group("G#{i}", [i + 1, i + 2, i + 3]) }
    assert_operator(rows_for(many).size, :<=, Metrics::REF_DIM_CAP)
  end

  # A cap on the OUTPUT cannot protect a context with five thousand siblings,
  # because the cost is in the scanning. The budget can.
  def test_the_time_budget_stops_a_hopeless_scan
    slow = (0...80).map do |i|
      g = group("G#{i}", [i + 1, i + 2, i + 3])
      def g.definition
        sleep(0.004)
        super
      end
      g
    end
    started = HtuScalePlusPlus::Platform.now
    ReferenceDims.rows(build_target(slow))
    elapsed = HtuScalePlusPlus::Platform.now - started
    assert_operator(elapsed, :<, Metrics::REF_DIM_BUDGET_S * 4,
                    'the scan ran past its budget')
  end

  def build_target(others)
    entity = group('Target', [10, 4, 2])
    _model, target = context(entity, others)
    target
  end

  # ------------------------------------------------------------- the switch

  def test_switching_it_off_returns_nothing
    HtuScalePlusPlus::Settings.reference_dims_enabled = false
    assert_empty(rows_for([group('Wall', [96, 3.5, 108])]))
    refute(ReferenceDims.enabled?)
  end

  def test_no_target_is_not_an_error
    assert_empty(ReferenceDims.rows(nil))
  end

  # -------------------------------------------------------------- the values

  # Snap candidates throw the axis away: a 1200 mm sibling is a 1200 mm target
  # whether it measured 1200 across or 1200 up. The user is matching a SIZE.
  def test_values_are_unique_sorted_and_axis_free
    rows = rows_for([group('A', [10, 20, 30]), group('B', [30, 10, 5])])
    values = ReferenceDims.values(rows)
    assert_equal(values.sort, values)
    assert_equal(values.uniq, values)
    assert_equal([5.0, 10.0, 20.0, 30.0], values)
  end

  def test_values_of_nothing_is_nothing
    assert_empty(ReferenceDims.values([]))
    assert_empty(ReferenceDims.values(nil))
  end

  def test_two_lengths_inside_sketchups_own_tolerance_are_one_value
    rows = rows_for([group('A', [10, 1, 1]), group('B', [10.00001, 2, 2])])
    values = ReferenceDims.values(rows)
    assert_equal(1, values.count { |v| (v - 10.0).abs < 0.01 })
  end

  def test_describe_says_which_state_it_is_in
    rows = rows_for([group('W', [1, 2, 3])])
    assert_match(/no reference/, ReferenceDims.describe([]))
    assert_match(/3 reference dimensions/, ReferenceDims.describe(rows))
    HtuScalePlusPlus::Settings.reference_dims_enabled = false
    assert_match(/off/, ReferenceDims.describe(rows), 'switched off, so nothing is "nearby"')
  end

  # ------------------------------------------------- the marks on the shaft

  Ghosts = HtuScalePlusPlus::Render::Parts::ReferenceGhosts

  def dims_for(span_in, shaft_lp)
    [HtuScalePlusPlus::Render::Layout::DimPlacement.new(
      :axis => 0, :length_in => span_in, :label => 'x',
      :a_lp => [0.0, 0.0], :b_lp => [shaft_lp, 0.0],
      :ext_a_lp => [], :ext_b_lp => [], :mid_lp => [shaft_lp / 2, 0.0],
      :dir_lp => [1.0, 0.0], :flipped => false,
      :text_w => 10.0, :text_asc => 5.0, :text_desc => 2.0,
      :box_quad_lp => [], :hit_quad_lp => [], :active => false
    )]
  end

  # A ghost sits at the fraction of the shaft its length is of the current span,
  # so the mark is literally "where this would be that size".
  def test_a_ghost_lands_in_proportion_to_the_span
    marks = Ghosts.build(dims_for(100.0, 400.0), [25.0, 50.0])
    assert_equal(2, marks.size)
    assert_in_delta(100.0, marks[0].x, 0.001)
    assert_in_delta(200.0, marks[1].x, 0.001)
  end

  # Some headroom past the current size, because growing TOWARDS a bigger
  # sibling is the common case and the mark has to be visible before you reach
  # it. But not unboundedly: a mark off the end of the rule is noise.
  def test_a_ghost_past_the_end_of_the_rule_is_dropped
    marks = Ghosts.build(dims_for(100.0, 400.0), [50.0, 120.0, 500.0])
    assert_equal(2, marks.size)
  end

  def test_a_zero_or_negative_reference_is_dropped
    assert_empty(Ghosts.build(dims_for(100.0, 400.0), [0.0, -10.0]))
  end

  # A label that collides with its neighbour is worse than no label. On a
  # crowded shaft that means a few labels and many bare ticks.
  def test_a_crowded_shaft_labels_only_what_fits
    crowded = Ghosts.build(dims_for(100.0, 400.0), (1..40).map { |i| i * 2.0 })
    assert_operator(crowded.count(&:labelled), :<, crowded.size)
    spacious = Ghosts.build(dims_for(100.0, 400.0), [20.0, 80.0])
    assert_equal(2, spacious.count(&:labelled))
  end

  # Label thinning was the ONLY crowding rule, and it thins text while leaving
  # every tick. 40 references on a 400 LP shaft is a graduation every 10 LP at
  # best and a grey smear at worst — over the very measurement it annotates.
  def test_ghosts_closer_than_a_tick_apart_collapse_to_one
    marks = Ghosts.build(dims_for(100.0, 400.0), (1..200).map { |i| i * 0.1 })
    refute_empty(marks)
    marks.each_cons(2) do |a, b|
      gap = Math.sqrt(((b.x - a.x)**2) + ((b.y - a.y)**2))
      assert_operator(gap, :>=, Ghosts::MIN_GAP - 1.0e-6,
                      "two ghosts #{gap.round(2)} LP apart — that is one mark, drawn twice")
    end
  end

  # Thinning must not silently become a cap: a shaft with a handful of well
  # separated siblings still shows every one of them.
  def test_thinning_leaves_well_separated_ghosts_alone
    assert_equal(4, Ghosts.build(dims_for(100.0, 400.0), [10.0, 30.0, 60.0, 90.0]).size)
  end

  def test_nothing_to_mark_is_not_an_error
    assert_empty(Ghosts.build(nil, [10.0]))
    assert_empty(Ghosts.build(dims_for(100.0, 400.0), nil))
    assert_empty(Ghosts.build(dims_for(100.0, 400.0), []))
    assert_empty(Ghosts.build(dims_for(0.0, 400.0), [10.0]))
  end

  # Layer 30, UNDER the dimension lines: a ghost is a reference mark, and if it
  # ever overlaps the real dimension the real one must win.
  def test_the_ghosts_paint_under_the_dimensions
    assert_operator(Ghosts::Z, :<, HtuScalePlusPlus::Render::Parts::Dimensions::LINE_Z)
    assert_operator(Ghosts::Z, :>, HtuScalePlusPlus::Render::Parts::Handles::Z - 40)
  end

  # Every tick on every axis in ONE batched stroke — two calls, halo then
  # colour — however many marks there are. The labels cost two each on top,
  # which is why the spacing rule that limits them to what fits is a
  # performance decision as much as a legibility one.
  def test_the_ticks_are_batched_however_many_there_are
    view = FakeView.new
    canvas = HtuScalePlusPlus::Render::Canvas.new(view)
    view.reset_calls!
    assert(Ghosts.paint(canvas, Ghosts.build(dims_for(100.0, 400.0), (1..40).map { |i| i * 2.0 })))
    unlabelled = Ghosts.build(dims_for(100.0, 400.0), (1..40).map { |i| i * 2.0 })
                       .reject(&:labelled).size
    assert_operator(unlabelled, :>, 20, 'this fixture should have crowded most labels out')
    assert_equal(2 + (2 * (40 - unlabelled)), view.draws.size)
    assert(view.drawn_coordinates.all?(&:finite?))
  end

  def test_painting_is_finite_at_any_angle
    view = FakeView.new
    canvas = HtuScalePlusPlus::Render::Canvas.new(view)
    dims = dims_for(100.0, 400.0)
    dims.first.b_lp = [283.0, 283.0]
    view.reset_calls!
    Ghosts.paint(canvas, Ghosts.build(dims, [20.0, 80.0]))
    assert(view.drawn_coordinates.all?(&:finite?))
  end

  def test_painting_nothing_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(FakeView.new)
    refute(Ghosts.paint(canvas, []))
    refute(Ghosts.paint(canvas, nil))
  end
end

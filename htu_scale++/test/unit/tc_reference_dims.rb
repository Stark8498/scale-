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

  # ------------------------------------------- the marks that are gone (D104)

  # The ticks these rows used to be drawn as are gone. Asserted as an ABSENCE at
  # the level that matters: not "the file was deleted", but "nothing can produce
  # a mark, and no frame carries the numbers to a renderer". Written the same
  # way as the ruler's gate in tc_snapping, because it is the same deletion
  # twice — D102 took one ruler off the shaft and left this one on it.
  def test_there_are_no_ghost_marks_left_to_draw
    refute(HtuScalePlusPlus::Render::Parts.const_defined?(:ReferenceGhosts),
           'Parts::ReferenceGhosts is back')
    refute(HtuScalePlusPlus::Render::Layout.instance_methods.include?(:ghosts),
           'Layout#ghosts is back')
    refute_includes(HtuScalePlusPlus::Render::Layout::Input.members, :reference_values,
                    'a frame is carrying the numbers to a renderer again')
  end

  # AND THE MEASUREMENT SURVIVES THE MARKS, which is the whole reason only the
  # renderer went: the sizes still reach the snap, so a drag still stops on a
  # neighbour's size. The feature is now felt rather than seen.
  def test_the_sizes_still_reach_the_snap
    model, target = context(group('Target', [10, 4, 2]), [group('Wall', [96, 3.5, 108])])
    values = ReferenceDims.values(ReferenceDims.rows(target))
    assert_includes(values.map { |v| v.round(3) }, 96.0)

    HtuScalePlusPlus::Settings.snap_enabled = true
    HtuScalePlusPlus::Settings.snap_to_reference = true
    HtuScalePlusPlus::Settings.snap_increment = 10.0
    session = Struct.new(:model, :reference_values).new(model, values)
    assert_in_delta(96.0, HtuScalePlusPlus::Model::Snapping.apply(95.9, session),
                    1.0e-6, 'the drag no longer lands on a neighbour it can no longer see')
  end
end

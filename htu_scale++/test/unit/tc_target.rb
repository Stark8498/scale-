# frozen_string_literal: true

require_relative '../support/su_stub'

# The resolver is where v1's single-target decision is expressed, and where
# "nothing happened with no explanation" — the most common complaint about
# viewport tools — is prevented.
class TcTarget < Minitest::Test
  Target = HtuScalePlusPlus::Model::Target
  Resolver = HtuScalePlusPlus::Model::TargetResolver

  def setup
    HtuTest.reset!
    @model = Sketchup::Model.new
  end

  def definition(min = [0, 0, 0], max = [10, 4, 2], name = 'Widget')
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    Sketchup::ComponentDefinition.new(name, bounds)
  end

  def group(t0 = nil, defn = nil)
    Sketchup::Group.new(defn || definition, t0 || Geom::Transformation.new)
  end

  def select(*entities)
    @model.selection = Sketchup::Selection.new(entities)
  end

  # ------------------------------------------------------------- refusals

  def test_an_empty_selection_is_refused_with_a_reason
    select
    assert_nil(Resolver.from_selection(@model))
    assert_match(/select one group or component/i, Resolver.reason)
  end

  def test_two_entities_are_refused_because_v1_scales_one_at_a_time
    select(group, group)
    assert_nil(Resolver.from_selection(@model))
    assert_match(/exactly one/i, Resolver.reason)
  end

  def test_loose_geometry_is_refused
    select(Sketchup::Drawingelement.new(definition))
    assert_nil(Resolver.from_selection(@model))
    assert_match(/groups and components/i, Resolver.reason)
  end

  def test_a_locked_entity_is_refused_with_the_fix_in_the_message
    locked = group
    locked.locked = true
    select(locked)
    assert_nil(Resolver.from_selection(@model))
    assert_match(/unlock/i, Resolver.reason)
  end

  # An empty group has no box: nothing to draw, nothing to grab, no length to
  # type into. Refusing here means no downstream part has to guard a zero span.
  def test_an_empty_definition_is_refused
    select(group(nil, definition([0, 0, 0], [0, 0, 0], 'Empty')))
    assert_nil(Resolver.from_selection(@model))
    assert_match(/empty/i, Resolver.reason)
  end

  # Zero THICKNESS is not the same as empty: a panel is a legitimate target,
  # and it is precisely the geometry the displaced-handle feature exists for.
  def test_a_zero_thickness_panel_is_accepted
    select(group(nil, definition([0, 0, 0], [48, 96, 0], 'Panel')))
    target = Resolver.from_selection(@model)
    refute_nil(target)
    assert_nil(Resolver.reason)
    assert_equal([48.0, 96.0, 0.0], target.box.spans_def)
  end

  def test_a_component_instance_is_accepted
    select(Sketchup::ComponentInstance.new(definition, Geom::Transformation.new))
    refute_nil(Resolver.from_selection(@model))
  end

  def test_the_reason_is_cleared_on_success
    select
    Resolver.from_selection(@model)
    refute_nil(Resolver.reason)
    select(group)
    Resolver.from_selection(@model)
    assert_nil(Resolver.reason)
  end

  # --------------------------------------------------------------- target

  def test_the_entity_id_is_cached_at_acquisition
    entity = group
    target = Target.new(entity, @model)
    assert_equal(entity.entityID, target.entity_id)
    # onElementRemoved yields only an id, and by then the entity is gone.
    entity.deleted = true
    refute(target.valid?)
    assert_equal(entity.entityID, target.entity_id)
  end

  def test_t0_is_a_snapshot_and_refresh_takes_a_new_one
    entity = group(Geom::Transformation.translation([1, 0, 0]))
    target = Target.new(entity, @model)
    assert_equal(entity.transformation.to_a, target.t0.to_a)

    entity.transformation = Geom::Transformation.translation([9, 0, 0])
    refute_equal(entity.transformation.to_a, target.t0.to_a)
    target.refresh_t0!
    assert_equal(entity.transformation.to_a, target.t0.to_a)
  end

  def test_to_world_composes_the_edit_transform
    @model.edit_transform = Geom::Transformation.translation([100, 0, 0])
    entity = group(Geom::Transformation.translation([5, 0, 0]))
    target = Target.new(entity, @model)
    origin = Geom::Point3d.new(0, 0, 0).transform(target.to_world)
    assert_in_delta(105.0, origin.x)
  end

  def test_refresh_edit_tf_picks_up_an_opened_group
    entity = group
    target = Target.new(entity, @model)
    assert_in_delta(0.0, Geom::Point3d.new(0, 0, 0).transform(target.to_world).x)

    @model.edit_transform = Geom::Transformation.translation([40, 0, 0])
    target.refresh_edit_tf!
    assert_in_delta(40.0, Geom::Point3d.new(0, 0, 0).transform(target.to_world).x)
  end

  def test_lengths_multiply_the_definition_span_by_the_axis_scale
    entity = group(Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0), 3.0, 1.0, 0.5))
    target = Target.new(entity, @model)
    assert_in_delta(30.0, target.length(0))
    assert_in_delta(4.0, target.length(1))
    assert_in_delta(1.0, target.length(2))
    assert_equal(3, target.axis_lens.size)
  end

  # Two families of length, and feeding either one the other's matrix is a bug
  # that looks like the tool lagging by exactly one frame.
  #
  #   #length      reads the PRE-GESTURE matrix, so the solver's sensitivity
  #                does not drift as the object it is scaling changes shape.
  #   #live_length reads the CURRENT one, so the dimension label shows what the
  #                object measures right now.
  def test_length_is_frozen_at_the_snapshot_while_live_length_follows
    entity = group
    target = Target.new(entity, @model)
    assert_in_delta(10.0, target.length(0))
    assert_in_delta(10.0, target.live_length(0))

    entity.transformation = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                         4.0, 1.0, 1.0)
    assert_in_delta(10.0, target.length(0), 1.0e-6,
                    'the solver must not see the drag it is driving')
    assert_in_delta(40.0, target.live_length(0), 1.0e-6, 'the label must')
    assert_equal(3, target.live_lengths.size)
  end

  def test_refresh_t0_moves_the_frozen_lengths_forward
    entity = group
    target = Target.new(entity, @model)
    entity.transformation = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                         4.0, 1.0, 1.0)
    target.refresh_t0!
    assert_in_delta(40.0, target.length(0))
  end

  # SketchUp parks a UNIFORM scale in element 15 rather than on the diagonal:
  # Transformation.scaling(2) yields axes of length 1 and a[15] == 0.5. Omit the
  # division and every uniformly scaled instance reports the wrong length.
  def test_a_uniform_scale_parked_in_element_15_is_divided_out
    entity = group(Geom::Transformation.scaling(2.0))
    target = Target.new(entity, @model)
    assert_in_delta(20.0, target.length(0))
    assert_in_delta(20.0, target.live_length(0))
  end

  def test_xform_key_changes_only_when_the_matrix_does
    entity = group
    target = Target.new(entity, @model)
    key = target.xform_key
    assert_equal(key, target.xform_key)
    entity.transformation = Geom::Transformation.translation([0, 0, 1])
    refute_equal(key, target.xform_key)
  end

  def test_name_falls_back_to_the_definition
    entity = group(nil, definition([0, 0, 0], [1, 1, 1], 'Cabinet'))
    assert_equal('Cabinet', Target.new(entity, @model).name)
    entity.name = 'Left cabinet'
    assert_equal('Left cabinet', Target.new(entity, @model).name)
  end

  def test_dynamic_components_are_detected_but_not_refused
    entity = group
    refute(Target.new(entity, @model).dynamic?)
    entity.set_attribute('dynamic_attributes', 'lenx', 10)
    assert(Target.new(entity, @model).dynamic?)
    select(entity)
    refute_nil(Resolver.from_selection(@model), 'a dynamic component must still be scalable')
  end
end

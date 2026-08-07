# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Feature #5 end to end, plus the tooltip that is the only thing telling anyone
# the feature exists.
class TcVcb < Minitest::Test
  Vcb = HtuScalePlusPlus::Interact::Vcb
  Tooltip = HtuScalePlusPlus::Render::Parts::Tooltip
  ScaleTool = HtuScalePlusPlus::Interact::ScaleTool
  Settings = HtuScalePlusPlus::Settings
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    HtuScalePlusPlus::Render::Repaint.reset!
    @view = FakeView.new.axonometric!
    @model = Sketchup::Model.new
    @model.active_view = @view
    @session = HtuScalePlusPlus::Session.new(@model)
    @tool = ScaleTool.new(@session)
  end

  def select_group(min: [0, 0, 0], max: [10, 4, 2])
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(*min), Geom::Point3d.new(*max))
    definition = Sketchup::ComponentDefinition.new('Cabinet', bounds)
    group = Sketchup::Group.new(definition, Geom::Transformation.new)
    @model.selection = Sketchup::Selection.new([group])
    group
  end

  def arm!
    HtuScalePlusPlus::Settings.handle_set = 'corners'
    @model.select_tool(@tool)
    @tool.draw(@view)
  end

  def out(point)
    HtuScalePlusPlus::Px.out_xy(point[0], point[1])
  end

  def label_at(axis)
    @session.layout.dims.find { |d| d.axis == axis }
  end

  def click_label(axis)
    d = label_at(axis)
    @tool.onMouseMove(0, *out(d.mid_lp), @view)
    @tool.onLButtonDown(0, *out(d.mid_lp), @view)
    d
  end

  def spans(group)
    matrix = group.transformation.to_a
    w = matrix[15].abs < 1.0e-12 ? 1.0 : matrix[15]
    [0, 1, 2].map do |i|
      base = i * 4
      Math.sqrt((matrix[base]**2) + (matrix[base + 1]**2) + (matrix[base + 2]**2)) / w
    end
  end

  # ------------------------------------------------------------- the parsing

  # THE distinction. "2" is two inches with a dimension armed and twice-as-big
  # mid-drag, and no amount of inspecting the string can tell them apart.
  def test_one_value_sets_the_armed_axis_only
    assert_equal([nil, 12.0, nil], Vcb.lengths_from('12', 1))
  end

  def test_three_values_set_all_three_axes
    assert_equal([1.0, 2.0, 3.0], Vcb.lengths_from('1;2;3', 0))
  end

  def test_two_values_are_refused_rather_than_half_applied
    assert_nil(Vcb.lengths_from('1;2', 0))
  end

  def test_garbage_is_refused
    assert_nil(Vcb.lengths_from('wide', 0))
  end

  def test_a_factor_multiplies_only_the_axes_the_handle_drives
    target = HtuScalePlusPlus::Model::Target.new(select_group, @model)
    assert_equal([20.0, nil, nil], Vcb.lengths_from_factor('2', target, [0]))
    assert_equal([20.0, 8.0, 4.0], Vcb.lengths_from_factor('2', target, [0, 1, 2]))
  end

  # Against the PRE-GESTURE size. Multiplying the dragged size would make the
  # answer depend on how far the mouse happened to have travelled.
  def test_a_factor_ignores_how_far_the_drag_had_got
    group = select_group
    target = HtuScalePlusPlus::Model::Target.new(group, @model)
    group.transformation = Geom::Transformation.scaling(Geom::Point3d.new(0, 0, 0),
                                                        1.7, 1.7, 1.7)
    assert_equal([20.0, nil, nil], Vcb.lengths_from_factor('2', target, [0]))
  end

  def test_a_factor_refuses_units_and_zero
    target = HtuScalePlusPlus::Model::Target.new(select_group, @model)
    assert_nil(Vcb.lengths_from_factor('2mm', target, [0]))
    assert_nil(Vcb.lengths_from_factor('0', target, [0]))
  end

  def test_blank_is_not_an_error
    assert(Vcb.blank?(nil))
    assert(Vcb.blank?('   '))
    refute(Vcb.blank?('12'))
  end

  # --------------------------------------------------------------- the arming

  def test_arming_fills_the_measurement_box_with_the_current_length
    select_group
    arm!
    click_label(1)
    assert_equal(1, @session.active_dim)
    assert_equal('Y length', Sketchup.vcb_label)
    assert_equal(HtuScalePlusPlus::Units.format(4.0), Sketchup.vcb_value)
    assert_match(/press Enter/, Sketchup.status_text)
  end

  def test_the_armed_label_is_flagged_active
    select_group
    arm!
    click_label(2)
    @tool.draw(@view)
    active = @session.layout.dims.select(&:active)
    assert_equal([2], active.map(&:axis))
  end

  def test_return_advances_to_the_next_axis_and_wraps
    select_group
    arm!
    click_label(1)
    @tool.onReturn(@view)
    assert_equal(2, @session.active_dim)
    assert_equal('Z length', Sketchup.vcb_label)
    @tool.onReturn(@view)
    assert_equal(0, @session.active_dim)
  end

  def test_escape_clears_the_arming_before_it_pops_the_tool
    select_group
    arm!
    click_label(0)
    @tool.onCancel(0, @view)
    assert_nil(@session.active_dim)
    assert_equal('', Sketchup.vcb_label)
    refute_nil(@model.active_tool, 'the first Escape must not eject the user')
  end

  def test_clicking_empty_space_disarms
    select_group
    arm!
    click_label(0)
    @tool.onLButtonDown(0, 5, 5, @view)
    assert_nil(@session.active_dim)
  end

  # --------------------------------------------------------------- the typing

  def test_typing_a_length_resizes_that_axis_in_one_operation
    group = select_group
    arm!
    click_label(0)
    @tool.onUserText('30', @view)
    assert_in_delta(3.0, spans(group)[0], 1.0e-9)
    assert_in_delta(1.0, spans(group)[1], 1.0e-9, 'the other axes must not move')
    assert_equal(1, @model.operations.size)
  end

  def test_typing_three_lengths_sets_all_three
    group = select_group
    arm!
    click_label(0)
    @tool.onUserText('20;8;4', @view)
    x, y, z = spans(group)
    assert_in_delta(2.0, x, 1.0e-9)
    assert_in_delta(2.0, y, 1.0e-9)
    assert_in_delta(2.0, z, 1.0e-9)
  end

  # Risk #10 from the third entry point. A resize with no baseline makes Reset
  # a permanent no-op for that object.
  def test_typing_records_a_baseline_first
    group = select_group
    original = group.transformation.to_a.dup
    arm!
    click_label(0)
    @tool.onUserText('30', @view)
    stored = HtuScalePlusPlus::Model::Baseline.read(group)
    refute_nil(stored)
    original.each_with_index { |v, i| assert_in_delta(v, stored.to_a[i], 1.0e-9) }
  end

  def test_nonsense_beeps_and_says_why_rather_than_resizing
    group = select_group
    arm!
    click_label(0)
    @tool.onUserText('wide', @view)
    assert_in_delta(1.0, spans(group)[0], 1.0e-9)
    assert_equal(1, UI.beeps)
    assert_match(/is not a length/, Sketchup.status_text)
  end

  def test_typing_nothing_does_nothing
    group = select_group
    arm!
    click_label(0)
    @tool.onUserText('  ', @view)
    assert_in_delta(1.0, spans(group)[0], 1.0e-9)
    assert_empty(@model.operations)
  end

  # Mid-drag the text is a FACTOR, following SketchUp's own Scale tool.
  def test_typing_mid_drag_is_a_scale_factor
    group = select_group
    arm!
    handle = @session.layout.handles.find { |h| h.id == :c0 }
    @tool.onLButtonDown(0, *out(handle.draw_lp), @view)
    @tool.onMouseMove(0, *out([handle.draw_lp[0] + 20.0, handle.draw_lp[1]]), @view)
    @tool.onUserText('2', @view)
    # A corner handle in 'free' scales uniformly, so all three doubled.
    spans(group).each { |s| assert_in_delta(2.0, s, 1.0e-6) }
  end

  # The typed factor REPLACES the drag rather than compounding with it, so the
  # drag is aborted and the user ends with ONE undo entry — not "roughly this"
  # followed by "no, exactly that".
  def test_typing_mid_drag_aborts_the_drag_and_leaves_one_undo_entry
    select_group
    arm!
    handle = @session.layout.handles.find { |h| h.id == :c0 }
    @tool.onLButtonDown(0, *out(handle.draw_lp), @view)
    @tool.onMouseMove(0, *out([handle.draw_lp[0] + 20.0, handle.draw_lp[1]]), @view)
    @tool.onUserText('2', @view)
    refute(HtuScalePlusPlus::Model::Applier.busy?)
    assert_equal(%i[aborted committed], @model.operations.map { |o| o[:state] })
  end

  def test_deactivating_empties_the_measurement_box
    select_group
    arm!
    click_label(0)
    @tool.deactivate(@view)
    assert_equal('', Sketchup.vcb_label)
    assert_equal('', Sketchup.vcb_value)
  end

  # -------------------------------------------------------------- the tooltip

  # D55: the tooltip earns its keep on dimension labels and nowhere else. That
  # a label can be typed into is completely invisible otherwise — it looks like
  # an annotation, not a field.
  def test_a_handle_gets_no_tooltip
    select_group
    arm!
    handle = @session.layout.handles.first
    entry = @session.layout.registry.hit(handle.draw_lp[0], handle.draw_lp[1])
    assert_nil(Tooltip.build(entry, [100.0, 100.0], [1600.0, 900.0]))
  end

  def test_a_dimension_label_gets_a_tooltip_naming_the_axis_and_the_length
    select_group
    arm!
    d = label_at(0)
    entry = @session.layout.registry.hit(d.mid_lp[0], d.mid_lp[1])
    tip = Tooltip.build(entry, [100.0, 100.0], [1600.0, 900.0])
    refute_nil(tip)
    assert_match(/\Ax /, tip[:text], 'sanitised, so lower case')
    assert_match(/click to type/, tip[:text])
    assert_operator(tip[:w], :>, 0.0)
  end

  def test_the_tooltip_never_leaves_the_viewport
    select_group
    arm!
    d = label_at(0)
    entry = @session.layout.registry.hit(d.mid_lp[0], d.mid_lp[1])
    tip = Tooltip.build(entry, [1595.0, 895.0], [1600.0, 900.0])
    assert_operator(tip[:x] + tip[:w], :<=, 1600.0)
    assert_operator(tip[:y] + tip[:h], :<=, 900.0)
    assert_operator(tip[:y], :<, 895.0, 'it flips ABOVE the cursor, not under it')
  end

  def test_the_tooltip_is_three_calls_and_finite
    select_group
    arm!
    d = label_at(0)
    entry = @session.layout.registry.hit(d.mid_lp[0], d.mid_lp[1])
    tip = Tooltip.build(entry, [100.0, 100.0], [1600.0, 900.0])
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Tooltip.paint(canvas, tip)
    # Plate, outline, and from M6 one batched glyph fill. NOT four: the tooltip
    # passes halo: false, which was inert until M6 and now saves a whole pass —
    # white text on an opaque dark plate has nothing to be haloed against.
    assert_equal(3, @view.draws.size, 'plate, outline, caption fill')
    assert_empty(@view.texts, 'the caption is tessellated, not draw_text')
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  # The caption is the longest string the extension draws, and it is the one
  # place a per-glyph draw call would show up as a stall.
  def test_a_long_caption_costs_no_more_calls_than_a_short_one
    select_group
    arm!
    d = label_at(0)
    entry = @session.layout.registry.hit(d.mid_lp[0], d.mid_lp[1])
    tip = Tooltip.build(entry, [100.0, 100.0], [1600.0, 900.0])
    assert_operator(tip[:text].length, :>, 12, 'this test needs a real caption')
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    @view.reset_calls!
    Tooltip.paint(canvas, tip.merge(:text => 'X'))
    short = @view.draws.size
    @view.reset_calls!
    Tooltip.paint(canvas, tip)
    assert_equal(short, @view.draws.size)
  end

  def test_painting_no_tooltip_is_not_an_error
    canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
    refute(Tooltip.paint(canvas, nil))
    assert_empty(@view.draws)
  end

  # ---------------------------------------------------------------- the dwell

  def test_the_tooltip_waits_for_the_dwell
    select_group
    arm!
    d = label_at(0)
    @tool.onMouseMove(0, *out(d.mid_lp), @view)
    @tool.draw(@view)
    assert_nil(@session.layout.tooltip, 'it must not appear the instant the cursor arrives')
    refute(@session.tooltip_due?)
  end

  def test_the_dwell_timer_fires_once_and_the_tooltip_appears
    select_group
    arm!
    d = label_at(0)
    @tool.onMouseMove(0, *out(d.mid_lp), @view)
    assert_equal(1, UI.timers.size, 'one non-repeating timer per hover change')

    # Pretend the dwell elapsed, then let the timer do what it does: invalidate.
    @session.instance_variable_set(:@tooltip_deadline, HtuScalePlusPlus::Render::Perf.now - 1.0)
    UI.fire_timer(UI.timers.keys.first)
    @tool.draw(@view)
    refute_nil(@session.layout.tooltip)
  end

  # Leaving them to pile up would fire a repaint per hover for the rest of the
  # session, and view.invalidate has no HUD-only path.
  def test_moving_between_widgets_leaves_exactly_one_timer
    select_group
    arm!
    @tool.onMouseMove(0, *out(label_at(0).mid_lp), @view)
    @tool.onMouseMove(0, *out(label_at(1).mid_lp), @view)
    @tool.onMouseMove(0, *out(label_at(2).mid_lp), @view)
    assert_equal(1, UI.timers.size)
  end

  def test_moving_off_everything_cancels_the_dwell
    select_group
    arm!
    @tool.onMouseMove(0, *out(label_at(0).mid_lp), @view)
    @tool.onMouseMove(0, 5, 5, @view)
    assert_empty(UI.timers)
    refute(@session.tooltip_due?)
  end

  def test_the_setting_switches_the_whole_thing_off
    Settings.tooltips_visible = false
    select_group
    arm!
    d = label_at(0)
    @tool.onMouseMove(0, *out(d.mid_lp), @view)
    assert_empty(UI.timers, 'no timer at all when the user does not want tooltips')
    @session.instance_variable_set(:@tooltip_deadline, HtuScalePlusPlus::Render::Perf.now - 1.0)
    refute(@session.tooltip_due?)
  end

  # Moving WITHIN the same label must not restart the clock — the dwell is
  # "how long you have been on this thing", not "how long since you last moved".
  def test_moving_within_one_label_does_not_restart_the_dwell
    select_group
    arm!
    d = label_at(0)
    @tool.onMouseMove(0, *out(d.mid_lp), @view)
    deadline = @session.tooltip_deadline
    @tool.onMouseMove(0, *out([d.mid_lp[0] + 1.0, d.mid_lp[1]]), @view)
    assert_equal(deadline, @session.tooltip_deadline)
  end
end

# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — the Tool protocol, against the real tool stack.
#
# Tier 1 drives `ScaleTool` by calling its callbacks directly, which proves the
# state machine but assumes SketchUp calls them the way we think. Three of those
# assumptions are load-bearing and none is checkable from MRI:
#
#   * `onCancel(0)` only arrives if `onKeyDown` returned false. Return true by
#     accident and Escape stops working — with no error and no log line.
#   * `suspend` really does fire on orbit/pan, and `resume` after. The whole
#     tri-state frame ownership (§6.1) rests on it; get it wrong and the HUD
#     either vanishes during orbit or gets drawn twice.
#   * `flags` is never consulted for button state, because it is 1 on Windows
#     and 2 on macOS for the same left-drag.
#
# `Sketchup.active_model.select_tool` is what makes this Tier 2: it runs the
# real tool stack, including the push/pop that fires suspend and resume.
class TC_Tool_Lifecycle < TestUp::TestCase

  # Minitest randomises method order by DEFAULT. The takeover probes at the
  # bottom of this file arm on one call and report on another, so `zz` sorting
  # last has to be guaranteed, not assumed.
  def self.test_order
    :alpha
  end

  def setup
    @model = Sketchup.active_model
    @model.start_operation('TC_Tool_Lifecycle', true)
    @group = @model.entities.add_group
    @group.entities.add_face([0, 0, 0], [10, 0, 0], [10, 10, 0], [0, 10, 0]).pushpull(4)
    @model.selection.clear
    @model.selection.add(@group)

    @session = HtuScalePlusPlus::App::Session.for(@model)
    @tool = HtuScalePlusPlus::Interact::ScaleTool.new(@session)
  end

  def teardown
    @model.select_tool(nil)
    @model.abort_operation
    HtuScalePlusPlus::Model::Applier.forget_all!
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  # ---------------------------------------------------------------- activate
  def test_select_tool_activates_and_finds_the_selection
    @model.select_tool(@tool)

    assert_equal(:active, @session.tool_state)
    assert(@session.target?, 'the tool activated but resolved no target from the selection')
    assert_same(@group, @session.target.entity)
  end

  def test_deactivate_returns_the_session_to_none
    @model.select_tool(@tool)
    @model.select_tool(nil)

    assert_equal(:none, @session.tool_state)
  end

  # ------------------------------------------------------- suspend / resume
  # Pushing a tool onto the stack is what a middle-mouse orbit does internally —
  # the current tool is suspended, not deactivated, and popped back afterwards.
  # (Choosing Orbit from the toolbar REPLACES the tool instead, which is the
  # deactivate path and is covered above. They are different callbacks and only
  # this one exercises suspend.)
  #
  # If suspend does not fire, `tool_state` stays `:active`, so the overlay keeps
  # returning early while the suspended tool receives no `draw` either — a HUD
  # that vanishes the moment you orbit, which is exactly when the user is judging
  # the scale they just applied.
  def test_push_pop_suspends_and_resumes
    @model.select_tool(@tool)
    assert_equal(:active, @session.tool_state)

    passenger = Object.new
    def passenger.activate; end
    @model.tools.push_tool(passenger)

    assert_equal(:suspended, @session.tool_state,
                 'suspend did not fire when a tool was pushed on top — §6.1 frame ' \
                 'ownership is broken and the passive overlay will not take over')

    @model.tools.pop_tool

    assert_equal(:active, @session.tool_state, 'resume did not restore the active state')
    assert(@session.target?, 'resume did not re-resolve the target')
  end

  # `suspend` commits any open gesture, because another extension's
  # `start_operation` would implicitly commit ours and leave us holding a handle
  # to an operation that is no longer open.
  def test_suspend_closes_an_open_gesture
    @model.select_tool(@tool)
    target = @session.target
    HtuScalePlusPlus::Model::Applier.begin_gesture(target, 'TC suspend')
    assert(HtuScalePlusPlus::Model::Applier.in_gesture?, 'setup failed — no gesture is open')

    @tool.suspend(@model.active_view)

    refute(HtuScalePlusPlus::Model::Applier.in_gesture?,
           'suspend left an operation open — the next extension to call ' \
           'start_operation will commit it for us')
  end

  # ---------------------------------------------------------------- onCancel
  # The contract is a return value, and it is the kind of thing a later "clean
  # up the boolean returns" pass silently inverts.
  def test_onKeyDown_returns_false_so_onCancel_can_fire
    @model.select_tool(@tool)

    refute(@tool.onKeyDown(27, 1, 0, @model.active_view),
           'onKeyDown returned truthy — this suppresses onCancel(0) and Escape ' \
           'stops working, with no error anywhere')
    refute(@tool.onKeyUp(27, 1, 0, @model.active_view))
  end

  # reason 2 is an EXTERNAL undo: the operation is already rolled back and
  # closed, so aborting it again raises. This is the path Ctrl+Z takes while our
  # tool is active.
  def test_external_undo_does_not_raise
    @model.select_tool(@tool)
    target = @session.target
    HtuScalePlusPlus::Model::Applier.begin_gesture(target, 'TC external undo')

    @tool.onCancel(2, @model.active_view)

    refute(HtuScalePlusPlus::Model::Applier.in_gesture?)
  end

  def test_escape_cancels_without_raising
    @model.select_tool(@tool)
    HtuScalePlusPlus::Model::Applier.begin_gesture(@session.target, 'TC escape')

    @tool.onCancel(0, @model.active_view)

    refute(HtuScalePlusPlus::Model::Applier.in_gesture?)
  end

  # ------------------------------------------------------------------ flags
  # A left-drag reports flags=1 on Windows and flags=2 on macOS. Anything that
  # reads button state out of the bitmask works on the developer's machine and
  # fails on the other platform. `button_down?` is the single authority.
  def test_button_state_comes_from_our_own_flag_not_from_the_bitmask
    @model.select_tool(@tool)
    view = @model.active_view

    refute(@tool.button_down?)
    # Deliberately pass a bitmask that CLAIMS a button is down.
    @tool.onMouseMove(1 | 2, 100, 100, view)
    refute(@tool.button_down?,
           'button_down? believed the flags bitmask — that value differs by platform')

    @tool.onLButtonDown(0, 100, 100, view)
    assert(@tool.button_down?, 'a real button-down was not recorded')

    @tool.onLButtonUp(0, 100, 100, view)
    refute(@tool.button_down?)
  end

  # ------------------------------------------------------------------- VCB
  def test_vcb_is_enabled_and_accepts_text_without_raising
    @model.select_tool(@tool)

    assert(@tool.enableVCB?)
    @tool.onUserText('40', @model.active_view)
  end

  # -------------------------------------------------------- draw / getExtents
  # `getExtents` must never return an empty box: SketchUp uses it to set the
  # clipping planes, and an empty one on a large model produces new clipping the
  # user will blame on us.
  def test_getExtents_is_never_empty
    @model.select_tool(@tool)
    box = @tool.getExtents

    assert_kind_of(Geom::BoundingBox, box)
    refute(box.empty?, 'getExtents returned an empty box — expect z-fighting reports')
  end

  def test_draw_does_not_raise_and_does_not_trip_the_breaker
    @model.select_tool(@tool)
    @session.breaker.reset!

    @tool.draw(@model.active_view)

    refute(@session.degraded?,
           "the breaker tripped during a plain draw: #{@session.diagnostics.inspect}")
  end

  # ---------------------------------------------------------- takeover (D74)
  #
  # THE ENTRY POINT. Pressing Scale is how the user reaches every other feature
  # in the extension, and the whole chain is invisible to Tier 1: whether
  # `send_action('selectScaleTool:')` reaches the native tool at all, whether
  # `ToolsObserver#onActiveToolChanged` fires for it, and — the one that
  # actually decides it — WHAT STRING SketchUp reports the native scale tool
  # under. Tier 1 asserts against `Observers::Tools::NATIVE_SCALE` and would
  # keep passing forever if that constant were wrong.
  #
  # THESE ARE PROBES, NOT TESTS, and the distinction is D72's. The swap runs on
  # a zero-delay timer, and a timer cannot fire while a test method is holding
  # the main thread — so nothing below can assert its own answer. Each one arms
  # and returns; test_zz_report_takeover prints what came back, from inside a
  # timer of its own, which is the first moment the earlier ones have run.
  #
  # A probe is weaker than a test and is labelled as such. Read the report.
  @@takeover = [] # rubocop:disable Style/ClassVars

  def test_the_native_scale_tool_reports_the_name_we_match
    HtuScalePlusPlus::App::ModelBinding.attach(@model)
    observed = nil
    watcher = Class.new(Sketchup::ToolsObserver) do
      define_method(:onActiveToolChanged) do |_tools, name, *_rest|
        observed = name
      end
    end.new
    @model.tools.add_observer(watcher)

    Sketchup.send_action('selectScaleTool:')
    UI.start_timer(0.3, false) do
      @model.tools.remove_observer(watcher)
      @@takeover << if observed.nil?
                      'FAIL: no onActiveToolChanged fired for the native Scale tool'
                    elsif observed.to_s == HtuScalePlusPlus::App::Observers::Tools::NATIVE_SCALE
                      "ok: native scale reports as #{observed.inspect}"
                    else
                      "FAIL: native scale reports as #{observed.inspect}, we match " \
                      "#{HtuScalePlusPlus::App::Observers::Tools::NATIVE_SCALE.inspect} — " \
                      'fix Observers::Tools::NATIVE_SCALE'
                    end
      @model.select_tool(nil)
    end
  end

  def test_pressing_scale_hands_the_model_to_our_tool
    HtuScalePlusPlus::App::ModelBinding.attach(@model)
    HtuScalePlusPlus::Settings.replace_native_scale_tool = true

    Sketchup.send_action('selectScaleTool:')
    UI.start_timer(0.3, false) do
      tool_now = @model.tools.active_tool_name
      @@takeover << if @session.tool_state == :active
                      "ok: Scale opened our tool (#{tool_now})"
                    else
                      "FAIL: Scale left #{tool_now} active, tool_state=" \
                      "#{@session.tool_state.inspect}"
                    end
      @model.select_tool(nil)
    end
  end

  # The rule that keeps the takeover honest: the native tool scales loose
  # geometry and multi-selections, which we refuse. Taking the button for those
  # would REMOVE a capability the user already had.
  def test_loose_geometry_keeps_the_native_scale_tool
    HtuScalePlusPlus::App::ModelBinding.attach(@model)
    HtuScalePlusPlus::Settings.replace_native_scale_tool = true
    @model.selection.clear
    @model.selection.add(@model.entities.add_face([0, 0, 20], [8, 0, 20],
                                                  [8, 8, 20], [0, 8, 20]))

    Sketchup.send_action('selectScaleTool:')
    UI.start_timer(0.3, false) do
      @@takeover << if @session.tool_state == :active
                      'FAIL: we hijacked Scale for loose geometry we cannot scale'
                    else
                      "ok: loose geometry kept #{@model.tools.active_tool_name}"
                    end
      @model.select_tool(nil)
    end
  end

  # Runs last, and `test_order` above makes that a fact rather than a hope. The
  # report itself is deferred again: the probes' own 0.3 s timers have not run
  # when this method body executes, because this method IS the main thread.
  def test_zz_report_takeover
    UI.start_timer(1.0, false) do
      lines = @@takeover
      @@takeover = [] # rubocop:disable Style/ClassVars
      puts "\n=== D74 takeover — paste into docs/qa/manual-checklist.md §6 ===\n" \
           "#{lines.empty? ? '  NOTHING CAME BACK — no timer fired at all' : lines.map { |l| "  #{l}" }.join("\n")}\n" \
           "expected: three lines, all beginning 'ok'. Any 'FAIL' is a real defect;\n" \
           "a wrong tool name is a one-line fix to Observers::Tools::NATIVE_SCALE.\n"
    end

    assert(true, 'report scheduled')
  end

end

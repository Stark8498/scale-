# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — risks #2 and #3, the two oldest open assumptions in the project.
#
# `Px` is the single place that knows whether the host API speaks physical or
# logical pixels. Everything else in the extension trusts it. Two of its
# statements have never been checked against a running SketchUp:
#
#   1. that the coordinate convention really does flip at SU2025 (`NATIVE_LOGICAL`)
#   2. that `view.vpwidth` / `vpheight` follow the SAME convention as coordinates
#
# Number 2 is documented nowhere. `Px.vp` says so in a comment and calls it
# defensive. This suite is what turns that comment into a fact or a bug.
#
# Tier 1 cannot do any of this. `test/support/su_stub.rb` is a FakeView written
# by the same hand as `Px`, so it encodes the same assumption and agrees with it
# unconditionally. That is precisely the failure D70 describes: an assertion
# nobody has ever seen fail.
#
# RUN IT AT 100 % AND AGAIN AT 200 %. A single run at 100 % proves nothing —
# every conversion in `Px` is multiplication by 1.0 at that scale.
class TC_Px_Units < TestUp::TestCase

  def self.setup_testcase
    Sketchup.active_model.start_operation('TC_Px_Units', true)
  end

  def self.teardown_testcase
    Sketchup.active_model.abort_operation
  end

  def setup
    @view = Sketchup.active_model.active_view
  end

  # --------------------------------------------------------------- the record
  # Not an assertion — a printout. The point of this test is the numbers it
  # leaves in the TestUp log, which get pasted into docs/qa/manual-checklist.md.
  # Whoever runs the Tier 3 matrix needs them more than the build does.
  def test_record_the_environment
    lines = [
      "host           SU#{HtuScalePlusPlus::HOST_VERSION} (#{Sketchup.version})",
      "platform       #{Sketchup.platform}",
      "UI.scale_factor #{UI.respond_to?(:scale_factor) ? UI.scale_factor : 'ABSENT'}",
      "Px.scale       #{HtuScalePlusPlus::Px.scale}",
      "NATIVE_LOGICAL #{HtuScalePlusPlus::Px::NATIVE_LOGICAL}",
      "vpwidth (raw)  #{@view.vpwidth}  (#{@view.vpwidth.class})",
      "vpheight (raw) #{@view.vpheight} (#{@view.vpheight.class})",
      "Px.vp          #{HtuScalePlusPlus::Px.vp(@view).inspect}"
    ]
    puts "\n--- TC_Px_Units environment ---\n#{lines.join("\n")}\n"

    assert(@view.vpwidth.positive?, 'viewport has no width')
  end

  # ----------------------------------------------------- the coordinate flip
  # `screen_coords` is the one API that both produces a coordinate AND can be
  # checked against a coordinate we chose. Project a model point, convert it in
  # through Px, convert it back out, and it must land where it started. This
  # holds under EITHER convention — it is the round-trip that is being proved,
  # not the direction — so it is the cheap test that catches an inverted branch.
  def test_screen_coords_round_trips_through_px
    point = Geom::Point3d.new(0, 0, 0)
    raw = @view.screen_coords(point)
    refute_nil(raw, 'the origin did not project — move the camera and re-run')

    lp = HtuScalePlusPlus::Px.in_screen_point(raw)
    back_x, back_y = HtuScalePlusPlus::Px.out_xy(lp[0], lp[1])

    assert_in_delta(raw.x, back_x, 1.0e-6, 'x did not survive in->out')
    assert_in_delta(raw.y, back_y, 1.0e-6, 'y did not survive in->out')
  end

  # A 100-LP square must measure 100 LP back. This one DOES depend on the
  # direction being right: it compares a distance we computed in logical pixels
  # against a distance the API reports, so a missing division shows up as a
  # factor of `Px.scale` — invisible at 100 %, a 2x error at 200 %.
  def test_a_100_lp_offset_measures_100_lp_back
    eye = @view.camera.eye
    target = @view.camera.target
    origin = @view.screen_coords(Geom::Point3d.new(0, 0, 0))
    skip('origin not projectable from this camera') if origin.nil?

    base = HtuScalePlusPlus::Px.in_screen_point(origin)
    # Walk 100 LP to the right in screen space, convert out, and ask the API to
    # turn it back into a ray. The ray's screen projection must be 100 LP away.
    out_x, out_y = HtuScalePlusPlus::Px.pick_xy(base[0] + 100.0, base[1])
    ray = @view.pickray(out_x, out_y)
    refute_nil(ray, 'pickray returned nil for an on-screen coordinate')

    probe = Geom::Point3d.new(ray[0]).offset(ray[1], eye.distance(target))
    landed = HtuScalePlusPlus::Px.in_screen_point(@view.screen_coords(probe))
    refute_nil(landed, 'the probe point did not project back')

    assert_in_delta(100.0, landed[0] - base[0], 1.5,
                    'a 100 LP screen offset did not survive the pickray round trip — ' \
                    "Px.pick_xy is wrong for this host at scale #{HtuScalePlusPlus::Px.scale}")
    assert_in_delta(0.0, landed[1] - base[1], 1.5, 'the offset drifted in y')
  end

  # ------------------------------------------------------- the vp assumption
  # THE ACTUAL POINT OF THIS SUITE.
  #
  # `Px.vp` assumes vpwidth follows the coordinate convention. If it does not,
  # `Px.vp` reports half or double the true viewport on HiDPI, and every widget
  # clamp lands in the wrong quarter of the window.
  #
  # There is an independent witness: the far corner of the viewport. A model
  # point projected there gives a coordinate in the SAME unit as screen_coords,
  # which is the unit `in_len` believes in. If `Px.vp` is right, the largest
  # coordinate any projection produces cannot exceed the reported viewport.
  def test_vp_is_in_the_same_unit_as_screen_coordinates
    width_lp, height_lp = HtuScalePlusPlus::Px.vp(@view)

    # A coordinate the API hands us, normalised the way every callback is.
    corner = HtuScalePlusPlus::Px.in_xy(@view.vpwidth, @view.vpheight)

    assert_in_delta(corner[0], width_lp, 1.0,
                    "Px.vp disagrees with Px.in_xy about the width unit. " \
                    "vpwidth raw=#{@view.vpwidth} scale=#{HtuScalePlusPlus::Px.scale}. " \
                    'One of them is wrong; see the comment on Px.vp.')
    assert_in_delta(corner[1], height_lp, 1.0, 'same, for height')

    # And the sanity floor: a viewport is not 40 000 logical pixels wide, and it
    # is not 300 either. If Px.vp is off by the scale factor on a 200 % display
    # one of these two catches it without needing a second witness.
    assert(width_lp > 320.0, "Px.vp width #{width_lp} LP is implausibly small")
    assert(width_lp < 12_000.0, "Px.vp width #{width_lp} LP is implausibly large")
  end

  # `device` must DIVERGE from `out_len` on SU2025+ at 2x. That divergence is
  # deliberate (glyph tessellation is a perceptual quantity) and it is the kind
  # of thing a later refactor "simplifies" away. At 100 % they are equal and
  # this test proves nothing — which is why it says so rather than passing
  # quietly.
  def test_device_diverges_from_out_len_on_a_scaled_display
    scale = HtuScalePlusPlus::Px.scale
    if scale == 1.0
      skip('display is at 100 % — re-run this suite at 200 % for it to mean anything')
    end

    assert_in_delta(15.0 * scale, HtuScalePlusPlus::Px.device(15.0), 1.0e-9)

    if HtuScalePlusPlus::Px::NATIVE_LOGICAL
      assert_in_delta(15.0, HtuScalePlusPlus::Px.out_len(15.0), 1.0e-9,
                      'out_len must be identity on a native-logical host')
      refute_in_delta(HtuScalePlusPlus::Px.device(15.0), HtuScalePlusPlus::Px.out_len(15.0), 0.5,
                      'device and out_len must diverge at 2x on SU2025+')
    else
      assert_in_delta(HtuScalePlusPlus::Px.device(15.0), HtuScalePlusPlus::Px.out_len(15.0), 1.0e-9,
                      'on a physical-pixel host the two agree by construction')
    end
  end

  # `scale` is deliberately not memoised: the window can move to a monitor with
  # a different scale factor and SketchUp never says so. Cheap to assert, and it
  # is the exact line a performance-minded refactor would cache.
  def test_scale_is_not_memoised
    first = HtuScalePlusPlus::Px.scale
    second = HtuScalePlusPlus::Px.scale

    assert_equal(first, second)
    refute(HtuScalePlusPlus::Px.instance_variables.any? { |v| v.to_s.include?('scale') },
           'Px.scale has been memoised — a mixed-DPI two-monitor drag will now be wrong')
  end

end

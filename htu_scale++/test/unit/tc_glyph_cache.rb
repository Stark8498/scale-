# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'
require 'minitest/mock'

# Render::Text::Cache and the tessellated branch of Render::Text::Renderer.
#
# The cache is where the pipeline stops being arithmetic and starts being a
# per-frame budget: the whole reason glyphs are tessellated in EM SPACE is that
# a triangulation is affine-invariant, so one build serves every size, every
# angle and every position the label will ever be drawn at. These tests are
# mostly about that invariance holding and about the build happening once.
class TcGlyphCache < Minitest::Test
  Cache = HtuScalePlusPlus::Render::Text::Cache
  Renderer = HtuScalePlusPlus::Render::Text::Renderer
  Font = HtuScalePlusPlus::Render::Text::Font
  Palette = HtuScalePlusPlus::Palette
  Metrics = HtuScalePlusPlus::Metrics

  def setup
    HtuTest.reset!
    Font.forget!
    Cache.clear!
    Renderer.forget!
    @view = FakeView.new
    @canvas = HtuScalePlusPlus::Render::Canvas.new(@view)
  end

  def teardown
    Font.forget!
    Cache.clear!
    Renderer.forget!
  end

  def draw(str, size: 15.0, dir: [1.0, 0.0], at: [100.0, 100.0], halo: true)
    @view.reset_calls!
    Renderer.draw(@canvas, str, size, at, dir, Palette.color(:outline), :halo => halo)
  end

  def spans(coords)
    xs = coords.each_slice(2).map(&:first)
    ys = coords.each_slice(2).map(&:last)
    [xs.max - xs.min, ys.max - ys.min, (xs.min + xs.max) * 0.5, (ys.min + ys.max) * 0.5]
  end

  # ----------------------------------------------------------------- the cache

  def test_a_glyph_is_built_once
    Cache.quads('8', 30)
    assert_equal(1, Cache.size)
    Cache.quads('8', 30)
    Cache.outline('8', 30)
    assert_equal(1, Cache.size, 'the outline half forced a second build')
  end

  # The obvious spelling — an entry per half, each filling itself — flattens and
  # tessellates twice. Tessellation is the most expensive thing here, so it is
  # worth an explicit test that it happens once.
  def test_both_halves_come_out_of_one_tessellation
    calls = 0
    original = HtuScalePlusPlus::Render::Text::Tess.method(:quads)
    HtuScalePlusPlus::Render::Text::Tess.define_singleton_method(:quads) do |contours|
      calls += 1
      original.call(contours)
    end
    Cache.quads('0', 30)
    Cache.outline('0', 30)
    Cache.quads('0', 30)
    assert_equal(1, calls)
  ensure
    HtuScalePlusPlus::Render::Text::Tess.singleton_class.send(:remove_method, :quads)
    HtuScalePlusPlus::Render::Text::Tess.define_singleton_method(:quads, &original)
  end

  def test_different_buckets_are_different_entries
    Cache.quads('0', 24)
    Cache.quads('0', 48)
    assert_equal(2, Cache.size)
    refute_equal(Cache.quads('0', 24).size, Cache.quads('0', 48).size,
                 'a finer bucket should have produced more geometry')
  end

  def test_a_character_the_asset_lacks_is_cached_as_nothing
    assert_empty(Cache.quads('☃', 30))
    assert_empty(Cache.outline('☃', 30))
    assert_equal(1, Cache.size, 'a miss must be looked up once, not once per frame')
  end

  def test_the_space_has_no_ink
    assert_empty(Cache.quads(' ', 30))
    assert_empty(Cache.outline(' ', 30))
  end

  def test_the_blank_entry_cannot_be_scribbled_on
    assert_raises(RuntimeError, FrozenError) { Cache.quads(' ', 30) << 1.0 }
  end

  # Em space, so 1.0 is one em. A digit's ink is most of the em box in y and a
  # fraction of it in x, and if this ever comes back in font units the label
  # will be a thousand times too big.
  def test_the_geometry_is_in_em_units
    quads = Cache.quads('8', 30)
    xs = quads.each_slice(2).map(&:first)
    ys = quads.each_slice(2).map(&:last)
    assert_operator(xs.max, :<, 1.0)
    assert_operator(ys.max, :<, 1.0)
    assert_operator(ys.max - ys.min, :>, 0.4, 'a digit fills most of the em box')
  end

  def test_clearing_really_clears
    Cache.quads('0', 30)
    Cache.clear!
    assert_equal(0, Cache.size)
  end

  # The device scale is already inside the key by way of Px.device, so a stale
  # entry can never be SERVED; sync_scale! only stops the old monitor's entries
  # from accumulating.
  def test_a_scale_change_drops_the_old_monitors_entries
    Cache.sync_scale!
    Cache.quads('0', 30)
    assert_equal(1, Cache.size)
    Cache.sync_scale!
    assert_equal(1, Cache.size, 'the same scale must not clear anything')
    UI.scale_factor = 2.0
    Cache.sync_scale!
    assert_equal(0, Cache.size)
  ensure
    UI.scale_factor = 1.0
  end

  # THE bucket function. If measure and draw ever computed it differently the
  # box would be sized for one tessellation and filled with another.
  def test_the_bucket_is_physical_pixels
    assert_equal(15, Cache.bucket_for(15.0))
    UI.scale_factor = 2.0
    assert_equal(30, Cache.bucket_for(15.0))
    assert_equal(30, Renderer.measure('1', 15.0)[:bucket])
  ensure
    UI.scale_factor = 1.0
  end

  def test_a_font_that_will_not_load_yields_no_geometry
    Font.stub(:default, Font.new(File.join(Dir.tmpdir, 'htu_no_such.json'))) do
      assert_empty(Cache.quads('0', 30))
      assert_empty(Cache.outline('0', 30))
    end
  end

  # --------------------------------------------------------------- the drawing

  def test_a_label_is_two_batched_calls
    assert(draw('1200'))
    assert_empty(@view.texts, 'that is the fallback, not the path')
    assert_equal(1, @view.draws(GL_LINES).size, 'one halo stroke for the whole string')
    assert_equal(1, @view.draws(GL_QUADS).size, 'one fill for the whole string')
  end

  def test_a_longer_string_costs_no_more_calls
    draw('1')
    short = @view.draws.size
    draw('1200 mm and then some')
    assert_equal(short, @view.draws.size)
  end

  def test_halo_false_drops_the_stroke
    draw('1200', :halo => false)
    assert_empty(@view.draws(GL_LINES))
    assert_equal(1, @view.draws(GL_QUADS).size)
  end

  def test_the_halo_is_drawn_under_the_fill
    draw('1200')
    modes = @view.draws.map(&:mode)
    assert_equal([GL_LINES, GL_QUADS], modes,
                 'draw2d composites in call order with no depth test')
  end

  def test_nothing_to_draw_is_not_a_failure
    refute(draw(''))
    refute(Renderer.draw(@canvas, '12', 15.0, nil, [1.0, 0.0], :c))
    assert_empty(@view.draws)
  end

  def test_a_string_of_spaces_draws_nothing_and_does_not_fall_back
    @view.reset_calls!
    Renderer.draw(@canvas, '   ', 15.0, [10.0, 10.0], [1.0, 0.0], :c)
    assert_empty(@view.draws)
  end

  # ------------------------------------------------------------- the placement

  def test_the_label_is_centred_on_its_origin
    draw('1200', :at => [400.0, 300.0])
    ink, _h, cx, cy = spans(@view.drawn_coordinates)
    assert_in_delta(400.0, cx, 0.6)
    assert_in_delta(300.0, cy, 3.0, 'metric centring, so a digit string sits near the middle')
    # The INK is narrower than the ADVANCE — the difference is the side bearings
    # on the first and last glyph, and it is why #measure must not be derived
    # from ink extents: the bearings are what keep adjacent labels apart.
    advance = Renderer.measure('1200', 15.0)[:w]
    assert_operator(ink, :<, advance)
    assert_operator(ink, :>, advance * 0.85)
  end

  def test_the_label_scales_with_the_size
    draw('1200', :size => 12.0)
    small = spans(@view.drawn_coordinates)[0]
    draw('1200', :size => 24.0)
    large = spans(@view.drawn_coordinates)[0]
    assert_in_delta(2.0, large / small, 0.05)
  end

  # A triangulation is affine-invariant, which is the entire reason for caching
  # in em space: rotating a label must cost the same as not rotating it.
  def test_rotating_a_label_costs_no_extra_geometry
    draw('1200', :dir => [1.0, 0.0])
    flat = @view.drawn_coordinates.size
    calls = @view.draws.size
    Cache.clear!
    draw('1200', :dir => [0.6, 0.8])
    assert_equal(flat, @view.drawn_coordinates.size)
    assert_equal(calls, @view.draws.size)
  end

  def test_a_rotated_label_really_is_rotated
    draw('1200', :dir => [1.0, 0.0])
    flat_w, flat_h, = spans(@view.drawn_coordinates)
    draw('1200', :dir => [0.0, 1.0])
    turned_w, turned_h, = spans(@view.drawn_coordinates)
    assert_in_delta(flat_w, turned_h, 0.01, 'a quarter turn swaps the extents')
    assert_in_delta(flat_h, turned_w, 0.01)
  end

  # Screen y points down and glyph y points up. Get that sign wrong and every
  # label is mirrored — which reads as legible-but-wrong at a glance, the worst
  # kind of rendering bug.
  def test_the_glyph_is_not_upside_down
    draw('1', :at => [0.0, 0.0], :size => 100.0)
    ys = @view.drawn_coordinates.each_slice(2).map(&:last)
    xs = @view.drawn_coordinates.each_slice(2).map(&:first)
    # The digit 1's foot is a wide serif and its top is a narrow flag, so the
    # widest row is at the BOTTOM — which on screen means the largest y.
    bottom = xs.each_with_index.select { |_, i| ys[i] > ys.max - 5.0 }.map(&:first)
    top = xs.each_with_index.select { |_, i| ys[i] < ys.min + 5.0 }.map(&:first)
    assert_operator(bottom.max - bottom.min, :>, top.max - top.min,
                    "the 1 is upside down: its serif came out at the top")
  end

  def test_a_degenerate_direction_falls_back_to_horizontal
    draw('12', :dir => [0.0, 0.0])
    zero = spans(@view.drawn_coordinates)
    draw('12', :dir => [1.0, 0.0])
    assert_equal(zero.map { |v| v.round(6) }, spans(@view.drawn_coordinates).map { |v| v.round(6) })
    draw('12', :dir => nil)
    assert_equal(zero.map { |v| v.round(6) }, spans(@view.drawn_coordinates).map { |v| v.round(6) })
  end

  def test_every_drawn_coordinate_is_finite
    draw('1200 mm', :dir => [0.6, -0.8], :size => 19.0)
    assert(@view.drawn_coordinates.all?(&:finite?))
  end

  # -------------------------------------------------------------- degradation

  # THREE INDEPENDENT FALLBACKS, and this is the innermost. A tessellator that
  # raises costs one glyph its fill, not the session its text: Cache catches it,
  # the character comes back with contours but nothing to fill, and Renderer
  # outlines it. Nothing degrades, because nothing needs to.
  def test_a_tessellator_raise_costs_one_glyph_its_fill
    original = HtuScalePlusPlus::Render::Text::Tess.method(:quads)
    HtuScalePlusPlus::Render::Text::Tess.define_singleton_method(:quads) do |_c|
      raise 'tessellator exploded'
    end
    assert(draw('1200'), 'it must not fall back for one bad glyph')
    refute(Renderer.degraded?)
    assert_empty(@view.texts)
    assert_equal(2, @view.draws(GL_LINES).size, 'halo pass, then the bare outline')
    assert_empty(@view.draws(GL_QUADS))
  ensure
    HtuScalePlusPlus::Render::Text::Tess.singleton_class.send(:remove_method, :quads)
    HtuScalePlusPlus::Render::Text::Tess.define_singleton_method(:quads, &original)
  end

  # And this is the outermost: a fault the cache could not localise takes the
  # whole session to the host font, ONCE. Retrying a broken tessellator sixty
  # times a second is how one bad glyph becomes an unusable extension.
  def test_a_raise_the_cache_cannot_contain_degrades_the_session
    Cache.stub(:quads, ->(*) { raise 'glyph pipeline exploded' }) do
      refute(draw('1200'), 'it should have fallen back')
      assert(Renderer.degraded?)
      assert_match(/exploded/, Renderer.degrade_reason)
      assert_equal(1, @view.texts.size, 'the fallback still put the number on screen')
    end
    # Healthy again, and it must still not try: the decision is session-wide.
    @view.reset_calls!
    refute(draw('1200'))
    assert_equal(1, @view.texts.size)
    assert_empty(@view.draws)
  end

  def test_a_missing_asset_falls_back_without_degrading
    Font.stub(:default, Font.new(File.join(Dir.tmpdir, 'htu_no_such.json'))) do
      refute(draw('1200'))
      assert_equal(1, @view.texts.size)
      refute(Renderer.degraded?, 'a missing asset is not a fault, it is a fallback')
    end
  end

  # A glyph that tessellates to nothing but still has contours is OUTLINED, in
  # the text colour, rather than dropped. A dimension that silently loses a
  # digit is the worst failure this extension has.
  def test_a_glyph_with_no_fill_is_outlined_instead
    Cache.stub(:quads, []) do
      assert(draw('1200'))
      assert_equal(2, @view.draws(GL_LINES).size, 'halo pass, then the bare outline')
      assert_empty(@view.draws(GL_QUADS))
    end
  end

  def test_the_hud_tells_the_session_the_glyphs_gave_up
    session = HtuScalePlusPlus::Session.new(Sketchup::Model.new)
    Renderer.degrade!('a reason')
    HtuScalePlusPlus::Render::Hud.send(:report_glyph_health, session)
    assert(session.degraded?)
    assert_equal('a reason', session.diagnostics[:degraded][:glyphs])
  end
end

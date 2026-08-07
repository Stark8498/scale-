# frozen_string_literal: true

require 'testup/testcase'

# Tier 2 — risks #8 and #12, the two that only appear after shipping.
#
# The dialogs are the one part of this extension whose failure mode is a BLANK
# WHITE WINDOW: no Ruby error, no log line, no console anyone will open.
#
#   #12  SU2023 ships a CEF several Chromium releases behind current. One modern
#        syntax token anywhere in the JS is a parse error, and a parse error is
#        the whole page. `rake verify`'s ceiling gates grep for the constructs we
#        thought of. Only running the page catches the ones we did not.
#
#   #8   Everything works in development and fails in the encrypted `.rbz`,
#        because the asset paths change. That needs a real install (Tier 3 row 6)
#        — but the path assertions here are what make it diagnosable.
#
# ------------------------------------------------------------------------
# A LIMIT, STATED PLAINLY, BECAUSE IT DECIDES THE SHAPE OF THIS FILE.
#
# TestUp cannot await a dialog callback. `add_action_callback` is dispatched on
# the main thread, and a test method IS the main thread — so any wait loop,
# `sleep` included, blocks the very dispatcher it is waiting for. There is no
# message-pump call exposed to Ruby. A test written as
# "execute_script, then wait for the answer" does not merely fail sometimes; it
# can never pass.
#
# So this suite is split honestly:
#
#   * Everything provable synchronously is a real, failing-when-wrong test.
#   * The two things that genuinely need the page to answer back are a PROBE:
#     they arm a callback, script the page, and return. The answer lands after
#     the suite finishes and prints itself to the Ruby Console. `probe_report`
#     collects them, and the runner reads it.
#
# The probe is Tier 2's floor, not its ceiling. Tier 3 row 5 — open both dialogs
# and use them — is what actually signs this off.
# ------------------------------------------------------------------------
class TC_Dialog_Bridge < TestUp::TestCase

  # Minitest randomises method order by DEFAULT, so `test_zz_…` sorting last has
  # to be declared. Without this the report can run first and print nothing,
  # which reads as "the pages never answered" — the exact false alarm D72 exists
  # to avoid.
  def self.test_order
    :alpha
  end

  # Probe answers arrive after the test method returns, so they accumulate here
  # and are dumped by the last test to run.
  @@probe = {} # rubocop:disable Style/ClassVars

  def setup
    @model = Sketchup.active_model
    @session = HtuScalePlusPlus::App::Session.for(@model)
    HtuScalePlusPlus::Dialogs::Host.resolver = -> { @session }
  end

  def teardown
    HtuScalePlusPlus::App::Session.forget(@model)
  end

  def host
    HtuScalePlusPlus::Dialogs::Host
  end

  # ============================================================ synchronous
  # These do not need the page to answer, so they are ordinary tests.

  # Before blaming CEF, prove the files are where the loader will look. On an
  # encrypted install `HtuScalePlusPlus::PATH` points inside the `.rbe` directory, and
  # a path joined with a backslash becomes a folder literally named
  # `htu_scale++\assets` on macOS.
  def test_every_page_and_its_references_are_installed
    dir = File.join(HtuScalePlusPlus::PATH, 'assets', 'html')

    HtuScalePlusPlus::Dialogs::Host::FILES.each do |kind, file|
      path = File.join(dir, file)
      assert(File.file?(path), "#{kind}: #{path} is missing from the install")

      File.read(path).scan(/(?:src|href)="([^"]+)"/).flatten.each do |ref|
        next if ref.start_with?('http', 'data:', '#')

        assert(File.file?(File.join(dir, ref)),
               "#{file} references #{ref}, which is not installed alongside it")
      end
    end
  end

  def test_no_asset_path_contains_a_backslash
    dir = File.join(HtuScalePlusPlus::PATH, 'assets', 'html')
    HtuScalePlusPlus::Dialogs::Host::FILES.each_value do |file|
      path = File.join(dir, file)
      refute(path.include?('\\'),
             "#{path} was built with a backslash — CEF will not load it on macOS")
    end
  end

  def test_both_dialogs_open_and_close
    HtuScalePlusPlus::Dialogs::Host::KINDS.each do |kind|
      assert(host.open(kind), "#{kind} did not open")
      assert(host.open?(kind), "#{kind} opened but does not report itself visible")
      assert(host.close(kind))
      refute(host.open?(kind), "#{kind} still reports itself open after close")
    end
  end

  def test_opening_twice_brings_the_same_window_forward
    host.open(:favorites)
    first = host.dialogs[:favorites]

    host.open(:favorites)

    assert_same(first, host.dialogs[:favorites], 'a second window was created')
  ensure
    host.close(:favorites)
  end

  # `push` is the only Ruby→JS call. It serialises with `JSON.generate`, which
  # RAISES on a Symbol key it cannot handle and on a non-finite Float — and a
  # raise inside push means the panel silently stops updating. `wire` exists to
  # make that impossible, and this proves it against the real JSON library and a
  # real dialog rather than a stub.
  def test_push_survives_every_payload_the_features_actually_send
    host.open(:settings)

    payloads = {
      'symbols' => { :kind => :settings, :axis => :x },
      'a length label with a quote' => { :label => %(12 1/2"), :inches => 12.5 },
      'non-finite floats' => { :a => Float::INFINITY, :b => Float::NAN, :c => 1.0 },
      'a Struct' => { :row => HtuScalePlusPlus::Model::Favorites::Row.new(
        :id => 1, :name => 'x', :axis => 0, :inches => 2.0, :label => '2"', :order => 0
      ) },
      'nested nils' => { :rows => [nil, { :a => nil }] },
      'a unicode name' => { :name => 'Tủ bếp — 600mm' }
    }

    payloads.each do |what, payload|
      assert(host.push(:settings, 'tc_channel', payload),
             "push refused a payload containing #{what} — the panel would stop updating")
    end
  ensure
    host.close(:settings)
  end

  # The serialisation contract itself (§5.8): only JSON-representable types
  # cross. Checked against the real `JSON.generate`, which is the thing that
  # would raise.
  def test_wire_output_is_always_generatable
    awkward = {
      :sym => :value,
      :float => Float::NAN,
      :struct => HtuScalePlusPlus::Model::Favorites::Row.new(:id => 1, :name => 'n', :axis => 2,
                                                      :inches => 1.0, :label => '1"', :order => 0),
      :length => 12.5.to_l,
      :point => Geom::Point3d.new(1, 2, 3),
      :nested => { :list => [:a, 1.0 / 0.0, nil] }
    }

    json = JSON.generate(host.wire(awkward))
    back = JSON.parse(json)

    assert_equal('value', back['sym'])
    assert_nil(back['float'], 'NaN did not become null')
    assert_nil(back['nested']['list'][1], 'Infinity did not become null')
    assert_kind_of(String, back['point'], 'a Point3d crossed as something other than a String')
    # A Length is a Float subclass whose to_s is locale-dependent, so it must
    # cross as a plain number with a separately formatted label — never as its
    # own to_s.
    assert_kind_of(Numeric, back['length'], 'a Length crossed as a locale-dependent String')
  end

  # The guard in front of every JS-originated handler. A dialog stays clickable
  # throughout a drag, so this is the most reachable path in the extension.
  def test_handlers_refuse_while_an_operation_is_open
    group = @model.entities.add_group
    group.entities.add_face([0, 0, 0], [4, 0, 0], [4, 4, 0], [0, 4, 0]).pushpull(2)
    @model.selection.clear
    @model.selection.add(group)
    @session.refresh_target!
    HtuScalePlusPlus::Model::Applier.begin_gesture(@session.target, 'TC dialog guard')

    result = host.handle('ps_apply_length') { flunk('the handler body ran mid-gesture') }

    assert_equal(false, result['ok'])
    assert_equal('busy', result['reason'])
  ensure
    HtuScalePlusPlus::Model::Applier.cancel_gesture
    group.erase! if group && group.valid?
  end

  # A handler that raises must return a refusal, not propagate into SketchUp's
  # callback dispatcher — where an exception kills the dialog's message pump and
  # every later click does nothing.
  def test_a_raising_handler_returns_a_refusal
    result = host.handle('ps_favorites_list') { raise 'deliberate' }

    assert_equal(false, result['ok'])
    assert_equal('failed', result['reason'])
  end

  # ================================================================== probes
  # These need the page to answer, which cannot be awaited (see the header).
  # They arm, script, and leave. Read the Ruby Console.

  # THE ONE THAT CATCHES A SYNTAX ERROR ON SU2023.
  #
  # If `ps.js` failed to parse, `window.PS` is undefined and every push is a
  # silent no-op — indistinguishable from a page that is merely slow.
  def test_probe_the_page_javascript_parsed
    HtuScalePlusPlus::Dialogs::Host::KINDS.each do |kind|
      host.open(kind)
      dlg = host.dialogs[kind]
      next if dlg.nil?

      dlg.add_action_callback('tc_probe') do |_ctx, value|
        record("#{kind}: window.PS", value)
      end
      dlg.execute_script(
        'try { sketchup.tc_probe(window.PS && typeof window.PS.push === "function" ' \
        '? "ok" : "MISSING"); } catch (e) { sketchup.tc_probe("THREW: " + e.message); }'
      )
    end

    assert(true, 'probe armed — see the console report')
  end

  # An element id that must be in each page for it to be usable at all. Taken
  # from the pages themselves, so if one is renamed this stops being a real
  # check — hence the synchronous guard below that reads the file.
  ANCHORS = { :favorites => 'saved', :settings => 'form' }.freeze

  # The probe above can only be trusted if the ids it looks for are still in the
  # markup. This costs nothing and keeps the probe honest.
  def test_the_probe_anchors_still_exist_in_the_markup
    dir = File.join(HtuScalePlusPlus::PATH, 'assets', 'html')
    ANCHORS.each do |kind, id|
      html = File.read(File.join(dir, HtuScalePlusPlus::Dialogs::Host::FILES[kind]))
      assert(html.include?(%(id="#{id}")),
             "#{kind}.html no longer has ##{id} — TC_Dialog_Bridge's DOM probe " \
             'is now looking for an element that cannot exist, and would report ' \
             'a broken page forever')
    end
  end

  def test_probe_the_dom_and_stylesheet_loaded
    ANCHORS.each do |kind, root_id|
      host.open(kind)
      dlg = host.dialogs[kind]
      next if dlg.nil?

      dlg.add_action_callback('tc_dom') { |_ctx, value| record("#{kind}: dom", value) }
      dlg.execute_script(
        'try { sketchup.tc_dom("root=" + !!document.getElementById(' \
        "#{root_id.inspect}) + \" sheets=\" + document.styleSheets.length " \
        '+ " rules=" + (document.styleSheets.length ? ' \
        'document.styleSheets[0].cssRules.length : 0)); } ' \
        'catch (e) { sketchup.tc_dom("THREW: " + e.message); }'
      )
    end

    assert(true, 'probe armed — see the console report')
  end

  # D65: replies correlate by request id, not by callback name. Two calls to the
  # same handler in flight must not swap answers — which is what a double-click
  # on Apply produces.
  def test_probe_concurrent_calls_are_correlated_by_request_id
    host.open(:favorites)
    dlg = host.dialogs[:favorites]
    skip('the favorites dialog would not open') if dlg.nil?

    dlg.add_action_callback('tc_pair') { |_ctx, value| record('rid correlation', value) }
    dlg.execute_script(<<~JS)
      (function () {
        var got = [];
        function done(tag) {
          return function (r) {
            got.push(tag + "=" + (r && r.ok));
            if (got.length === 2) { sketchup.tc_pair(got.sort().join(" ")); }
          };
        }
        window.PS.call("ps_favorites_list", {}).then(done("A"));
        window.PS.call("ps_favorites_list", {}).then(done("B"));
      })();
    JS

    assert(true, 'probe armed — expect "A=true B=true" in the console report')
  end

  # Runs last (Minitest sorts alphabetically within a class and `zz` sorts
  # after every other name here). By now the earlier probes have had the main
  # thread back for at least one dispatch cycle.
  def test_zz_report_probe_answers
    UI.start_timer(1.5, false) do
      lines = @@probe.map { |k, v| "  #{k}: #{v}" }
      puts "\n=== TC_Dialog_Bridge probe answers ===\n" \
           "#{lines.empty? ? '  (NOTHING CAME BACK — the pages never answered)' : lines.join("\n")}\n" \
           "expected: every 'window.PS' line reads 'ok', every 'dom' line has " \
           "root=true and rules>0, and rid correlation reads 'A=true B=true'\n"
      HtuScalePlusPlus::Dialogs::Host.close_all
    end

    assert(true, 'report scheduled')
  end

  private

  def record(key, value)
    @@probe[key] = value
  end

end

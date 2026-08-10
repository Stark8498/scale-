# frozen_string_literal: true

require_relative '../support/su_stub'
require_relative '../support/fake_view'

# Dialogs::Host, SettingsDialog, FavoritesDialog — the wire contract (§5.8).
#
# THE CONTRACT IS THE TEST. Everything that crosses has to be JSON-representable
# — no Symbol, no Length, no Struct — because the failure mode on the far side
# is silent: a Symbol arrives in JS as a string nobody compares against, and a
# Length arrives as whatever `to_json` felt like. So `wire` gets more attention
# here than any handler does.
#
# The JS is not under test and cannot be: there is no browser. What IS under
# test is exactly what Ruby sends, which is the half we can be wrong about
# without anyone noticing until a panel silently stops updating.
class TcDialogs < Minitest::Test
  Host = HtuScalePlusPlus::Dialogs::Host
  SettingsDialog = HtuScalePlusPlus::Dialogs::SettingsDialog
  FavoritesDialog = HtuScalePlusPlus::Dialogs::FavoritesDialog
  AddSizesDialog = HtuScalePlusPlus::Dialogs::AddSizesDialog
  Favorites = HtuScalePlusPlus::Model::Favorites
  Settings = HtuScalePlusPlus::Settings

  def setup
    HtuTest.reset!
    @dir = Dir.mktmpdir('htu_dlg')
    HtuScalePlusPlus::Platform.data_dir = @dir
    Favorites.forget!
    @view = FakeView.new
    Host.resolver = -> { session }
  end

  def teardown
    Host.forget!
    Favorites.forget!
    FileUtils.rm_rf(@dir) if @dir
    HtuScalePlusPlus::Platform.data_dir = nil
  end

  # ------------------------------------------------------------- fixtures

  def session(size = [10, 4, 2])
    @session ||= begin
      bounds = Geom::BoundingBox.new
      bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(*size))
      definition = Sketchup::ComponentDefinition.new('Widget', bounds)
      entity = Sketchup::Group.new(definition, Geom::Transformation.new)
      model = Sketchup::Model.new
      model.active_view = @view
      model.selection = Sketchup::Selection.new([entity])
      s = HtuScalePlusPlus::Session.for(model)
      s.refresh_target!
      s
    end
  end

  def open(kind = :favorites)
    assert(Host.open(kind))
    Host.dialogs[kind]
  end

  # Round-trip a callback the way the page would, through JSON both ways.
  def call(dlg, name, args = {})
    dlg.invoke(name, args.merge('__rid' => '7'))
    reply = dlg.replies.last
    refute_nil(reply, "#{name} sent no reply")
    assert_equal('7', reply[0], 'the reply was not correlated to the request')
    reply[1]
  end

  # -------------------------------------------------------------- the host

  def test_opening_builds_one_dialog_and_shows_it
    dlg = open
    assert(Host.open?(:favorites))
    assert(dlg.visible?)
    assert(dlg.file.end_with?('favorites.html'))
    assert_equal(1, UI::HtmlDialog.instances.size)
  end

  # SketchUp persists size and position under the preferences key. Losing it
  # means the window reopens in the wrong place on every machine but ours.
  def test_the_dialog_asks_sketchup_to_remember_where_it_was
    assert_equal('HtuScalePlusPlus.FavoritesDialog', open.options[:preferences_key])
    assert_equal('HtuScalePlusPlus.SettingsDialog', open(:settings).options[:preferences_key])
  end

  def test_opening_twice_does_not_build_a_second_window
    open
    Host.open(:favorites)
    assert_equal(1, UI::HtmlDialog.instances.size)
  end

  def test_closing_forgets_it
    dlg = open
    assert(Host.close(:favorites))
    refute(Host.open?(:favorites))
    refute(dlg.visible?)
  end

  # SketchUp closes it, not us — the X button. If the handle stayed in the
  # registry, the next `open` would think it was already up.
  def test_the_user_closing_it_forgets_it_too
    dlg = open
    dlg.close
    refute(Host.open?(:favorites))
    Host.open(:favorites)
    assert_equal(2, UI::HtmlDialog.instances.size)
  end

  def test_an_unknown_kind_is_refused
    refute(Host.open(:nonsense))
  end

  def test_close_all_closes_both
    open(:favorites)
    open(:settings)
    Host.close_all
    refute(Host.open?(:favorites))
    refute(Host.open?(:settings))
  end

  # ------------------------------------------------------------- the wire

  def test_only_json_types_cross
    wired = Host.wire(:sym => :value, 'n' => 1, 'f' => 2.5, 'a' => [:x, nil, true])
    assert_equal({ 'sym' => 'value', 'n' => 1, 'f' => 2.5, 'a' => ['x', nil, true] }, wired)
    assert_equal(JSON.parse(JSON.generate(wired)), wired)
  end

  # NaN and Infinity are not JSON. `JSON.generate` raises on them, which inside
  # a callback means no reply at all and a page that waits forever.
  def test_a_non_finite_float_becomes_null_rather_than_breaking_json
    assert_nil(Host.wire(Float::NAN))
    assert_nil(Host.wire(Float::INFINITY))
    assert_equal({ 'x' => nil }, Host.wire('x' => Float::NAN))
  end

  def test_a_struct_crosses_as_a_hash
    row = HtuScalePlusPlus::Model::ReferenceDims::Row.new(:axis => 0, :inches => 1.0, :label => '1"',
                                                   :source_id => 5, :source_name => 'Wall')
    assert_equal({ 'axis' => 0, 'inches' => 1.0, 'label' => '1"',
                   'source_id' => 5, 'source_name' => 'Wall' }, Host.wire(row))
  end

  def test_push_is_the_only_ruby_to_js_call
    dlg = open
    assert(Host.push(:favorites, 'target', { :name => 'Widget' }))
    assert_equal({ 'name' => 'Widget' }, dlg.pushed('target'))
    assert_equal(1, dlg.pushes.size, 'push must be the only Ruby -> JS call')
  end

  def test_pushing_to_a_closed_dialog_is_false_not_an_error
    refute(Host.push(:favorites, 'target', {}))
  end

  def test_broadcast_reaches_every_open_dialog
    a = open(:favorites)
    b = open(:settings)
    Host.broadcast('settings', { 'axis_lock' => 'x' })
    assert_equal({ 'axis_lock' => 'x' }, a.pushed('settings'))
    assert_equal({ 'axis_lock' => 'x' }, b.pushed('settings'))
  end

  # ---------------------------------------------------------- the handlers

  def test_ready_returns_the_whole_state_in_one_round_trip
    Favorites.upsert(nil, 'Door', 0, 36.0)
    state = call(open, 'ps_ready')['state']
    assert(state['settings'].key?('axis_lock'))
    assert_equal('Widget', state['target']['name'])
    assert_equal(3, state['target']['lengths'].size)
    assert_equal(1, state['favorites']['rows'].size)
    assert_equal(Favorites.cap, state['favorites']['cap'])
    assert(state['reference'].key?('rows'))
  end

  def test_no_selection_is_a_null_target_not_a_missing_key
    session.model.selection.clear
    session.refresh_target!
    state = call(open, 'ps_ready')['state']
    assert(state.key?('target'))
    assert_nil(state['target'])
  end

  # A dialog that started a transaction mid-drag is a corrupted undo stack.
  def test_every_handler_refuses_while_the_applier_is_busy
    dlg = open
    HtuScalePlusPlus::Model::Applier.begin_gesture(session.target, 'Scale')
    reply = call(dlg, 'ps_favorites_list')
    assert_equal(false, reply['ok'])
    assert_equal('busy', reply['reason'])
  ensure
    HtuScalePlusPlus::Model::Applier.cancel_gesture
  end

  def test_a_raising_handler_replies_rather_than_escaping
    dlg = open
    Favorites.stub(:rows, ->(*) { raise 'store on fire' }) do
      reply = call(dlg, 'ps_favorites_list')
      assert_equal(false, reply['ok'])
    end
  end

  # A reply correlated by callback NAME can be handed to the wrong caller the
  # moment a user clicks twice.
  def test_a_reply_carries_the_request_id_it_answers
    dlg = open
    dlg.invoke('ps_favorites_list', '__rid' => 'abc')
    dlg.invoke('ps_favorites_list', '__rid' => 'def')
    assert_equal(%w[abc def], dlg.replies.map(&:first))
  end

  # ---------------------------------------------------------- favourites

  def test_upsert_parses_the_length_on_the_ruby_side
    reply = call(open, 'ps_favorites_upsert',
                 'id' => nil, 'name' => 'Door', 'axis' => 0, 'value' => '36')
    assert_nil(reply['error'])
    assert_equal(1, reply['rows'].size)
    assert_in_delta(36.0, reply['rows'].first['inches'], 1.0e-9)
  end

  def test_upsert_refuses_a_bad_length_by_code
    reply = call(open, 'ps_favorites_upsert',
                 'id' => nil, 'name' => 'Door', 'axis' => 0, 'value' => 'wide-ish')
    assert_equal('bad_length', reply['error'])
    assert_empty(Favorites.rows)
  end

  def test_apply_reports_a_reason_rather_than_raising
    dlg = open
    session.model.selection.clear
    session.refresh_target!
    row = Favorites.upsert(nil, 'Door', 0, 36.0).first
    assert_equal('no_target', call(dlg, 'ps_favorites_apply', 'id' => row.id)['reason'])
  end

  def test_apply_changes_the_object
    dlg = open
    row = Favorites.upsert(nil, 'Door', 0, 36.0).first
    assert_nil(call(dlg, 'ps_favorites_apply', 'id' => row.id)['reason'])
    assert_in_delta(36.0, session.target.live_length(0), 1.0e-6)
  end

  def test_apply_length_takes_a_typed_string
    dlg = open
    assert_nil(call(dlg, 'ps_apply_length', 'axis' => 1, 'value' => '8')['reason'])
    assert_in_delta(8.0, session.target.live_length(1), 1.0e-6)
  end

  def test_apply_length_refuses_a_bad_axis
    assert_equal(false, call(open, 'ps_apply_length', 'axis' => 9, 'value' => '8')['ok'])
  end

  def test_add_from_selection_takes_the_three_live_lengths
    reply = call(open, 'ps_favorites_add_from_selection')
    assert_equal(3, reply['added'])
    assert_equal(3, reply['rows'].size)
  end

  def test_delete_and_reorder_return_the_new_list
    dlg = open
    ids = %w[A B C].map { |n| Favorites.upsert(nil, n, 0, 10.0 + n.ord).first.id }
    assert_equal(%w[C A B],
                 call(dlg, 'ps_favorites_reorder',
                      'ids' => [ids[2], ids[0], ids[1]])['rows'].map { |r| r['name'] })
    assert_equal(2, call(dlg, 'ps_favorites_delete', 'ids' => [ids[0]])['rows'].size)
  end

  # ------------------------------------------------------------------ CSV

  def test_export_writes_the_file_ruby_was_given
    dlg = open
    Favorites.upsert(nil, 'Door', 0, 36.0)
    UI.panel_path = File.join(@dir, 'out')
    reply = call(dlg, 'ps_favorites_export_csv')
    assert(reply['path'].end_with?('.csv'), 'it did not add the extension')
    assert_includes(File.read(reply['path']), 'Door')
  end

  def test_cancelling_the_file_dialog_is_not_a_failure
    dlg = open
    UI.panel_path = nil
    assert(call(dlg, 'ps_favorites_export_csv')['cancelled'])
    assert(call(dlg, 'ps_favorites_import_csv')['cancelled'])
  end

  # ONE of the two message boxes in the whole extension. A half-import is the
  # case where a status line is not enough: the user is about to trust a list
  # that is missing rows.
  def test_a_partial_import_says_so_in_a_box
    dlg = open
    path = File.join(@dir, 'in.csv')
    File.write(path, "name,axis,length\nGood,x,36\nBad,q,36\n")
    UI.panel_path = path
    reply = call(dlg, 'ps_favorites_import_csv')
    assert_equal(1, reply['added'])
    assert_equal(1, reply['skipped'].size)
    assert_equal(1, UI.messageboxes.size)
    assert_match(/skipped 1/, UI.messageboxes.first)
  end

  def test_a_clean_import_stays_quiet
    dlg = open
    path = File.join(@dir, 'in.csv')
    File.write(path, "name,axis,length\nGood,x,36\n")
    UI.panel_path = path
    call(dlg, 'ps_favorites_import_csv')
    assert_empty(UI.messageboxes)
  end

  # ------------------------------------------------------------- settings

  # THE FORM IS BUILT FROM THE SCHEMA. A hand-written form would be a
  # nineteenth place a key can be forgotten, and one the audit cannot see into.
  def test_every_visible_key_is_offered_to_the_page
    fields = SettingsDialog.fields
    names = fields.map { |f| f['name'] }
    expected = Settings.defs.keys.map(&:to_s) - SettingsDialog::HIDDEN.map(&:to_s)
    assert_equal(expected.sort, names.sort)
    assert(fields.all? { |f| !f['group'].to_s.empty? })
    assert(fields.all? { |f| !f['label'].to_s.empty? })
  end

  def test_the_schema_version_is_not_a_preference
    refute_includes(SettingsDialog.fields.map { |f| f['name'] }, 'schema_version')
    SettingsDialog.write('schema_version' => 99)
    assert_equal(1, Settings.schema_version)
  end

  def test_an_enum_offers_exactly_its_values
    field = SettingsDialog.fields.find { |f| f['name'] == 'axis_lock' }
    assert_equal(%w[free x y z xyz], field['values'])
  end

  def test_writing_a_setting_takes
    reply = SettingsDialog.write('axis_lock' => 'z')
    assert_empty(reply['invalid'])
    assert_equal('z', Settings.axis_lock)
    assert_equal('z', reply['settings']['axis_lock'])
  end

  # A refusal is REPORTED, not silently coerced. Settings.set falls back to the
  # default for a value it cannot read, so without this the page would show the
  # user's answer while the store held a different one.
  def test_a_refused_value_comes_back_named
    reply = SettingsDialog.write('axis_lock' => 'diagonal')
    assert_equal(['axis_lock'], reply['invalid'])
    assert_equal('free', Settings.axis_lock)
  end

  def test_a_length_compares_numerically_not_textually
    reply = SettingsDialog.write('snap_increment' => '0.5')
    assert_empty(reply['invalid'], 'a length typed as text was called invalid')
    assert_in_delta(0.5, Settings.snap_increment, 1.0e-9)
  end

  def test_reset_puts_everything_back
    Settings.axis_lock = 'z'
    Settings.show_dimensions = false
    reply = SettingsDialog.reset
    assert_equal('free', reply['settings']['axis_lock'])
    assert_equal(true, reply['settings']['show_dimensions'])
  end

  def test_the_snapshot_is_wire_safe
    snapshot = SettingsDialog.snapshot
    assert_equal(snapshot, JSON.parse(JSON.generate(snapshot)))
    assert(snapshot.keys.all? { |k| k.is_a?(String) })
  end

  def test_diagnostics_comes_back_as_text
    text = call(open(:settings), 'ps_diagnostics')['text']
    assert_includes(text, HtuScalePlusPlus::PLUGIN_VERSION)
  end

  # ---------------------------------------------------------------- the pages
  #
  # The JS cannot be executed here — there is no browser — but two things about
  # it can be checked from Ruby, and both are silent failures on a real machine:
  # a mistyped element id is a button that does nothing, and a callback the page
  # calls but Ruby never registered is a promise that times out. Neither
  # produces an error anyone will see, because nobody opens the dialog's
  # inspector.

  HTML_DIR = File.join(HtuScalePlusPlus::PATH, 'assets', 'html')

  # ----------------------------------------------------- add sizes (D99)

  def add_one(text)
    AddSizesDialog.callbacks['ps_sizes_add'].call('text' => text)
  end

  # EVERY reply is the whole list, never a delta. The page renders what Ruby
  # says and holds no model of its own, so a refused entry cannot leave a row
  # on screen that is not in the store.
  def test_every_add_reply_carries_the_whole_list
    AddSizesDialog.context = nil
    %w[100mm 200mm].each { |t| add_one(t) }
    reply = add_one('nonsense')
    refute(reply['ok'])
    assert_equal(2, reply['rows'].size, 'a refusal must still say what IS saved')
    assert_equal(%w[id label inches].sort, reply['rows'].first.keys.sort)
  end

  def test_one_add_at_a_time_and_each_one_answers
    AddSizesDialog.context = { :axis => 0 }
    reply = add_one('45mm')
    assert(reply['ok'])
    assert_equal('45mm', reply['added'])
    assert_equal(1, Favorites.count)
    assert_in_delta(45 / 25.4, Favorites.rows.first.inches, 1.0e-6)
  end

  # The text stays in the field on a refusal, which is only useful if Ruby
  # actually refuses rather than saving something it guessed at.
  def test_an_unreadable_size_saves_nothing
    AddSizesDialog.context = nil
    reply = add_one('4OO')
    refute(reply['ok'])
    assert_equal('unreadable', reply['reason'])
    assert_equal(0, Favorites.count)
  end

  def test_an_empty_field_is_refused_without_a_store_write
    reply = add_one('   ')
    refute(reply['ok'])
    assert_equal('empty', reply['reason'])
    assert_equal(0, Favorites.count)
  end

  # A duplicate is NOT an error: the user asked for it to be in the list and it
  # is in the list. It is reported so the page can say so rather than looking
  # like it did nothing.
  def test_a_duplicate_is_reported_but_not_an_error_and_not_a_second_row
    AddSizesDialog.context = nil
    add_one('300mm')
    reply = add_one('300mm')
    assert(reply['ok'])
    assert(reply['duplicate'])
    assert_equal(1, Favorites.count)
  end

  # The axis is bookkeeping — since D96 a favourite applies to whichever axis
  # was right-clicked — but it must still be the axis the gesture named.
  def test_the_axis_comes_from_the_gesture_that_opened_the_window
    Host.open(:add_sizes, :axis => 2)
    assert_equal(2, AddSizesDialog.axis)
    add_one('500mm')
    assert_equal(2, Favorites.rows.first.axis)
  end

  def test_an_absent_or_nonsense_context_falls_back_to_x
    [nil, 'sideways', { :axis => 9 }, { :axis => -1 }].each do |context|
      AddSizesDialog.context = context
      assert_equal(0, AddSizesDialog.axis, "#{context.inspect} was taken seriously")
    end
  end

  def test_the_window_is_a_kind_the_host_knows
    assert_includes(Host::KINDS, :add_sizes)
    assert_equal('add_sizes.html', Host::FILES[:add_sizes])
    assert(File.exist?(File.join(HTML_DIR, 'add_sizes.html')))
  end

  def pages
    Dir.glob(File.join(HTML_DIR, '*.html'))
  end

  def test_every_element_the_script_reaches_for_exists
    pages.each do |page|
      source = File.read(page)
      ids = source.scan(/id="([^"]+)"/).flatten
      wanted = source.scan(/(?:PS\.byId|getElementById)\('([^']+)'\)/).flatten.uniq
      missing = wanted - ids
      assert_empty(missing, "#{File.basename(page)} reaches for #{missing.inspect}")
    end
  end

  def test_every_callback_the_pages_call_is_registered
    registered = Host::KINDS.flat_map { |kind| Host.send(:callbacks, kind).keys }.uniq
    pages.each do |page|
      called = File.read(page).scan(/PS\.call\('([^']+)'/).flatten.uniq
      missing = called - registered
      assert_empty(missing, "#{File.basename(page)} calls unregistered #{missing.inspect}")
    end
  end

  # The other direction: a channel Ruby pushes that no page listens on is a
  # state update that silently goes nowhere.
  def test_every_channel_ruby_pushes_is_listened_for
    listened = pages.flat_map { |f| File.read(f).scan(/PS\.on\('([^']+)'/).flatten }.uniq
    %w[settings target].each do |channel|
      assert_includes(listened, channel, "nothing listens on '#{channel}'")
    end
  end

  def test_both_pages_load_the_runtime_before_using_it
    pages.each do |page|
      source = File.read(page)
      assert_operator(source.index('js/ps.js'), :<, source.index('PS.call'),
                      "#{File.basename(page)} uses PS before loading it")
    end
  end

  def test_the_toast_element_the_runtime_writes_to_exists
    pages.each do |page|
      assert_includes(File.read(page), 'id="toast"', File.basename(page))
    end
  end
end

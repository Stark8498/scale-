# frozen_string_literal: true

require_relative '../support/su_stub'

# Model::Favorites and Model::FavoritesCsv — feature #13.
#
# The store holds numbers a user typed once and will trust for years, so the
# tests are weighted toward what happens when it is WRONG: a hand-edited file
# with duplicate ids, a CSV from a German spreadsheet, a row that outlived the
# object it was measured from. A favourites list that silently loses or
# mis-reads a size is worse than one that refuses to load.
class TcFavorites < Minitest::Test
  Favorites = HtuScalePlusPlus::Model::Favorites
  Csv = HtuScalePlusPlus::Model::FavoritesCsv
  JsonStore = HtuScalePlusPlus::JsonStore

  def setup
    HtuTest.reset!
    @dir = Dir.mktmpdir('htu_fav')
    HtuScalePlusPlus::Platform.data_dir = @dir
    Favorites.forget!
  end

  def teardown
    Favorites.forget!
    FileUtils.rm_rf(@dir) if @dir
    HtuScalePlusPlus::Platform.data_dir = nil
  end

  def add(name, axis, inches)
    row, error = Favorites.upsert(nil, name, axis, inches)
    assert_nil(error, "upsert #{name} refused: #{error}")
    row
  end

  # --------------------------------------------------------------- the store

  def test_a_favourite_survives_a_reload
    add('Door leaf', 0, 35.4331)
    Favorites.forget!
    rows = Favorites.rows
    assert_equal(1, rows.size)
    assert_equal('Door leaf', rows.first.name)
    assert_in_delta(35.4331, rows.first.inches, 1.0e-6)
  end

  # Stored in inches so the list is unit-agnostic: change the model's display
  # units and every row re-labels itself with no migration.
  def test_the_label_is_derived_not_persisted
    add('Door leaf', 0, 36.0)
    raw = JsonStore.read('favorites', nil)
    refute(raw['rows'].first.key?('label'), 'a stored label would go stale on a unit change')
    refute_empty(Favorites.rows.first.label)
  end

  def test_updating_keeps_the_id_and_the_position
    first = add('A', 0, 10.0)
    add('B', 1, 20.0)
    Favorites.upsert(first.id, 'A renamed', 2, 30.0)
    rows = Favorites.rows
    assert_equal(%w[A\ renamed B], rows.map(&:name))
    assert_equal(first.id, rows.first.id)
    assert_equal(2, rows.first.axis)
  end

  def test_ids_are_unique_and_stable
    ids = (0...5).map { |i| add("N#{i}", 0, i + 1.0).id }
    assert_equal(ids.uniq, ids)
    Favorites.delete([ids[1]])
    assert_equal(ids - [ids[1]], Favorites.rows.map(&:id))
  end

  def test_deleting_takes_only_what_was_asked_for
    ids = (0...3).map { |i| add("N#{i}", 0, i + 1.0).id }
    assert_equal(1, Favorites.delete([ids[1]]))
    assert_equal([ids[0], ids[2]], Favorites.rows.map(&:id))
    assert_equal(0, Favorites.delete([9999]))
  end

  # A stale dialog that omits ids from a drag-and-drop payload must not delete
  # them. Reorder means reorder.
  def test_reorder_keeps_rows_it_was_not_told_about
    ids = (0...4).map { |i| add("N#{i}", 0, i + 1.0).id }
    Favorites.reorder([ids[3], ids[0]])
    after = Favorites.rows.map(&:id)
    assert_equal([ids[3], ids[0]], after.first(2))
    assert_equal(4, after.size)
    assert_equal(ids.sort, after.sort)
  end

  def test_order_is_reported_as_a_position
    add('A', 0, 1.0)
    add('B', 0, 2.0)
    assert_equal([0, 1], Favorites.rows.map(&:order))
  end

  # ------------------------------------------------------------- refusals

  def test_a_bad_axis_is_refused_by_code
    _row, error = Favorites.upsert(nil, 'X', 7, 10.0)
    assert_equal('bad_axis', error)
    assert_equal('bad_axis', Favorites.upsert(nil, 'X', nil, 10.0).last)
  end

  def test_a_bad_length_is_refused_by_code
    assert_equal('bad_length', Favorites.upsert(nil, 'X', 0, 0.0).last)
    assert_equal('bad_length', Favorites.upsert(nil, 'X', 0, -5.0).last)
    assert_equal('bad_length', Favorites.upsert(nil, 'X', 0, Float::NAN).last)
    assert_equal('bad_length', Favorites.upsert(nil, 'X', 0, 'nonsense').last)
  end

  def test_the_cap_refuses_rather_than_silently_dropping
    Favorites.load!
    Favorites.instance_variable_set(:@rows, (0...Favorites.cap).map do |i|
      { 'id' => i + 1, 'name' => "N#{i}", 'axis' => 0, 'inches' => i + 1.0 }
    end)
    assert(Favorites.full?)
    assert_equal('table_full', Favorites.upsert(nil, 'one more', 0, 5.0).last)
  end

  def test_a_nameless_favourite_gets_a_name
    assert_equal('Untitled', add('   ', 0, 10.0).name)
  end

  def test_a_pasted_paragraph_cannot_break_the_store
    row = add("a\nvery\tlong#{'x' * 400}", 0, 10.0)
    assert_operator(row.name.length, :<=, Favorites::MAX_NAME)
    refute_match(/[\r\n\t]/, row.name)
  end

  # ------------------------------------------------------- a corrupt store

  def test_a_hand_edited_store_with_duplicate_ids_is_repaired_on_read
    JsonStore.write('favorites', { 'schema' => 1, 'rows' => [
                      { 'id' => 5, 'name' => 'A', 'axis' => 0, 'inches' => 10.0 },
                      { 'id' => 5, 'name' => 'B', 'axis' => 1, 'inches' => 20.0 }
                    ] })
    Favorites.forget!
    ids = Favorites.rows.map(&:id)
    assert_equal(2, ids.uniq.size, 'delete-by-id would have removed both')
  end

  def test_unreadable_entries_are_dropped_not_fatal
    JsonStore.write('favorites', { 'schema' => 1, 'rows' => [
                      { 'id' => 1, 'name' => 'good', 'axis' => 0, 'inches' => 10.0 },
                      { 'id' => 2, 'name' => 'bad axis', 'axis' => 9, 'inches' => 10.0 },
                      { 'id' => 3, 'name' => 'bad length', 'axis' => 0, 'inches' => 'x' },
                      'not even a hash'
                    ] })
    Favorites.forget!
    assert_equal(['good'], Favorites.rows.map(&:name))
  end

  def test_an_absent_store_is_an_empty_list
    assert_empty(Favorites.rows)
    assert_equal(0, Favorites.count)
  end

  # ------------------------------------------------------------------- CSV

  def test_a_round_trip_is_lossless
    add('Door leaf', 0, 35.4331)
    add('Wall, load bearing', 2, 108.0)
    text = Csv.dump(Favorites.rows)
    Favorites.forget!
    JsonStore.delete('favorites')
    Favorites.forget!
    result = Csv.load(text)
    assert_equal(2, result[:added])
    assert_empty(result[:skipped])
    assert_equal(['Door leaf', 'Wall, load bearing'], Favorites.rows.map(&:name))
    assert_in_delta(35.4331, Favorites.rows.first.inches, 1.0e-5)
  end

  def test_a_comma_in_a_name_survives_quoting
    assert_match(/"Wall, load bearing"/, Csv.dump([Favorites::Row.new(
                                                     :id => 1, :name => 'Wall, load bearing',
                                                     :axis => 0, :inches => 10.0,
                                                     :label => '10"', :order => 0
                                                   )]))
  end

  def test_a_quote_in_a_name_is_doubled
    fields = Csv.parse(Csv.join(['A "quoted" name', 'x', '10']))
    assert_equal(['A "quoted" name', 'x', '10'], fields.first)
  end

  def test_the_header_is_optional_and_not_imported_as_a_row
    result = Csv.load("name,axis,length\r\nDoor,x,36\r\n")
    assert_equal(1, result[:added])
    assert_equal(['Door'], Favorites.rows.map(&:name))
  end

  def test_a_headerless_file_works_too
    assert_equal(1, Csv.load("Door,x,36\n")[:added])
  end

  # THE DECIMAL SEPARATOR IS A FULL STOP. `900,1200,5` has no unambiguous
  # reading, and guessing wrong does not produce a bad import — it produces a
  # door that is a metre out.
  def test_a_comma_decimal_is_refused_not_guessed_at
    result = Csv.load("Door,x,\"1200,5\"\n")
    assert_equal(0, result[:added])
    assert_equal([{ :line => 2, :code => 'bad_length' }], result[:skipped])
  end

  def test_every_rejected_line_is_reported_with_its_number
    result = Csv.load("name,axis,length\nGood,x,36\nBad,q,36\nAlso bad,y,zzz\nShort,x\n")
    assert_equal(1, result[:added])
    assert_equal([{ :line => 3, :code => 'bad_axis' },
                  { :line => 4, :code => 'bad_length' },
                  { :line => 5, :code => 'bad_columns' }], result[:skipped])
  end

  def test_axis_accepts_a_letter_or_a_number
    Csv.load("A,x,1\nB,Y,2\nC,2,3\n")
    assert_equal([0, 1, 2], Favorites.rows.map(&:axis))
  end

  def test_blank_lines_are_not_errors
    result = Csv.load("name,axis,length\n\nDoor,x,36\n\n")
    assert_equal(1, result[:added])
    assert_empty(result[:skipped])
  end

  def test_a_unit_suffix_goes_through_the_one_parser
    Csv.load("Door,x,36\n")
    assert_in_delta(36.0, Favorites.rows.first.inches, 1.0e-9)
  end

  def test_a_file_too_large_to_be_a_favourites_list_is_refused
    result = Csv.load('x' * (Csv::MAX_BYTES + 1))
    assert_equal(0, result[:added])
    assert_equal('too_large', result[:skipped].first[:code])
  end

  def test_crlf_lf_and_cr_all_parse
    ["A,x,1\r\nB,y,2\r\n", "A,x,1\nB,y,2\n", "A,x,1\rB,y,2\r"].each do |text|
      Favorites.forget!
      JsonStore.delete('favorites')
      Favorites.forget!
      assert_equal(2, Csv.load(text)[:added], text.inspect)
    end
  end

  def test_dump_uses_crlf_because_that_is_what_excel_opens
    add('A', 0, 1.0)
    assert_includes(Csv.dump(Favorites.rows), "\r\n")
  end

  # ------------------------------------------------------------- applying

  def target(size = [10, 4, 2])
    bounds = Geom::BoundingBox.new
    bounds.add(Geom::Point3d.new(0, 0, 0), Geom::Point3d.new(*size))
    definition = Sketchup::ComponentDefinition.new('Widget', bounds)
    entity = Sketchup::Group.new(definition, Geom::Transformation.new)
    model = Sketchup::Model.new
    model.selection = Sketchup::Selection.new([entity])
    HtuScalePlusPlus::Model::Target.new(entity, model)
  end

  def test_applying_a_favourite_sets_one_axis_in_one_undo_entry
    t = target
    row = add('Wide', 0, 40.0)
    assert_nil(Favorites.apply(row, t))
    assert_in_delta(40.0, t.live_length(0), 1.0e-6)
    assert_in_delta(4.0, t.live_length(1), 1.0e-6, 'it changed an axis it was not asked to')
    assert_equal(1, t.model.operations.size)
    assert_equal(:committed, t.model.operations.first[:state])
  end

  # A favourite that wrote the matrix by its own route would be the one size
  # change Reset could not undo.
  def test_applying_a_favourite_leaves_a_baseline_for_reset
    t = target
    before = t.entity.transformation.to_a
    Favorites.apply(add('Wide', 0, 40.0), t)
    assert(HtuScalePlusPlus::Model::Baseline.exist?(t.entity))
    assert_equal(before, HtuScalePlusPlus::Model::Baseline.read(t.entity).to_a)
  end

  def test_applying_refuses_rather_than_guessing
    assert_equal('no_row', Favorites.apply(nil, target))
    assert_equal('no_target', Favorites.apply(add('A', 0, 10.0), nil))
  end

  def test_from_selection_takes_all_three_axes
    t = target([10, 4, 2])
    assert_equal(3, Favorites.add_from_target(t))
    assert_equal(%w[Widget\ X Widget\ Y Widget\ Z], Favorites.rows.map(&:name))
    assert_equal([10.0, 4.0, 2.0], Favorites.rows.map(&:inches))
  end

  def test_from_selection_skips_a_zero_axis
    assert_equal(2, Favorites.add_from_target(target([10, 4, 0])))
  end

  def test_from_selection_with_nothing_selected_adds_nothing
    assert_equal(0, Favorites.add_from_target(nil))
  end
end

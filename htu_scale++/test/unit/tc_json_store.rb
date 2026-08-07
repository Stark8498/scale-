# frozen_string_literal: true

require_relative '../support/su_stub'

# The favourites store (feature #13). The design chose a file over chunked
# registry writes because a partial registry write leaves an unparseable
# sequence of numbered keys with no way to tell which half is stale, while a
# file either replaces atomically or does not.
class TcJsonStore < Minitest::Test
  JsonStore = HtuScalePlusPlus::JsonStore

  def setup
    HtuTest.reset!
  end

  def test_round_trips_a_document
    rows = [{ 'id' => 1, 'name' => 'Door', 'inches' => 80.0 }]
    assert(JsonStore.write('favorites', :rows => rows))
    assert(JsonStore.exist?('favorites'))
    assert_equal({ 'rows' => rows }, JsonStore.read('favorites'))
  end

  def test_a_missing_document_returns_the_fallback
    refute(JsonStore.exist?('nothing_here'))
    assert_nil(JsonStore.read('nothing_here'))
    assert_equal([], JsonStore.read('nothing_here', []))
  end

  # 500 hand-entered favourites are worth more than a tidy directory, so a
  # corrupt file is renamed rather than deleted — a repaired .bad file is a
  # support answer.
  def test_corrupt_json_is_quarantined_not_deleted
    File.write(JsonStore.path('favorites'), '{ this is not json')
    assert_equal([], JsonStore.read('favorites', []))
    refute(File.exist?(JsonStore.path('favorites')))
    assert(File.exist?("#{JsonStore.path('favorites')}.bad"))
  end

  def test_a_failed_write_leaves_no_temp_file_behind
    JsonStore.write('favorites', :rows => [])
    before = Dir.glob(File.join(HtuScalePlusPlus::Platform.data_dir, '*'))
    # An object JSON cannot serialise.
    JsonStore.write('favorites', :bad => Object.new.instance_variable_set(:@x, nil))
    after = Dir.glob(File.join(HtuScalePlusPlus::Platform.data_dir, '*'))
    assert_empty(after.grep(/\.tmp\z/))
    assert_equal(before.sort, after.sort)
  end

  def test_a_previous_document_survives_a_failed_write
    JsonStore.write('favorites', :rows => ['keep me'])
    JsonStore.write('favorites', :bad => Float::NAN)
    assert_equal({ 'rows' => ['keep me'] }, JsonStore.read('favorites'))
  end

  def test_delete_removes_the_document
    JsonStore.write('scratch', :a => 1)
    assert(JsonStore.delete('scratch'))
    refute(JsonStore.exist?('scratch'))
    assert(JsonStore.delete('scratch'), 'deleting an absent store is not an error')
  end

  def test_the_store_name_cannot_escape_the_data_directory
    path = JsonStore.path('../../etc/passwd')
    assert_equal(HtuScalePlusPlus::Platform.data_dir, File.dirname(path))
    refute_includes(File.basename(path), '/')
  end

  def test_non_ascii_survives_the_round_trip
    JsonStore.write('favorites', :name => 'Cửa sổ 800×2100')
    assert_equal('Cửa sổ 800×2100', JsonStore.read('favorites')['name'])
  end
end

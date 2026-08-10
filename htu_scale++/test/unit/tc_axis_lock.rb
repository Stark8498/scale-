# frozen_string_literal: true

require_relative '../support/su_stub'

# One module decides what a lock means, because three parts read it and each of
# them was one `case` away from having its own opinion (D95).
class TcAxisLock < Minitest::Test
  AxisLock = HtuScalePlusPlus::Render::AxisLock

  def setup
    HtuTest.reset!
  end

  def test_only_x_y_and_z_are_locks
    assert_equal(0, AxisLock.axis('x'))
    assert_equal(1, AxisLock.axis('y'))
    assert_equal(2, AxisLock.axis('z'))
    assert_nil(AxisLock.axis('free'))
    assert_nil(AxisLock.axis('xyz'), 'uniform reaches every axis; it is not a lock')
  end

  # A token from a future version's settings, or a typo in a saved preference,
  # must show MORE rather than less. Hiding the tool is not a safe default.
  def test_anything_unrecognised_reads_as_no_lock
    [nil, '', 'X', 'oX', 'free ', 42].each do |token|
      refute(AxisLock.locked?(token), "#{token.inspect} was treated as a lock")
      assert_equal([0, 1, 2], AxisLock.visible_axes(token))
      assert_nil(AxisLock.face_range(token))
    end
  end

  # A Symbol is NOT an unrecognised token — everything here goes through to_s,
  # so :x and 'x' are the same lock. Settings only ever stores strings; this
  # says the normalisation is deliberate rather than accidental.
  def test_a_symbol_names_the_same_lock_as_its_string
    assert_equal(AxisLock.axis('z'), AxisLock.axis(:z))
    assert_equal(AxisLock.visible_axes('z'), AxisLock.visible_axes(:z))
  end

  def test_a_lock_shows_exactly_its_own_axis
    assert_equal([1], AxisLock.visible_axes('y'))
    assert_equal([0, 1, 2], AxisLock.visible_axes('free'))
    assert_equal([0, 1, 2], AxisLock.visible_axes('xyz'))
  end

  # The range has to line up with the handle enumeration: faces are 8 + axis*2
  # + side, and an off-by-one here silently selects an edge handle instead.
  def test_the_face_range_is_the_two_face_handles_of_that_axis
    assert_equal((8..9), AxisLock.face_range('x'))
    assert_equal((10..11), AxisLock.face_range('y'))
    assert_equal((12..13), AxisLock.face_range('z'))
    AxisLock::INDEX.each_value do |axis|
      range = AxisLock.face_range(%w[x y z][axis])
      assert_equal(2, range.to_a.size)
      range.each { |i| assert_equal(axis, (i - 8) / 2) }
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # WHAT AN AXIS LOCK MEANS ON SCREEN, in one place.
    #
    # Three parts read it — the handles, the dimensions and the axis triad — and
    # each of them was one `case` away from having its own opinion about which
    # tokens count and what happens on an unknown one. A HUD where the handles
    # agree the lock is on and the dimensions do not is worse than either
    # behaviour on its own.
    #
    # 'free' and 'xyz' are NOT locks for display purposes, and that is not an
    # oversight (D94). Under 'free' every handle drives its own axes; under
    # 'xyz' every handle scales all three about a fixed point that differs in
    # all three coordinates. In both, every handle and every dimension is a
    # distinct result. Only x, y and z collapse.
    #
    # Anything unrecognised — nil, '', a token from a future version's
    # settings — reads as no lock, which shows MORE rather than less. A typo in
    # a saved preference must not be able to hide the tool.
    module AxisLock
      INDEX = { 'x' => 0, 'y' => 1, 'z' => 2 }.freeze
      ALL = [0, 1, 2].freeze

      class << self
        # @return [Integer, nil] 0, 1, 2, or nil when nothing is locked
        def axis(token)
          INDEX[token.to_s]
        end

        def locked?(token)
          !axis(token).nil?
        end

        # @return [Array<Integer>] which axes may be drawn at all
        def visible_axes(token)
          a = axis(token)
          a.nil? ? ALL : [a].freeze
        end

        # The two face handles of the locked axis, as the index range the
        # handle enumeration uses; nil when nothing is locked.
        def face_range(token)
          a = axis(token)
          return nil if a.nil?

          base = 8 + (a * 2)
          (base..base + 1)
        end
      end
    end
  end
end

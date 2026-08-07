# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The `flags` bitmask, read through the THREE DOCUMENTED CONSTANTS and
    # nothing else.
    #
    # This module exists to stop the rest of the extension touching `flags`
    # directly, because two different things live in that integer and only one
    # of them is portable:
    #
    #   * modifier keys — CONSTRAIN_MODIFIER_MASK, COPY_MODIFIER_MASK,
    #     ALT_MODIFIER_MASK. Documented, and correct on both platforms.
    #   * mouse BUTTON state — documented as 1 on Windows and 2 on Mac for the
    #     same left-drag. We never read it. The tool tracks the button itself,
    #     from onLButtonDown / onLButtonUp, which cannot disagree with itself.
    #
    # The mapping follows SketchUp's OWN Scale tool, because a user who already
    # knows the native tool should not have to learn ours:
    #
    #   Shift  uniform scale        -> axis lock 'xyz'
    #   Ctrl   scale about centre   -> origin mode 'center'
    #   Alt    ignore the axis lock -> axis lock 'free'
    #
    # Modifiers OVERRIDE the persisted settings for the duration of one drag and
    # never write to them: a held key is a momentary act, and a tool that
    # silently rewrote the user's preference every time they pressed Shift would
    # be indistinguishable from a bug.
    module Modifiers
      NONE = { :uniform => false, :center => false, :free => false }.freeze

      class << self
        # @param flags [Integer] straight from a Tool callback
        # @return [Hash] frozen, so a caller cannot mutate the shared NONE
        def from_flags(flags)
          value = flags.to_i
          return NONE if value.zero?

          {
            :uniform => mask?(value, constrain_mask),
            :center => mask?(value, copy_mask),
            :free => mask?(value, alt_mask)
          }.freeze
        end

        def any?(mods)
          mods[:uniform] || mods[:center] || mods[:free]
        end

        # @return [Array(String, String)] the effective [axis_lock, origin_mode]
        #
        # Alt beats Shift when both are held: 'free' means "whatever the handle
        # itself implies", and a corner handle in 'free' with
        # uniform_from_corner already scales uniformly — so the pair is not
        # contradictory, merely redundant, and resolving toward the more
        # specific instruction is the least surprising rule.
        def apply(axis_lock, origin_mode, mods)
          lock = axis_lock
          lock = 'xyz' if mods[:uniform]
          lock = 'free' if mods[:free]
          [lock, mods[:center] ? 'center' : origin_mode]
        end

        # The three masks are constants published by SketchUp itself. They are
        # read through respond_to?-style guards rather than named directly at
        # load time so that a host that somehow lacks one degrades to "that
        # modifier does nothing" instead of failing to load the extension.
        def constrain_mask
          @constrain_mask ||= const_or(:CONSTRAIN_MODIFIER_MASK, 0)
        end

        def copy_mask
          @copy_mask ||= const_or(:COPY_MODIFIER_MASK, 0)
        end

        def alt_mask
          @alt_mask ||= const_or(:ALT_MODIFIER_MASK, 0)
        end

        def forget!
          @constrain_mask = nil
          @copy_mask = nil
          @alt_mask = nil
          self
        end

        def describe(mods)
          parts = []
          parts << 'uniform' if mods[:uniform]
          parts << 'centre' if mods[:center]
          parts << 'free' if mods[:free]
          parts.empty? ? 'none' : parts.join('+')
        end

        private

        def mask?(value, mask)
          !mask.zero? && (value & mask) == mask
        end

        def const_or(name, fallback)
          Object.const_defined?(name) ? Object.const_get(name).to_i : fallback
        end
      end
    end
  end
end

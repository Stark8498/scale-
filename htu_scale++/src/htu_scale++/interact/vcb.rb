# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # Feature #5: the measurement box.
    #
    # THE ONE THING TYPED TEXT MEANS DEPENDS ON WHAT IS HAPPENING, and getting
    # that wrong silently destroys geometry:
    #
    #   a dimension is ARMED -> the text is a LENGTH. "600" on a metric model
    #                           means 600 mm. One value sets the armed axis;
    #                           three separated by ';' set all three.
    #   a drag is IN PROGRESS -> the text is a FACTOR. "2" means twice as big,
    #                           which is what SketchUp's own Scale tool does and
    #                           therefore what the user's hands already expect.
    #                           Reading it as a length would resize a 4-foot
    #                           cabinet to two inches.
    #
    # Comma is never a separator: it is the decimal point in the locales most
    # likely to type three values, and `10,5` must stay one number.
    #
    # THERE IS NO LIVE ECHO, anywhere, by design. The API provides no
    # per-keystroke VCB access, and reconstructing keystrokes in onKeyDown needs
    # the undocumented VK_* values. `onUserText` fires on Enter and that is the
    # whole channel — so arming a dimension has to say so visibly (the label
    # gets a box) and in the status bar, because the VCB itself will show
    # nothing until the user types.
    module Vcb
      AXIS_NAMES = %w[X Y Z].freeze

      PROMPT = 'Type a length and press Enter, or three separated by ; — Esc to cancel'
      DRAG_PROMPT = 'Type a scale factor and press Enter'

      class << self
        # @param target [#live_length] duck-typed
        # @return [Boolean]
        def arm(axis, target)
          Sketchup.vcb_label = "#{AXIS_NAMES.fetch(axis, '?')} length"
          Sketchup.vcb_value = target ? Units.format(target.live_length(axis)) : ''
          Sketchup.status_text = "#{PLUGIN_NAME}: #{PROMPT}"
          true
        rescue StandardError => e
          Log.exception('Vcb.arm', e)
          false
        end

        def arm_drag
          Sketchup.vcb_label = 'Scale'
          Sketchup.vcb_value = ''
          true
        rescue StandardError => e
          Log.exception('Vcb.arm_drag', e)
          false
        end

        def clear
          Sketchup.vcb_label = ''
          Sketchup.vcb_value = ''
          true
        rescue StandardError => e
          Log.exception('Vcb.clear', e)
          false
        end

        # Turn typed text into the `lengths` array Solver.plan_from_lengths
        # wants: three slots, nil where the axis is to be left alone.
        #
        # @param axis [Integer] the armed axis, used when ONE value is typed
        # @return [Array<Float, nil>, nil] nil means "that is not a length",
        #   which the caller reports rather than guessing at
        def lengths_from(text, axis)
          values = Units.parse_multi(text)
          return nil if values.nil?
          return values if values.size == 3

          out = [nil, nil, nil]
          out[axis] = values.first
          out
        end

        # The drag flavour: one dimensionless multiplier applied to whichever
        # axes the grabbed handle drives.
        #
        # Measured against `#length`, the PRE-GESTURE size, not `#live_length`.
        # "2" typed mid-drag means twice the size the object was when the drag
        # started — the drag was the user looking, the number is the user
        # deciding. Multiplying the dragged size instead would make the answer
        # depend on how far the mouse happened to have travelled.
        #
        # @return [Array<Float, nil>, nil]
        def lengths_from_factor(text, target, axes)
          factor = Units.parse_factor(text)
          return nil if factor.nil? || target.nil?

          out = [nil, nil, nil]
          Array(axes).each { |i| out[i] = target.length(i) * factor }
          out
        end

        # Nothing typed is not an error — the user pressed Enter to move on.
        def blank?(text)
          text.nil? || text.to_s.strip.empty?
        end
      end
    end
  end
end

# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # The single throttle in front of view.invalidate.
    #
    # There is no HUD-only repaint path in the SketchUp API: view.invalidate
    # re-renders the WHOLE 3D scene. So every 6 logical pixels of mouse
    # movement would otherwise re-render the user's entire model on top of our
    # own layout pass — which is the one thing that could make HtuScalePlusPlus feel
    # worse than the native Scale tool (risk #7).
    #
    # The rule, and the reason it is not a blanket rate limit: a DISCRETE
    # reason is a state change the user is waiting to see (a hover lit up, a
    # mode switched, a drag applied) and is issued immediately, because a
    # 16 ms delay on a click reads as lag. A CONTINUOUS reason (the cursor
    # moved) is coalesced, because there will be another one along in a
    # millisecond and nothing was actually decided.
    module Repaint
      CONTINUOUS = %i[cursor].freeze

      class << self
        # @return [Boolean] whether invalidate was actually issued
        def request(view, reason = :frame)
          return false if view.nil?

          if CONTINUOUS.include?(reason) && !due?
            @pending = true
            return false
          end
          issue(view, reason)
        end

        # State changed discretely and the frame must be correct now — end of
        # a drag, tool activation, settings applied.
        def force(view, reason = :force)
          return false if view.nil?

          issue(view, reason)
        end

        # Emit a coalesced continuous request if one is waiting and the window
        # has passed. Called from the next event that reaches the tool, so a
        # cursor that stops moving still gets its final frame.
        def flush(view)
          return false unless @pending

          request(view, :flush)
        end

        def pending?
          @pending ? true : false
        end

        def last_reason
          @last_reason
        end

        def issued
          @issued || 0
        end

        def reset!
          @last_at = nil
          @pending = false
          @issued = 0
          @last_reason = nil
          self
        end

        # Test seam. Production never sets this; Perf.now is monotonic and
        # cannot be stubbed by moving the system clock.
        attr_writer :clock

        def now
          @clock ? @clock.call : Perf.now
        end

        private

        def due?
          return true if @last_at.nil?

          ((now - @last_at) * 1000.0) >= Metrics::REPAINT_MIN_MS
        end

        def issue(view, reason)
          view.invalidate
          @last_at = now
          @pending = false
          @issued = issued + 1
          @last_reason = reason
          true
        rescue StandardError => e
          Log.exception('Repaint.issue', e)
          false
        end
      end
    end
  end
end

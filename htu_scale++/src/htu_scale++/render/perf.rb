# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # Measures frame cost. Changes NOTHING.
    #
    # The design deliberately has no level-of-detail governor. A governor that
    # drops elements to hit a frame budget removes, at exactly the moment the
    # viewport is busiest, the handle the user was reaching for or the
    # dimension they were reading — and it does so nondeterministically, so the
    # bug report is "sometimes the handles vanish". Caps here are STATIC
    # (HANDLE_CAP, CIRCLE_SEGS, handle_set): the same model always draws the
    # same thing.
    #
    # So this module exists to answer "is it slow, and where", in the log and
    # the diagnostics panel, and to give risk #7 a number before the pet
    # toolbar is built on top of it.
    module Perf
      WINDOW = 60

      class << self
        def sample(ms)
          samples << ms.to_f
          samples.shift while samples.size > WINDOW
          ms
        end

        # Times a block and records it. Returns the block's value, so it can be
        # wrapped around a draw without restructuring the caller.
        def measure
          started = now
          result = yield
          sample((now - started) * 1000.0)
          result
        end

        def average
          return 0.0 if samples.empty?

          samples.reduce(:+) / samples.size
        end

        def worst
          samples.max || 0.0
        end

        def count
          samples.size
        end

        def reset!
          @samples = []
          self
        end

        def describe
          format('Perf: avg=%<avg>.1fms worst=%<worst>.1fms over %<n>d frames',
                 :avg => average, :worst => worst, :n => count)
        end

        # Monotonic: a wall clock can step backwards over a DST change or an
        # NTP correction and produce a negative frame time.
        # The name render/ knows the clock by. One implementation, at L0, so
        # that model/ can share it — see Platform.now.
        def now
          Platform.now
        end

        private

        def samples
          @samples ||= []
        end
      end
    end
  end
end

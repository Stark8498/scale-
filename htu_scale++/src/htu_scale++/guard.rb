# frozen_string_literal: true

module HtuScalePlusPlus
  # Wrap a ONE-SHOT callback: menu item, dialog callback, timer, observer body.
  #
  # Deliberately NOT used for draw. A draw callback that raises does so on every
  # frame, so swallowing it silently would log sixty identical lines a second
  # and leave the viewport half-painted forever. That case belongs to
  # DrawBreaker, which stops trying.
  #
  # @param label [String] what was being attempted, for the log line
  # @param fallback [Object] returned if the block raises
  def self.guard(label, fallback = nil)
    yield
  rescue StandardError => e
    Log.exception(label, e)
    fallback
  end

  # A per-key circuit breaker for repeating callbacks.
  #
  # The failure this exists for: one NaN coordinate reaches view.draw2d, the
  # call raises, and because draw runs every frame the user gets an unusable
  # viewport plus a log growing by megabytes a minute. After TRIP_AFTER
  # consecutive failures the key stops being attempted at all, which restores
  # the rest of the frame — everything drawn by the other keys keeps working.
  #
  # A key is re-armed only by an explicit reset!, which ModelBinding issues on
  # a selection change: new target, new chance.
  class DrawBreaker
    TRIP_AFTER = 3

    def initialize
      @failures = Hash.new(0)
      @reported = {}
    end

    def run(key)
      return nil if tripped?(key)

      result = yield
      @failures[key] = 0 if @failures[key].positive?
      result
    rescue StandardError => e
      note(key, e)
      nil
    end

    def tripped?(key)
      @failures[key] >= TRIP_AFTER
    end

    def failures(key = nil)
      key.nil? ? @failures.dup : @failures[key]
    end

    def reset!(key = nil)
      if key.nil?
        @failures.clear
        @reported.clear
      else
        @failures.delete(key)
        @reported.delete(key)
      end
      self
    end

    private

    # Log the first failure with detail and the trip once. The two in between
    # are silent: they carry no information the first one did not, and the
    # whole point is not to flood.
    def note(key, error)
      @failures[key] += 1
      count = @failures[key]
      if count == 1
        Log.exception("draw:#{key}", error)
      elsif count == TRIP_AFTER && !@reported[key]
        @reported[key] = true
        Log.error("draw:#{key} disabled after #{TRIP_AFTER} consecutive failures")
      end
      nil
    end
  end
end

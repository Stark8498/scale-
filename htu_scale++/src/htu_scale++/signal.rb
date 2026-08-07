# frozen_string_literal: true

module HtuScalePlusPlus
  # A minimal synchronous publish/subscribe channel.
  #
  # Why not Ruby's Observable: it requires including a module into the notifier,
  # which means Settings — a module of singleton methods — cannot use it, and it
  # lets one raising subscriber abort the notification of every later one. That
  # matters here because subscribers are Tool and Overlay callbacks: a raise
  # escaping into SketchUp's loop leaves the tool unusable.
  #
  # Contract: emit NEVER raises, subscribers are called in subscription order,
  # and a subscriber that raises is logged and skipped — the rest still run.
  class Signal
    def initialize(name = 'signal')
      @name = name.to_s
      @subs = {}
      @next_id = 0
    end

    attr_reader :name

    # @return [Integer] token for unsubscribe
    def subscribe(&block)
      raise ArgumentError, 'Signal#subscribe needs a block' unless block

      id = (@next_id += 1)
      @subs[id] = block
      id
    end

    def unsubscribe(id)
      !@subs.delete(id).nil?
    end

    def clear!
      @subs.clear
      self
    end

    def count
      @subs.size
    end

    # Snapshot the values before iterating: a subscriber is allowed to
    # subscribe or unsubscribe from inside its own callback (the settings
    # dialog does exactly that when it closes), and mutating the hash mid-walk
    # would raise RuntimeError.
    def emit(*args)
      @subs.values.each do |block|
        block.call(*args)
      rescue StandardError => e
        Log.exception("Signal(#{@name}) subscriber", e)
      end
      nil
    end
  end
end

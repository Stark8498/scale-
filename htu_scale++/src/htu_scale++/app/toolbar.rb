# frozen_string_literal: true

module HtuScalePlusPlus
  module App
    # The native toolbar.
    #
    # `#restore` is the whole subtlety. SketchUp remembers whether the user had
    # a toolbar open and where they put it, but only if you ASK — and asking
    # too early gets you a toolbar that appears every launch no matter how many
    # times the user closes it. The documented shape is: build it, then call
    # `restore` once, at the end of the load pass. Calling it twice, or on every
    # model change, re-shows a toolbar the user just dismissed.
    #
    # Since D43 removed the pet toolbar this is not decoration: together with
    # the menus it is one of only three routes to axis lock, origin mode, reset
    # and scale-to-parent.
    module Toolbar
      NAME = PLUGIN_NAME

      class << self
        attr_reader :toolbar

        def installed?
          !@toolbar.nil?
        end

        # @return [UI::Toolbar, nil]
        def install
          return @toolbar if @toolbar

          bar = UI::Toolbar.new(NAME)
          added = 0
          pending_separator = false
          Interact::Actions::TOOLBAR.each do |id|
            if id.nil?
              pending_separator = added.positive?
              next
            end

            cmd = Commands.command(id)
            next if cmd.nil?

            bar.add_separator if pending_separator
            pending_separator = false
            bar.add_item(cmd)
            added += 1
          end
          @toolbar = bar
          bar.restore
          bar
        rescue StandardError => e
          Log.exception('Toolbar.install', e)
          nil
        end

        def forget!
          @toolbar = nil
          self
        end
      end
    end
  end
end

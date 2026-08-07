# frozen_string_literal: true

module HtuScalePlusPlus
  module App
    # The Extensions ▸ HtuScalePlusPlus submenu.
    #
    # IDEMPOTENT, because SketchUp gives no way to remove a menu item. A
    # development reload that adds the submenu a second time leaves the user
    # with two of them for the rest of the session, and there is no recovery
    # short of restarting. The `@menu` guard is the only thing standing between
    # a reload and that.
    #
    # 'Extensions' rather than 'Plugins': both names resolve to the same menu,
    # 'Plugins' is the older spelling, and the menu is titled Extensions in
    # every version we support.
    module Menus
      PARENT = 'Extensions'

      class << self
        attr_reader :menu

        def installed?
          !@menu.nil?
        end

        # @return [Sketchup::Menu, nil]
        def install
          return @menu if @menu

          submenu = UI.menu(PARENT).add_submenu(PLUGIN_NAME)
          added = 0
          pending_separator = false
          Interact::Actions::MENU.each do |id|
            if id.nil?
              pending_separator = added.positive?
              next
            end

            cmd = Commands.command(id)
            next if cmd.nil?

            submenu.add_separator if pending_separator
            pending_separator = false
            submenu.add_item(cmd)
            added += 1
          end
          @menu = submenu
        rescue StandardError => e
          Log.exception('Menus.install', e)
          nil
        end

        def forget!
          @menu = nil
          self
        end
      end
    end
  end
end

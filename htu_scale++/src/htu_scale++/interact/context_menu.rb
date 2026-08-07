# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The right-click menu, built from the same registry as the toolbar.
    #
    # Two callers, one builder:
    #
    #   ScaleTool#getMenu — while our tool is active. This is the important
    #     one: the menu appears ON the object being scaled, so it carries the
    #     modes worth changing without moving the cursor away.
    #   UI.add_context_menu_handler — while any other tool is active, so a user
    #     who has selected a group can reach "Scale" without hunting for the
    #     toolbar. Deliberately ONE item there, not fifteen: SketchUp's context
    #     menu belongs to whatever tool the user is actually using, and an
    #     extension that dumps its whole feature list into it is the reason
    #     that menu is three screens long on a loaded install.
    module ContextMenu
      class << self
        # @param menu [Sketchup::Menu]
        # @param session [#target?] duck-typed
        # @return [Integer] how many items were added
        def build(menu, session)
          added = 0
          pending_separator = false
          Actions::CONTEXT.each do |id|
            if id.nil?
              pending_separator = added.positive?
              next
            end
            next unless Actions.enabled?(id, session)

            if pending_separator
              menu.add_separator
              pending_separator = false
            end
            add_item(menu, id, session)
            added += 1
          end
          added
        end

        # The out-of-tool entry point: one item, and only when the selection is
        # something we could actually scale.
        def build_global(menu, session)
          return 0 unless session.target?

          add_item(menu, :activate, session)
          1
        end

        # Installed once, at boot. Returns the handler so a development reload
        # can tell whether it already ran — SketchUp offers no way to remove a
        # context-menu handler, so adding it twice means every item appears
        # twice for the rest of the session.
        def install(&resolver)
          return false if @installed

          UI.add_context_menu_handler do |menu|
            HtuScalePlusPlus.guard('context menu') do
              session = resolver.call
              build_global(menu, session) if session
            end
          end
          @installed = true
        end

        def installed?
          @installed ? true : false
        end

        def forget!
          @installed = false
          self
        end

        private

        # Checked state goes through set_validation_proc rather than being
        # baked in when the item is created: SketchUp asks for it every time
        # the menu opens, and a baked-in tick is right once and stale after.
        def add_item(menu, id, session)
          action = Actions[id]
          item = menu.add_item(action.label) { Actions.invoke(id, session) }
          return item unless action.kind == :toggle || action.kind == :radio

          menu.set_validation_proc(item) do
            Actions.checked?(id, session) ? MF_CHECKED : MF_UNCHECKED
          end
          item
        end
      end
    end
  end
end

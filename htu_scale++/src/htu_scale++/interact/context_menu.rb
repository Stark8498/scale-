# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The right-click menu, built from the same registry as the toolbar — plus,
    # since D96, a section that exists only when the cursor is over a dimension
    # label.
    #
    # THE FAVOURITES LIVE HERE NOW. D85 withdrew the favourites dialog and the
    # settings dialog together, which left feature #13 with a working store, a
    # working applier and no way in. Asked for it back as a right-click on the
    # number itself, which is a better home than the dialog was: a favourite is
    # applied TO a dimension, and this is the only surface where the dimension
    # is already chosen. `Model::Favorites` was never withdrawn and needed no
    # changes — it is a JsonStore file, so the values survive a SketchUp restart
    # exactly as asked.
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
      # Favourites are listed inline up to this many, and in a submenu beyond
      # it. NOT a cap: with the dialog withdrawn this menu is the only surface
      # the store has, so a row that did not fit would be a row the user could
      # never see or delete again. Every row is always reachable; only the
      # shape changes.
      MENU_INLINE = 12

      # How many rows one Del... dialog offers. A 500-row inputbox is not a
      # dialog; the title says when there are more, and deleting what is shown
      # reveals the next batch.
      DEL_FIELDS = 20
      KEEP = 'Keep'
      DROP = 'Delete'
      DEL_TITLE = 'Delete favourite sizes'

      class << self
        # @param menu [Sketchup::Menu]
        # @param session [#target?] duck-typed
        # @param point [Array(Float,Float), nil] cursor in LP, so the menu can
        #   tell whether it was opened ON a dimension label
        # @return [Integer] how many items were added
        def build(menu, session, point = nil)
          # A RIGHT-CLICK ON A NUMBER IS ABOUT THAT NUMBER (D97). The menu that
          # opens on a dimension label carries the label's own properties and
          # nothing else — no axis lock, no origin mode, no reset. Those are
          # about the object, and the object is one click away in any direction.
          #
          # Returning early rather than appending is the whole change: a menu
          # that answered "what is under the cursor" AND "what could I do to the
          # selection" answered neither question first.
          added = dimension_section(menu, session, point)
          return added if added.positive?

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

        # The dimension under the cursor, or nil. Right-clicking anywhere else
        # gets the plain menu — the favourites are about a specific number and
        # offering them with no number chosen would be a list that does nothing.
        def dim_at(session, point)
          return nil if point.nil?

          entry = session.layout.registry.hit(point[0], point[1])
          return nil if entry.nil? || entry.kind != :dim_label

          entry.payload
        rescue StandardError => e
          Log.exception('ContextMenu.dim_at', e)
          nil
        end

        private

        # @return [Integer] items added
        def dimension_section(menu, session, point)
          dim = dim_at(session, point)
          return 0 if dim.nil?

          added = favourites(menu, session, dim)
          menu.add_separator if added.positive?
          added += add_dialog_item(menu, session, dim)
          added += delete_dialog_item(menu)
          menu.add_separator
          added += text_size_section(menu, session)
          added
        end

        # Applying writes to the axis the user RIGHT-CLICKED, not to the axis
        # the favourite was saved on. A saved 550 is a length, and the whole
        # point of the gesture is that the user already picked which dimension
        # it goes on.
        def favourites(menu, session, dim)
          rows = Model::Favorites.rows
          return 0 if rows.empty?

          if rows.size <= MENU_INLINE
            rows.each { |row| apply_entry(menu, session, dim, row) }
          else
            sub = menu.add_submenu('Favourite sizes')
            rows.each { |row| apply_entry(sub, session, dim, row) }
          end
          rows.size <= MENU_INLINE ? rows.size : 1
        end

        def apply_entry(menu, session, dim, row)
          menu.add_item(row.label.to_s) do
            HtuScalePlusPlus.guard('favourite apply') do
              on_axis = Model::Favorites::Row.new(:id => row.id, :name => row.name,
                                                  :axis => dim.axis, :inches => row.inches,
                                                  :label => row.label, :order => row.order)
              Model::Favorites.apply(on_axis, session.target)
            end
          end
        end

        # `Add...` and `Del...` — dialogs, and named with the ellipsis that says
        # so (D98). Both take SEVERAL sizes at a time: adding one favourite per
        # trip through a context menu is the interaction the store's own 500-row
        # cap says nobody wants.
        #
        # UI.inputbox, not an HtmlDialog. The favourites HtmlDialog is what D85
        # withdrew, and this is a prompt rather than a manager: no HTML, no CSS,
        # no dialog host, native on both platforms, and it cannot be left open
        # to go stale against a model that changed underneath it.
        def add_dialog_item(menu, _session, dim)
          menu.add_item('Add...') do
            HtuScalePlusPlus.guard('favourite add') do
              # L5 may not name L6. The hook is injected by App::Boot, and the
              # context is how the window learns which dimension was clicked.
              Actions.dialogs[:open].call(:add_sizes, :axis => dim.axis)
            end
          end
          1
        end

        # One row per favourite, each a Keep/Delete dropdown, so several go in
        # one trip. Shown in user order and capped at DEL_FIELDS per opening —
        # a 500-row inputbox is not a dialog. The cap is in the TITLE, and
        # deleting what is shown reveals the rest.
        def delete_dialog_item(menu)
          return 0 if Model::Favorites.count.zero?

          menu.add_item('Del...') do
            HtuScalePlusPlus.guard('favourite delete') { run_delete_dialog }
          end
          1
        end

        def run_delete_dialog
          rows = Model::Favorites.rows.first(DEL_FIELDS)
          return false if rows.empty?

          prompts = rows.map { |row| row.label.to_s }
          answer = UI.inputbox(prompts, Array.new(rows.size, KEEP),
                               Array.new(rows.size, "#{KEEP}|#{DROP}"),
                               delete_title)
          return false if answer == false || answer.nil?

          doomed = rows.each_with_index.reject { |_row, i| answer[i] != DROP }.map { |r, _| r.id }
          Model::Favorites.delete(doomed) if doomed.any?
          true
        end

        def delete_title
          total = Model::Favorites.count
          return DEL_TITLE if total <= DEL_FIELDS

          "#{DEL_TITLE} (first #{DEL_FIELDS} of #{total})"
        end

        # dim_text_size lost its only surface at D85 too, and it is the one
        # setting whose effect is entirely on the thing being right-clicked.
        def text_size_section(menu, session)
          sub = menu.add_submenu('Text size')
          %w[small medium large].each do |token|
            item = sub.add_item(token.capitalize) do
              HtuScalePlusPlus.guard('text size') do
                Settings.dim_text_size = token
                session.invalidate(:text)
              end
            end
            sub.set_validation_proc(item) do
              Settings.dim_text_size == token ? MF_CHECKED : MF_UNCHECKED
            end
          end
          1
        end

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

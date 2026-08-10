# frozen_string_literal: true

module HtuScalePlusPlus
  module Dialogs
    # The `Add...` window: type a size, press Add, watch it join the list, press
    # OK when done (D99).
    #
    # It replaced a `UI.inputbox` that took a comma-separated line, and the
    # difference is not cosmetic. An inputbox tells you nothing until it closes:
    # a typo in the fourth of six sizes is discovered afterwards, in a
    # messagebox, with the other five already saved and no way to see which. Add
    # one at a time and every entry is confirmed — or refused — while the field
    # still has the text in it.
    #
    # THIS IS NOT THE MANAGER D85 WITHDREW. It adds; it does not reorder, import,
    # export or rename. `Del...` is still its own thing on the context menu. A
    # window that does one job can be closed without wondering what it left half
    # done.
    module AddSizesDialog
      KIND = :add_sizes

      class << self
        # The axis of the dimension that was right-clicked, handed down by
        # Dialogs::Host at open time. It is BOOKKEEPING, not behaviour: since
        # D96 a favourite applies to whichever axis the user right-clicks, so
        # this only decides what the row says it was saved against. Defaults to
        # X rather than raising when the window is opened some other way.
        attr_writer :context

        def axis
          value = @context.is_a?(Hash) ? @context[:axis] : @context
          value = value.to_i if value.respond_to?(:to_i)
          Model::Favorites::AXES.include?(value) ? value : 0
        end

        def forget!
          @context = nil
          self
        end

        def callbacks
          {
            'ps_sizes_state' => ->(_args) { state },
            'ps_sizes_add' => ->(args) { add(args) }
          }
        end

        # @return [Hash] the whole list every time, never a delta. The page
        #   renders what Ruby says and holds no model of its own, so a refused
        #   entry cannot leave a row on screen that is not in the store.
        def state
          { 'rows' => rows, 'axis' => axis }
        end

        # One size, one answer. `ok` false means the text could not be read as a
        # length; `duplicate` means it is already in the list, which is not an
        # error — the user asked for it to be there and it is there.
        def add(args)
          text = args['text'].to_s.strip
          return state.merge('ok' => false, 'reason' => 'empty') if text.empty?

          inches = Units.parse(text)
          return state.merge('ok' => false, 'reason' => 'unreadable') if inches.nil?
          return state.merge('ok' => true, 'duplicate' => true) if saved?(inches)

          _row, error = Model::Favorites.upsert(nil, text, axis, inches)
          return state.merge('ok' => false, 'reason' => error) unless error.nil?

          state.merge('ok' => true, 'added' => text)
        end

        private

        def rows
          Model::Favorites.rows.map do |row|
            { 'id' => row.id, 'label' => row.label.to_s, 'inches' => row.inches.to_f }
          end
        end

        def saved?(inches)
          Model::Favorites.rows.any? { |row| (row.inches.to_f - inches).abs < 1.0e-6 }
        end
      end
    end
  end
end

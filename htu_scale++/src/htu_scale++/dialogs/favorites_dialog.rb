# frozen_string_literal: true

module HtuScalePlusPlus
  module Dialogs
    # The favourites page's Ruby half.
    #
    # Every handler is a thin translation between the wire contract (§5.8) and
    # `Model::Favorites` — the store owns the cap, the ids, the ordering and the
    # validation, and this owns none of it. A second opinion about what a valid
    # favourite is would be a second thing to keep in step with the CSV
    # importer, which goes through the same `upsert`.
    #
    # `value` arrives as a STRING and is parsed by `Units.parse`, so the user can
    # type "900mm" into the dialog while the model is set to inches. The page
    # never parses a length; it never even knows what unit is in force.
    module FavoritesDialog
      class << self
        # @return [Hash{String=>Proc}] JS -> Ruby, merged into Host's common set
        def callbacks
          {
            'ps_favorites_list' => ->(_a) { list },
            'ps_favorites_upsert' => ->(a) { upsert(a) },
            'ps_favorites_delete' => ->(a) { delete(a) },
            'ps_favorites_reorder' => ->(a) { reorder(a) },
            'ps_favorites_apply' => ->(a) { apply(a) },
            'ps_favorites_add_from_selection' => ->(_a) { add_from_selection },
            'ps_favorites_import_csv' => ->(_a) { import },
            'ps_favorites_export_csv' => ->(_a) { export },
            'ps_reference_list' => ->(_a) { reference },
            'ps_apply_length' => ->(a) { apply_length(a) }
          }
        end

        def list
          { 'rows' => Model::Favorites.rows.map(&:to_h_wire), 'cap' => Model::Favorites.cap }
        end

        def upsert(args)
          inches = Units.parse(args['value'])
          return refuse('bad_length') if inches.nil?

          row, error = Model::Favorites.upsert(args['id'], args['name'], args['axis'], inches)
          return refuse(error) if error

          { 'id' => row.id, 'row' => row.to_h_wire, 'error' => nil }.merge(list)
        end

        def delete(args)
          Model::Favorites.delete(args['ids'])
          list
        end

        def reorder(args)
          Model::Favorites.reorder(args['ids'])
          list
        end

        def apply(args)
          row = Model::Favorites.find(args['id'])
          reason = Model::Favorites.apply(row, target)
          announce(reason)
          { 'reason' => reason }
        end

        def add_from_selection
          added = Model::Favorites.add_from_target(target)
          list.merge('added' => added)
        end

        # Set one axis of the current target to a typed length, from the page's
        # own entry field. It goes through the store's apply so a typed length
        # and an applied favourite cannot behave differently.
        def apply_length(args)
          inches = Units.parse(args['value'])
          return refuse('bad_length') if inches.nil?

          axis = args['axis'].to_i
          return refuse('bad_axis') unless [0, 1, 2].include?(axis)

          row = Model::Favorites::Row.new(:id => 0, :name => 'Set Size', :axis => axis,
                                          :inches => inches, :label => Units.format(inches),
                                          :order => 0)
          reason = Model::Favorites.apply(row, target)
          announce(reason)
          { 'reason' => reason }
        end

        def reference
          rows = Model::ReferenceDims.rows(target)
          { 'rows' => rows.map { |r| Host.wire(r) } }
        end

        # ------------------------------------------------------------- CSV

        # Ruby owns the file dialogs. A page cannot open one, and a path typed
        # into a text field is a support call.
        def import
          path = UI.openpanel('Import favourite dimensions', '', 'CSV Files|*.csv||')
          return { 'cancelled' => true } if path.nil? || path.to_s.empty?

          result = Model::FavoritesCsv.load(read(path))
          warn_about(result)
          { 'added' => result[:added], 'skipped' => Host.wire(result[:skipped]) }.merge(list)
        rescue StandardError => e
          Log.exception('FavoritesDialog.import', e)
          refuse('unreadable')
        end

        def export
          path = UI.savepanel('Export favourite dimensions', '', 'favorites.csv')
          return { 'cancelled' => true } if path.nil? || path.to_s.empty?

          path = "#{path}.csv" unless path.to_s.downcase.end_with?('.csv')
          File.write(path, Model::FavoritesCsv.dump(Model::Favorites.rows), :mode => 'wb')
          { 'path' => path }
        rescue StandardError => e
          Log.exception('FavoritesDialog.export', e)
          refuse('write_failed')
        end

        private

        def target
          session = Host.session
          session && session.target
        end

        def read(path)
          File.read(path, :mode => 'r:BOM|UTF-8')
        end

        # ONE of the two message boxes in the whole extension (§7). A CSV that
        # half imported is the one case where a status line is not enough: the
        # user is about to trust a list that is missing rows, and they have to
        # be told which lines before they close the file they imported from.
        def warn_about(result)
          skipped = result[:skipped]
          return if skipped.nil? || skipped.empty?

          UI.messagebox(
            "#{PLUGIN_NAME}: imported #{result[:added]}, skipped #{skipped.size}.\n\n" \
            "#{skipped.first(12).map { |s| "line #{s[:line]}: #{s[:code]}" }.join("\n")}" \
            "#{skipped.size > 12 ? "\n…and #{skipped.size - 12} more" : ''}"
          )
        rescue StandardError
          nil
        end

        def announce(reason)
          Sketchup.status_text =
            if reason.nil?
              "#{PLUGIN_NAME}: applied."
            else
              "#{PLUGIN_NAME}: #{REASONS[reason] || reason}"
            end
        rescue StandardError
          nil
        end

        def refuse(code)
          { 'ok' => false, 'error' => code }
        end
      end

      REASONS = {
        'no_row' => 'that favourite is gone.',
        'no_target' => 'select one group or component first.',
        'busy' => 'finish the current drag first.',
        'degenerate' => 'that size is too small to apply.',
        'bad_length' => 'that is not a length.',
        'bad_axis' => 'that is not an axis.',
        'failed' => 'could not apply that.'
      }.freeze
    end
  end
end

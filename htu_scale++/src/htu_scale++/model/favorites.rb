# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Feature #13 — named dimensions the user keeps and applies with one click.
    #
    # ONE STORE, ONE CAP. The slices had a registry chunked across several
    # preference keys, a JSON blob setting and a separate max; all three are
    # gone. This is a single `JsonStore` file with `Metrics::FAVORITES_CAP`
    # rows. A preference-backed store was never viable — Windows caps a registry
    # value's length, and 500 rows do not fit.
    #
    # STORED IN INCHES, always. An inch is the only length unit SketchUp's API
    # speaks natively, so the store is unit-agnostic: change the model's display
    # units and every favourite re-labels itself without a migration. The
    # `label` on a Row is derived at read time and never persisted, for exactly
    # that reason.
    module Favorites
      STORE = 'favorites'
      SCHEMA = 1
      # Names go into a dialog list and a CSV column. Long enough for "Standard
      # door leaf width", short enough that a pasted paragraph cannot make the
      # store unreadable.
      MAX_NAME = 80
      AXES = [0, 1, 2].freeze

      Row = Struct.new(:id, :name, :axis, :inches, :label, :order,
                       :keyword_init => true) do
        def to_h_wire
          { 'id' => id, 'name' => name, 'axis' => axis, 'inches' => inches,
            'label' => label, 'order' => order }
        end
      end

      class << self
        def cap
          Metrics::FAVORITES_CAP
        end

        # @return [Array<Row>] in user order, always a fresh array
        def rows
          load!
          @rows.each_with_index.map { |r, i| decorate(r, i) }
        end

        def count
          load!
          @rows.size
        end

        def full?
          count >= cap
        end

        def find(id)
          load!
          index = index_of(id)
          index.nil? ? nil : decorate(@rows[index], index)
        end

        # Create or update. Returns [Row, nil] or [nil, error_code].
        #
        # Error codes are the dialog's vocabulary, not sentences: the wording
        # belongs to the surface that shows it, and this is called from the CSV
        # importer too, which reports a line number instead of a toast.
        def upsert(id, name, axis, inches)
          load!
          axis = coerce_axis(axis)
          return [nil, 'bad_axis'] if axis.nil?
          return [nil, 'bad_length'] unless usable_length?(inches)

          index = id.nil? ? nil : index_of(id)
          return [nil, 'table_full'] if index.nil? && full?

          index = insert_blank if index.nil?
          write_row(index, name, axis, inches)
          save!
          [decorate(@rows[index], index), nil]
        rescue StandardError => e
          Log.exception('Favorites.upsert', e)
          [nil, 'store_failed']
        end

        # @param ids [Array<Integer>]
        # @return [Integer] how many were actually removed
        def delete(ids)
          load!
          wanted = Array(ids).map(&:to_i)
          before = @rows.size
          @rows.reject! { |r| wanted.include?(r['id']) }
          removed = before - @rows.size
          save! if removed.positive?
          removed
        rescue StandardError => e
          Log.exception('Favorites.delete', e)
          0
        end

        # Reorder to the given id sequence. Ids the caller forgot keep their
        # relative order and go to the end, so a stale dialog cannot delete rows
        # by omitting them from a drag-and-drop payload.
        def reorder(ids)
          load!
          wanted = Array(ids).map(&:to_i)
          ranked = @rows.sort_by do |r|
            at = wanted.index(r['id'])
            [at.nil? ? 1 : 0, at || 0]
          end
          @rows = ranked
          save!
          rows
        rescue StandardError => e
          Log.exception('Favorites.reorder', e)
          rows
        end

        # The three live lengths of the current target, added as three rows.
        # @return [Integer] how many were added
        def add_from_target(target)
          return 0 if target.nil? || !target.valid?

          base = target.name
          base = 'Selection' if base.nil? || base.empty?
          added = 0
          target.live_lengths.each_with_index do |inches, axis|
            next unless usable_length?(inches)

            _row, error = upsert(nil, "#{base} #{axis_name(axis)}", axis, inches)
            break if error == 'table_full'

            added += 1 if error.nil?
          end
          added
        end

        # Apply a favourite to a target: one axis, one length, one undo entry.
        # @return [nil, String] nil on success, otherwise a reason code
        #
        # EXACTLY the path a typed size takes — `ParentFit.centre_grip`, then
        # `Solver.plan_from_lengths`, then one `Applier.transaction` that
        # remembers the baseline before it writes. Not because the code is
        # shorter that way, but because a favourite that wrote the matrix by its
        # own route would be the one size change Reset could not undo and the
        # degenerate-scale clamp never saw.
        def apply(row, target)
          return 'no_row' if row.nil?
          return 'busy' if Applier.busy?
          return 'no_target' if target.nil? || !target.valid?

          lengths = target.live_lengths
          lengths[row.axis] = row.inches
          grip = ParentFit.centre_grip(target)
          plan = Solver.plan_from_lengths(grip, target.box, target.axis_lens, lengths)
          return 'degenerate' if plan.nil?

          commit(target, plan, row) ? nil : 'failed'
        rescue StandardError => e
          Log.exception('Favorites.apply', e)
          'failed'
        end

        def axis_name(axis)
          %w[X Y Z][axis] || '?'
        end

        # Test seam and development reload.
        def forget!
          @rows = nil
          @next_id = nil
          self
        end

        def load!
          return self if @rows

          data = JsonStore.read(STORE, nil)
          @rows = data.is_a?(Hash) ? sanitize(data['rows']) : []
          @next_id = (@rows.map { |r| r['id'].to_i }.max || 0) + 1
          self
        end

        private

        def save!
          JsonStore.write(STORE, { 'schema' => SCHEMA, 'rows' => @rows })
        end

        def sanitize(raw)
          return [] unless raw.is_a?(Array)

          out = []
          raw.each do |entry|
            next unless entry.is_a?(Hash)

            axis = coerce_axis(entry['axis'])
            inches = entry['inches']
            next if axis.nil? || !usable_length?(inches)

            out << { 'id' => entry['id'].to_i, 'name' => clean_name(entry['name']),
                     'axis' => axis, 'inches' => inches.to_f }
            break if out.size >= cap
          end
          renumber(out)
        end

        # A store hand-edited into duplicate ids would make delete-by-id remove
        # two rows at once. Repair on read rather than defending on every use.
        def renumber(list)
          seen = {}
          next_free = (list.map { |r| r['id'].to_i }.max || 0) + 1
          list.each do |row|
            id = row['id'].to_i
            if id < 1 || seen.key?(id)
              id = next_free
              next_free += 1
            end
            seen[id] = true
            row['id'] = id
          end
          list
        end

        def insert_blank
          @rows << { 'id' => claim_id, 'name' => '', 'axis' => 0, 'inches' => 0.0 }
          @rows.size - 1
        end

        def write_row(index, name, axis, inches)
          @rows[index]['name'] = clean_name(name)
          @rows[index]['axis'] = axis
          @rows[index]['inches'] = inches.to_f
        end

        def claim_id
          id = @next_id
          @next_id += 1
          id
        end

        def index_of(id)
          wanted = id.to_i
          @rows.index { |r| r['id'] == wanted }
        end

        def decorate(raw, index)
          Row.new(:id => raw['id'], :name => raw['name'], :axis => raw['axis'],
                  :inches => raw['inches'], :label => Units.format(raw['inches']),
                  :order => index)
        end

        def clean_name(value)
          name = value.to_s.gsub(/[\r\n\t]+/, ' ').strip
          name = name[0, MAX_NAME] if name.length > MAX_NAME
          name.empty? ? 'Untitled' : name
        end

        def coerce_axis(value)
          axis = value.is_a?(Numeric) ? value.to_i : Integer(value.to_s, 10)
          AXES.include?(axis) ? axis : nil
        rescue StandardError
          nil
        end

        def usable_length?(inches)
          inches.is_a?(Numeric) && inches.to_f.finite? &&
            inches.to_f > Metrics::MIN_EXTENT_IN
        end

        def commit(target, plan, row)
          Applier.transaction(target.model, "#{PLUGIN_NAME} #{row.name}") do
            target.refresh_t0!
            Baseline.remember(target.entity, target.t0)
            target.entity.transformation = Applier.compose(target, plan)
            true
          end
        end
      end
    end
  end
end

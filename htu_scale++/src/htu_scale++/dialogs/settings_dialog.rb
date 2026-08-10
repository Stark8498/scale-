# frozen_string_literal: true

module HtuScalePlusPlus
  module Dialogs
    # The settings page's Ruby half: turn `Settings.defs` into something a form
    # can render, and take a form's answers back.
    #
    # THE SCHEMA IS THE PAGE. Nothing here lists the eighteen keys, and the HTML
    # lists none of them either — the form is built in JS from what this hands
    # over. A hand-written form is a nineteenth place a key can be forgotten,
    # and `tc_settings_audit` cannot see into HTML.
    #
    # Which is also why `schema_version` is hidden: it is a migration marker, it
    # is not a preference, and a spinner labelled "Schema version" is an
    # invitation to break the store.
    module SettingsDialog
      HIDDEN = %i[schema_version].freeze

      # Sentences, keyed by setting. The schema knows a key's type and range;
      # only a human knows why anyone would change it. Missing is allowed — the
      # page falls back to the humanised name.
      HELP = {
        :axis_lock => 'Which axes a drag may change. Hold Shift during a drag to ' \
                      'scale uniformly without changing this.',
        :uniform_from_corner => 'Corner handles scale all three axes together.',
        :origin_mode => 'Which point stays put while you drag. Hold Ctrl during a ' \
                        'drag to scale about the centre.',
        :show_dimensions => 'Draw the three axis dimension lines and their labels.',
        :dim_text_size => 'Label size. Small is 12 logical pixels, large is 19.',
        :handles_visible => 'Draw the grab handles.',
        :handle_set => 'Corners only, the six face centres only, corners plus ' \
                       'face centres, or all 26.',
        :tooltips_visible => 'Show the hint that a dimension label can be typed into.',
        :snap_enabled => 'Round every drag to a fixed increment.',
        :snap_increment => 'The increment to round to. Leave at zero to follow the ' \
                           "model's own units.",
        :snap_to_reference => 'Also snap to the sizes of nearby objects.',
        :reference_dims_enabled => 'Measure nearby objects, so a drag can snap to their ' \
                                   'sizes and the favourites list can offer them.',
        :parent_fit_mode => 'Stretch fills the parent on every axis; fit keeps the ' \
                            'shape and stays inside; fill keeps the shape and covers.',
        :parent_fit_axes => 'Which axes Scale to Parent may change.',
        :replace_native_scale_tool => 'Choosing SketchUp\'s Scale tool opens this one ' \
                                      'instead. A selection this extension cannot ' \
                                      'scale — loose geometry, several objects, a ' \
                                      'locked group — still gets the native tool.',
        :overlay_enabled_default => 'Whether the silhouette overlay starts switched on ' \
                                    'for a newly opened model.',
        :log_level => 'How much detail goes to the log.',
        :log_to_file => 'Write the log to disk. Off by default.'
      }.freeze

      class << self
        # @return [Array<Hash>] one entry per visible key, in schema order
        def fields
          Settings.defs.map { |name, d| field(name, d) }.compact
        end

        # @return [Hash{String=>Object}] name -> current value, wire types only
        def snapshot
          out = {}
          Settings.defs.each_key { |name| out[name.to_s] = Settings.get(name) }
          out
        end

        # The whole page state in one reply, so a fresh dialog paints from a
        # single round trip rather than a field at a time.
        def describe
          { 'fields' => fields, 'values' => snapshot, 'units' => units }
        end

        # @param args [Hash] name -> value, as JSON delivered it
        # @return [Hash] :invalid names that were refused, plus the new snapshot
        #
        # A refusal is REPORTED, never silently coerced. `Settings.set` already
        # clamps and falls back to the default for a value it cannot read, so
        # without this comparison the page would show the user's number, the
        # store would hold a different one, and neither would be wrong enough to
        # notice until a drag behaved oddly.
        def write(args)
          invalid = []
          each_writable(args) do |name, value|
            Settings.set(name, value)
            invalid << name.to_s unless accepted?(name, value)
          end
          { 'invalid' => invalid, 'settings' => snapshot }
        end

        def reset
          Settings.reset!
          { 'settings' => snapshot }
        end

        # What the model is currently measuring in, so the page can say
        # "1200 mm" in its placeholder instead of guessing.
        def units
          { 'label' => Units.format(1.0), 'zero' => Units.format(0.0) }
        rescue StandardError
          { 'label' => '1"', 'zero' => '0"' }
        end

        private

        def each_writable(args)
          return unless args.is_a?(Hash)

          args.each do |raw, value|
            name = raw.to_s.to_sym
            next unless Settings.key?(name)
            next if HIDDEN.include?(name)

            yield(name, value)
          end
        end

        # A length is stored as inches but typed as text, so "equal" has to be
        # asked numerically and with a tolerance; everything else compares
        # exactly, because an enum that silently fell back to its default is
        # precisely what this is here to catch.
        def accepted?(name, wanted)
          got = Settings.get(name)
          return true if got == wanted

          d = Settings.defs[name]
          return numeric_match?(got, wanted) if d && %i[length float int].include?(d[:type])

          false
        end

        def numeric_match?(got, wanted)
          left = Float(got)
          right = wanted.is_a?(String) ? Units.parse(wanted) : Float(wanted)
          return false if right.nil?

          (left - right).abs < 1.0e-6
        rescue StandardError
          false
        end

        def field(name, d)
          return nil if HIDDEN.include?(name)

          { 'name' => name.to_s, 'type' => d[:type].to_s, 'label' => humanise(name),
            'help' => HELP[name].to_s, 'default' => d[:default],
            'values' => Array(d[:values]).map(&:to_s), 'group' => group_of(name) }
        end

        # Four groups, so an eighteen-field form reads as four short ones. The
        # order matches the order a user meets the features in: how a drag
        # behaves, what is drawn, what it snaps to, and the housekeeping.
        #
        # `replace_native_scale_tool` sits in Scaling rather than Diagnostics
        # because it is the first thing that happens to the user, not a
        # maintenance switch — it decides which tool the Scale button opens.
        def group_of(name)
          case name
          when :axis_lock, :uniform_from_corner, :origin_mode,
               :parent_fit_mode, :parent_fit_axes, :replace_native_scale_tool
            'Scaling'
          when :show_dimensions, :dim_text_size, :handles_visible, :handle_set,
               :tooltips_visible, :overlay_enabled_default
            'Display'
          when :snap_enabled, :snap_increment, :snap_to_reference, :reference_dims_enabled
            'Snapping'
          else
            'Diagnostics'
          end
        end

        def humanise(name)
          name.to_s.split('_').each_with_index.map do |word, i|
            i.zero? ? word.capitalize : word
          end.join(' ')
        end
      end
    end
  end
end

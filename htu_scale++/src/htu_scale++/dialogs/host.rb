# frozen_string_literal: true

require 'json' # plain require: stdlib, not an intra-extension file

module HtuScalePlusPlus
  module Dialogs
    # ONE host, two dialogs, one contract (§5.8).
    #
    # ONLY JSON-REPRESENTABLE TYPES CROSS. No Symbol, no Geom::Point3d, no
    # Length. Every length crosses as a Float of inches PLUS a preformatted
    # label String, because the page must never do unit arithmetic — the
    # formatter is `Length#to_s` and it lives on the Ruby side by mandate. Every
    # id is an Integer.
    #
    # ONE ENTRY POINT EACH WAY. `push` is the only Ruby→JS call in the
    # extension, so there is exactly one place to put a breakpoint when a panel
    # does not update; every JS→Ruby callback is registered here, wrapped in
    # `HtuScalePlusPlus.guard`, and returns a Hash whose first key is `ok`.
    #
    # THE SESSION IS RESOLVED AT CALL TIME, never captured. A dialog outlives
    # the model it was opened over — File ▸ New leaves the window up — and a
    # captured session would keep scaling a model the user has closed. Same
    # reasoning as App::Commands, same mechanism: L7 installs a resolver.
    module Host
      KINDS = %i[favorites settings add_sizes].freeze

      TITLES = { :favorites => "#{PLUGIN_NAME} — Favorite Dimensions",
                 :settings => "#{PLUGIN_NAME} — Settings",
                 :add_sizes => "#{PLUGIN_NAME} — Add favourite sizes" }.freeze

      FILES = { :favorites => 'favorites.html', :settings => 'settings.html',
                :add_sizes => 'add_sizes.html' }.freeze

      SIZES = {
        :favorites => { :width => 640, :height => 540, :min_width => 460, :min_height => 340 },
        :settings => { :width => 520, :height => 620, :min_width => 420, :min_height => 380 },
        :add_sizes => { :width => 380, :height => 420, :min_width => 320, :min_height => 260 }
      }.freeze

      class << self
        # Set by App::Boot. `-> { Session, nil }`.
        attr_writer :resolver

        def session
          @resolver ? @resolver.call : nil
        rescue StandardError => e
          Log.exception('Dialogs::Host.session', e)
          nil
        end

        def dialogs
          @dialogs ||= {}
        end

        def open?(kind)
          dlg = dialogs[kind.to_sym]
          return false if dlg.nil?

          dlg.visible?
        rescue StandardError
          false
        end

        # @param context [Object, nil] whatever the gesture that opened it knew
        #   and the dialog needs — see AddSizesDialog.context= (D99).
        # @return [Boolean] whether a dialog is now on screen
        def open(kind, context = nil)
          kind = kind.to_sym
          return false unless KINDS.include?(kind)

          AddSizesDialog.context = context if kind == :add_sizes
          return bring_forward(kind) if open?(kind)

          dlg = build(kind)
          return false if dlg.nil?

          dialogs[kind] = dlg
          register(kind, dlg)
          dlg.set_file(File.join(HtuScalePlusPlus::PATH, 'assets', 'html', FILES[kind]))
          dlg.show
          true
        rescue StandardError => e
          Log.exception("Dialogs::Host.open #{kind}", e)
          false
        end

        def close(kind)
          dlg = dialogs.delete(kind.to_sym)
          return false if dlg.nil?

          dlg.close
          true
        rescue StandardError
          false
        end

        def close_all
          dialogs.keys.each { |kind| close(kind) }
          true
        end

        # THE only Ruby -> JS call.
        def push(kind, channel, payload)
          dlg = dialogs[kind.to_sym]
          return false if dlg.nil?

          json = JSON.generate(wire(payload))
          dlg.execute_script(
            "window.PS && window.PS.push(#{JSON.generate(channel.to_s)}, #{json});"
          )
          true
        rescue StandardError => e
          Log.exception('Dialogs::Host.push', e)
          false
        end

        # Push to every open dialog. Both pages show the settings, so a change
        # made in one has to reach the other or the two disagree on screen.
        def broadcast(channel, payload)
          dialogs.keys.each { |kind| push(kind, channel, payload) }
          true
        end

        # Symbol keys -> String, Symbol values -> String, Struct -> Hash,
        # anything non-finite -> nil. Recursive, and the ONE place a Ruby object
        # is allowed to become JSON — a Symbol that reached JSON.generate would
        # arrive in JS as a string the page never expected to compare against.
        def wire(value)
          case value
          when Hash then value.each_with_object({}) { |(k, v), out| out[k.to_s] = wire(v) }
          when Array then value.map { |v| wire(v) }
          when Symbol then value.to_s
          when Float then value.finite? ? value : nil
          when Struct then wire(value.to_h)
          when true, false, nil, Integer, String then value
          else value.respond_to?(:to_h) ? wire(value.to_h) : value.to_s
          end
        end

        # Every handler funnels through here: guarded, never raising into
        # SketchUp's callback dispatcher, and refusing while the Applier holds
        # an operation open. A dialog that started a second transaction mid-drag
        # is a corrupted undo stack, not a bad frame.
        def handle(name, &block)
          HtuScalePlusPlus.guard("dialog #{name}", { 'ok' => false, 'reason' => 'failed' }) do
            next { 'ok' => false, 'reason' => 'busy' } if Model::Applier.busy?

            result = block.call
            result.is_a?(Hash) ? { 'ok' => true }.merge(wire(result)) : { 'ok' => true }
          end
        end

        # Test seam and development reload.
        def forget!
          @dialogs = {}
          @resolver = nil
          self
        end

        private

        def bring_forward(kind)
          dialogs[kind].bring_to_front
          true
        rescue StandardError
          true
        end

        def build(kind)
          return nil unless defined?(UI::HtmlDialog)

          UI::HtmlDialog.new(options(kind))
        end

        def options(kind)
          SIZES[kind].merge(
            :dialog_title => TITLES[kind],
            # SketchUp persists size and position under this key. Reimplementing
            # that ourselves would mean a second store to migrate and a window
            # that reopens in the wrong place on the one machine we did not test.
            :preferences_key => "HtuScalePlusPlus.#{kind.to_s.capitalize}Dialog",
            :scrollable => true,
            :resizable => true,
            :style => UI::HtmlDialog::STYLE_DIALOG,
            :use_content_size => true
          )
        end

        def register(kind, dlg)
          callbacks(kind).each do |name, handler|
            dlg.add_action_callback(name) do |_ctx, *args|
              payload = args.first.is_a?(Hash) ? args.first : {}
              reply(dlg, payload['__rid'], handle(name) { handler.call(payload) })
            end
          end
          dlg.set_on_closed { dialogs.delete(kind) }
        end

        # CORRELATED BY REQUEST ID, not by callback name. `ps.js` stamps a
        # `__rid` on every call and this echoes it back. Correlating by name
        # instead would hand two clicks on the same button each other's reply —
        # which is a row applied to the wrong axis, not a visible bug.
        def reply(dlg, rid, payload)
          return false if rid.nil?

          dlg.execute_script(
            'window.PS && window.PS.reply(' \
            "#{JSON.generate(rid.to_s)}, #{JSON.generate(wire(payload))});"
          )
          true
        rescue StandardError => e
          Log.exception('Dialogs::Host.reply', e)
          false
        end

        def callbacks(kind)
          common = {
            'ps_ready' => ->(_a) { { 'state' => state } },
            'ps_settings_get' => ->(_a) { { 'settings' => SettingsDialog.snapshot } },
            'ps_settings_fields' => ->(_a) { SettingsDialog.describe },
            'ps_settings_set' => ->(a) { SettingsDialog.write(a) },
            'ps_settings_reset' => ->(_a) { SettingsDialog.reset },
            'ps_diagnostics' => ->(_a) { { 'text' => diagnostics_text } },
            'ps_close' => ->(_a) { close(kind) && {} }
          }
          case kind
          when :favorites then common.merge(FavoritesDialog.callbacks)
          when :add_sizes then common.merge(AddSizesDialog.callbacks)
          else common
          end
        end

        def state
          {
            'settings' => SettingsDialog.snapshot,
            'target' => target_state,
            'favorites' => FavoritesDialog.list,
            'reference' => FavoritesDialog.reference
          }
        end

        def target_state
          target = session && session.target
          return nil if target.nil? || !target.valid?

          { 'name' => target.name,
            'lengths' => target.live_lengths,
            'labels' => target.live_lengths.map { |v| Units.format(v) } }
        end

        def diagnostics_text
          Interact::Actions.diagnostics_lines(session).join("\n")
        end
      end
    end
  end
end

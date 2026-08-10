# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # THE single source of every command in the extension.
    #
    # One registry feeds the toolbar, the Extensions menu and the right-click
    # menu. Three lists would drift: a mode reachable from the menu but not the
    # toolbar, a label that says "Uniform" in one place and "XYZ" in another, a
    # checkmark that is right in one menu and stale in the other. Since D43
    # removed the pet toolbar these three surfaces are the ONLY route to axis
    # lock, origin mode, reset and scale-to-parent, so the registry stopped
    # being convenience and became the feature.
    #
    # An Action carries its own enabled and checked predicates rather than
    # leaving them to each surface, because `UI::Command#set_validation_proc`
    # and a context menu's `set_validation_proc` want the same answer and
    # SketchUp asks for it at different times.
    #
    # Nothing here touches `UI`. `App::Commands` turns an Action into a
    # `UI::Command`; `Interact::ContextMenu` turns one into a menu item. That
    # keeps the registry Tier-1 testable — every predicate and every effect can
    # be exercised with a plain session and no SketchUp at all.
    module Actions
      Action = Struct.new(
        :id,       # Symbol, stable — it is also the icon base name
        :label,    # String, menu text
        :status,   # String, status bar / tooltip
        :icon,     # String base name, or nil for menu-only
        :kind,     # :command | :toggle | :radio
        :group,    # Symbol, for radios
        :enabled,  # ->(session) Boolean
        :checked,  # ->(session) Boolean
        :run,      # ->(session) truthy on success
        keyword_init: true
      )

      AXES = { :axis_free => 'free', :axis_x => 'x', :axis_y => 'y',
               :axis_z => 'z', :axis_xyz => 'xyz' }.freeze
      ORIGINS = { :origin_handle => 'handle', :origin_opposite => 'opposite',
                  :origin_center => 'center' }.freeze

      # TEMPORARILY WITHDRAWN — empty this array to restore the features.
      #
      # The two HtmlDialogs are the only part of this extension that NEITHER
      # test tier can see. Risk #8 is a dialog that works perfectly when
      # installed from source and fails only inside the encrypted `.rbz`; risk
      # #12 is what CEF does on SU2023. Tier 1 and Tier 2 both run from source,
      # so both are blind to exactly this. Withdrawing the two entry points at
      # the product owner's request takes both blind spots off the shipped
      # surface (D85).
      #
      # NOTHING IS DELETED. `Dialogs::Host`, both dialog classes and their HTML
      # still load and still ship — they are simply unreachable, so the change
      # is one line to undo and cannot rot in the meantime.
      #
      # Filtered out of `registry`, not just out of the surfaces: an id dropped
      # from a menu but left in the registry is still `invoke`-able from the
      # console and from any surface added later, and "withdrawn" has to mean
      # withdrawn. The surfaces are filtered TOO, so `surfaces` keeps its own
      # guarantee that every id it names exists.
      WITHDRAWN = %i[favorites settings].freeze

      # Drop the withdrawn ids AND tidy the separators they leave behind.
      #
      # `App::Menus` already collapses stray separators while
      # building, so this is not what keeps the UI clean — it keeps the CONSTANT
      # clean. A list that reads `..., :reset, nil]` invites the next reader to
      # conclude the toolbar ends with a divider, and the honest place to answer
      # that is the data, not a loop three files away.
      def self.live(ids)
        out = []
        ids.reject { |id| WITHDRAWN.include?(id) }.each do |id|
          next if id.nil? && (out.empty? || out.last.nil?)

          out << id
        end
        out.pop while !out.empty? && out.last.nil?
        out.freeze
      end

      # What the toolbar carries, in order. `nil` is a separator. Deliberately
      # shorter than the menu: a toolbar is a set of things worth one click, not
      # an index of the feature list.
      # `TOOLBAR` lived here until D101 and is DELETED rather than emptied. Every
      # button on it — Scale, the five axis locks, snap, dimensions, scale to
      # parent, reset — is on the menu and most are on the right-click menu too,
      # so the surface carried nothing of its own. An empty list left behind
      # would have been a surface the code still believed in.

      MENU = live([
                    :activate, nil,
                    :axis_free, :axis_x, :axis_y, :axis_z, :axis_xyz, nil,
                    :origin_handle, :origin_opposite, :origin_center, nil,
                    :toggle_dimensions, :toggle_handles, :toggle_tooltips, :toggle_snap,
                    :toggle_reference, nil,
                    :scale_to_parent, :reset, nil,
                    :toggle_native_scale, nil,
                    :favorites, :settings, nil,
                    :diagnostics, :reload
                  ])

      # The right-click menu, which appears ON the object being scaled: only
      # what is worth doing without moving the cursor away.
      CONTEXT = [
        :axis_free, :axis_x, :axis_y, :axis_z, :axis_xyz, nil,
        :origin_handle, :origin_opposite, :origin_center, nil,
        :toggle_dimensions, :toggle_snap, nil,
        :scale_to_parent, :reset
      ].freeze

      class << self
        # @return [Hash{Symbol=>Action}] insertion-ordered, WITHDRAWN removed.
        #   Everything that can reach an action — `[]`, `invoke`, `enabled?`,
        #   `App::Commands` — comes through here, so a withdrawn id is not
        #   merely hidden from a menu but genuinely unreachable.
        def registry
          @registry ||= defined_actions.reject { |id, _| WITHDRAWN.include?(id) }
        end

        # Including the withdrawn ones. Exists for `icon_bases`: the artwork of
        # a withdrawn action is deliberately KEPT so restoring the feature is
        # still one line, and `rake icons:verify` has to know that on purpose
        # rather than report it as artwork nobody asked for.
        def defined_actions
          @defined_actions ||= build_registry
        end

        def [](id)
          registry[id.to_sym]
        end

        def ids
          registry.keys
        end

        # Every id any surface names must exist. A typo in TOOLBAR would
        # otherwise be a button that silently is not there.
        def surfaces
          { :menu => MENU, :context => CONTEXT }
        end

        def icon_bases
          defined_actions.values.map(&:icon).compact.uniq.sort
        end

        # @return [Boolean] whether the action ran
        def invoke(id, session)
          action = self[id]
          return false if action.nil?
          return false unless enabled?(id, session)

          HtuScalePlusPlus.guard("action #{id}", false) { action.run.call(session) ? true : false }
        end

        def enabled?(id, session)
          action = self[id]
          return false if action.nil?

          HtuScalePlusPlus.guard("action #{id} enabled?", false) do
            action.enabled.nil? || action.enabled.call(session) ? true : false
          end
        end

        def checked?(id, session)
          action = self[id]
          return false if action.nil? || action.checked.nil?

          HtuScalePlusPlus.guard("action #{id} checked?", false) do
            action.checked.call(session) ? true : false
          end
        end

        # HOW A COMMAND OPENS A DIALOG WITHOUT NAMING ONE.
        #
        # Dialogs::Host is L6 and this is L5, so the registry may not reach it —
        # and it should not want to: a registry that knew about HtmlDialog would
        # stop being Tier-1 testable, which is the whole reason every predicate
        # and effect here is a plain lambda. App::Boot injects the two calls it
        # needs. The default refuses, so a build that forgot to inject has a
        # greyed-out menu item rather than a raise inside SketchUp's menu code.
        #
        # Third instance of this inversion, after App::Commands#resolver= and
        # Dialogs::Host#resolver= — see docs/decisions.md D66.
        def dialogs
          @dialogs ||= { :open => ->(_kind, _context = nil) { false },
                         :open? => ->(_kind) { false } }
        end

        def dialogs=(hooks)
          @dialogs = dialogs.merge(hooks)
        end

        # Assembled HERE rather than in main.rb, because main.rb is L8 and
        # nothing at L5 may call up into it. Everything below is L0 except the
        # session, which arrives as a duck-typed parameter.
        #
        # PUBLIC, because the settings dialog shows the same lines the log gets.
        # Two builders would be two versions of "what is going on", and the one
        # in the support email would be the one nobody could reproduce.
        def diagnostics_lines(session)
          return ["#{PLUGIN_NAME} #{PLUGIN_VERSION}", 'no model'] if session.nil?

          [
            "#{PLUGIN_NAME} #{PLUGIN_VERSION}",
            Platform.describe,
            Px.describe,
            "data_dir=#{Platform.data_dir}",
            "log=#{Log.level} to_file=#{Log.to_file?} path=#{Log.path}",
            "snap: #{Model::Snapping.describe(session.model)}",
            "reference: #{Model::ReferenceDims.describe(session.reference_rows)}",
            "session: #{session.diagnostics.inspect}",
            "settings: #{Settings.describe}"
          ]
        end

        # Test seam and development reload.
        def forget!
          @registry = nil
          @defined_actions = nil
          @dialogs = nil
          self
        end

        private

        def build_registry
          out = {}
          add(out, activate_action)
          AXES.each { |id, token| add(out, axis_action(id, token)) }
          ORIGINS.each { |id, token| add(out, origin_action(id, token)) }
          # Every setting is named LITERALLY, never through public_send.
          # tc_settings_audit proves each declared key has a real consumer by
          # grepping for `Settings.<name>`, and one dynamic accessor here would
          # make the whole audit report a lie (D56).
          add(out, toggle(:toggle_dimensions, 'Show dimensions',
                          'Show or hide the three axis dimensions', 'show_dimensions',
                          -> { Settings.show_dimensions },
                          -> { Settings.show_dimensions = !Settings.show_dimensions }))
          add(out, toggle(:toggle_handles, 'Show handles',
                          'Show or hide the scale handles', nil,
                          -> { Settings.handles_visible },
                          -> { Settings.handles_visible = !Settings.handles_visible }))
          add(out, toggle(:toggle_tooltips, 'Show tooltips',
                          'Show the hint that appears over a dimension label', nil,
                          -> { Settings.tooltips_visible },
                          -> { Settings.tooltips_visible = !Settings.tooltips_visible }))
          # NOT 'Show nearby sizes' any more (D104). Nothing is shown: the marks
          # on the dimension lines are gone and what is left is the measurement,
          # which feeds the snap and the favourites dialog. A menu item that
          # says 'Show' and shows nothing is a defect the user reads as one.
          add(out, toggle(:toggle_reference, 'Measure nearby sizes',
                          'Measure nearby objects so a drag can snap to their sizes', nil,
                          -> { Settings.reference_dims_enabled },
                          -> { Settings.reference_dims_enabled = !Settings.reference_dims_enabled }))
          # ON THE MENU, deliberately, and not only in the settings dialog. We
          # take over a button SketchUp shipped (D74); a user who wants the
          # native tool back must be able to find the switch in the place they
          # are already standing, not in a dialog they have no reason to open.
          add(out, toggle(:toggle_native_scale, 'Scale button opens HTU Scale++',
                          'use this extension when the Scale tool is chosen', nil,
                          -> { Settings.replace_native_scale_tool },
                          lambda {
                            Settings.replace_native_scale_tool =
                              !Settings.replace_native_scale_tool
                          }))
          add(out, snap_action)
          add(out, parent_action)
          add(out, reset_action)
          add(out, dialog_action(:favorites, 'Favorite Dimensions…',
                                 'open the saved dimensions list'))
          add(out, dialog_action(:settings, 'Settings…', 'open the settings'))
          add(out, diagnostics_action)
          add(out, reload_action)
          out
        end

        def add(out, action)
          out[action.id] = action
        end

        def activate_action
          Action.new(
            :id => :activate, :label => 'Scale', :icon => 'scale', :kind => :command,
            :status => "#{PLUGIN_NAME}: scale the selected group or component",
            :checked => ->(session) { session.tool_active? },
            :run => lambda { |session|
              session.model.select_tool(ScaleTool.new(session))
              true
            }
          )
        end

        # Radios write the setting and nothing else. The tool re-reads Settings
        # on the next gesture, and Settings.on_change repaints — so a mode
        # change during a drag takes effect on the NEXT drag, which is the
        # honest behaviour for a persisted preference. The momentary version is
        # the modifier keys (D52).
        def axis_action(id, token)
          Action.new(
            :id => id, :label => axis_label(token), :icon => id.to_s, :kind => :radio,
            :group => :axis_lock,
            :status => "#{PLUGIN_NAME}: constrain scaling to #{axis_label(token)}",
            :checked => ->(_session) { Settings.axis_lock == token },
            :run => lambda { |_session|
              Settings.axis_lock = token
              true
            }
          )
        end

        def axis_label(token)
          case token
          when 'free' then 'Free'
          when 'xyz' then 'Uniform (XYZ)'
          else "#{token.upcase} only"
          end
        end

        def origin_action(id, token)
          Action.new(
            :id => id, :label => origin_label(token), :kind => :radio, :group => :origin_mode,
            :status => "#{PLUGIN_NAME}: scale about #{origin_label(token).downcase}",
            :checked => ->(_session) { Settings.origin_mode == token },
            :run => lambda { |_session|
              Settings.origin_mode = token
              true
            }
          )
        end

        def origin_label(token)
          case token
          when 'handle' then 'The grabbed handle'
          when 'center' then 'The centre'
          else 'The opposite corner'
          end
        end

        def toggle(id, label, status, icon, reader, writer)
          Action.new(
            :id => id, :label => label, :icon => icon, :kind => :toggle,
            :status => "#{PLUGIN_NAME}: #{status}",
            :checked => ->(_session) { reader.call },
            :run => lambda { |_session|
              writer.call
              true
            }
          )
        end

        def snap_action
          Action.new(
            :id => :toggle_snap, :label => 'Snap to increments', :icon => 'snap',
            :kind => :toggle,
            :status => "#{PLUGIN_NAME}: snap lengths to a fixed increment",
            :checked => ->(_session) { Settings.snap_enabled },
            :run => lambda { |session|
              Settings.snap_enabled = !Settings.snap_enabled
              Sketchup.status_text =
                "#{PLUGIN_NAME}: snapping #{Model::Snapping.describe(session.model)}"
              true
            }
          )
        end

        def parent_action
          Action.new(
            :id => :scale_to_parent, :label => 'Scale to parent',
            :icon => 'scale_to_parent', :kind => :command,
            :status => "#{PLUGIN_NAME}: resize this object to the box of the " \
                       'group or component containing it',
            :enabled => ->(session) { session.target? },
            :run => lambda { |session|
              target = session.target
              ok = Model::ParentFit.apply(target, Model::ParentFit.centre_grip(target))
              # A refusal is a sentence, not a silence: "nothing happened" with
              # no reason is the single most reported kind of extension bug.
              Sketchup.status_text = "#{PLUGIN_NAME}: #{Model::ParentFit.reason}" unless ok
              session.invalidate(:target) if ok
              ok
            }
          )
        end

        def reset_action
          Action.new(
            :id => :reset, :label => 'Reset to original size', :icon => 'reset',
            :kind => :command,
            :status => "#{PLUGIN_NAME}: undo every scale ever applied to this object",
            :enabled => ->(session) { resettable?(session) },
            :run => lambda { |session| reset(session) }
          )
        end

        def resettable?(session)
          session.target? && Model::Baseline.exist?(session.target.entity)
        end

        def reset(session)
          target = session.target
          baseline = Model::Baseline.read(target.entity)
          if baseline.nil?
            Sketchup.status_text = "#{PLUGIN_NAME}: this object has not been scaled yet."
            return false
          end

          ok = Model::Applier.transaction(target.model, "#{PLUGIN_NAME} Reset") do
            target.entity.transformation = baseline
            true
          end
          session.invalidate(:target) if ok
          ok
        end

        # A dialog is reachable with no model, no selection and no tool: it is
        # where the user goes to SET UP the tool, and requiring a selection
        # first would be a lock on the door of the room with the key in it.
        def dialog_action(kind, label, what)
          Action.new(
            :id => kind, :label => label, :icon => kind.to_s, :kind => :command,
            :status => "#{PLUGIN_NAME}: #{what}",
            :checked => ->(_session) { dialogs[:open?].call(kind) },
            :run => ->(_session) { dialogs[:open].call(kind) }
          )
        end

        # DEVELOPMENT ONLY, and it ships in the menu on purpose while the tool
        # is still being built — the alternative is restarting SketchUp, which
        # means reopening the model, reselecting the object and re-entering the
        # state that showed the bug (D103).
        #
        # It goes in `WITHDRAWN` before any Warehouse submission, which is one
        # line and the same mechanism D85 used. Recorded here rather than in a
        # release checklist nobody reads.
        def reload_action
          Action.new(
            :id => :reload, :label => 'Reload (developer)', :kind => :command,
            :status => "#{PLUGIN_NAME}: reload the extension in place, without restarting",
            :run => lambda { |_session|
              count = HtuScalePlusPlus.reload!
              Sketchup.status_text = if count
                                       "#{PLUGIN_NAME}: reloaded #{count} files"
                                     else
                                       "#{PLUGIN_NAME}: reload failed — see the log"
                                     end
              count ? true : false
            }
          )
        end

        def diagnostics_action
          Action.new(
            :id => :diagnostics, :label => 'Diagnostics', :kind => :command,
            :status => "#{PLUGIN_NAME}: write version, platform and settings to the log",
            :run => ->(session) { report_diagnostics(session) }
          )
        end

        def report_diagnostics(session)
          # Log.report, not Log.error: the user ASKED for this, so it must
          # appear even at log_level 'off' — otherwise the status line lies.
          diagnostics_lines(session).each { |line| Log.report(line) }
          Sketchup.status_text =
            "#{PLUGIN_NAME}: diagnostics written to the log " \
            "(#{Log.to_file? ? Log.path : 'in memory — enable log_to_file'})"
          true
        end
      end
    end
  end
end

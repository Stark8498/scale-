# frozen_string_literal: true

module HtuScalePlusPlus
  module App
    # `Interact::Actions::Action` -> `UI::Command`, once each.
    #
    # MEMOISED, and that is not an optimisation. A `UI::Command` carries its own
    # validation proc and its own icon handles; building a second one for the
    # menu after the toolbar already has one gives two objects that disagree
    # about which is ticked, and SketchUp keeps whichever it was handed. One
    # command per id, shared by every surface.
    #
    # The session is resolved LAZILY, per click, through the block this module
    # is given. A command outlives any particular model — SketchUp keeps the
    # toolbar across File ▸ New — so capturing a Session at build time would
    # leave every button driving a model the user closed an hour ago.
    module Commands
      class << self
        # @param resolver [Proc] -> session for the CURRENT model
        def resolver=(callable)
          @resolver = callable
          forget!
          callable
        end

        def resolver
          @resolver ||= ->(_id = nil) { HtuScalePlusPlus::Session.for(Sketchup.active_model) }
        end

        def session
          resolver.call
        rescue StandardError => e
          Log.exception('Commands.session', e)
          nil
        end

        # @return [UI::Command, nil] nil only when the id is unknown, which is
        #   a programming error the surfaces guard against separately.
        def command(id)
          id = id.to_sym
          cache[id] ||= build(id)
        end

        def build(id)
          action = Interact::Actions[id]
          return nil if action.nil?

          cmd = UI::Command.new(action.label) { invoke(id) }
          cmd.tooltip = action.label
          cmd.status_bar_text = action.status
          cmd.menu_text = action.label if cmd.respond_to?(:menu_text=)
          attach_icons(cmd, action)
          attach_validation(cmd, action)
          cmd
        rescue StandardError => e
          Log.exception("Commands.build #{id}", e)
          nil
        end

        def invoke(id)
          current = session
          return false if current.nil?

          Interact::Actions.invoke(id, current)
        end

        def forget!
          @cache = nil
          self
        end

        def cache
          @cache ||= {}
        end

        private

        # A missing icon file is not a reason to refuse the command: the user
        # would lose the feature entirely rather than lose a picture of it.
        def attach_icons(cmd, action)
          return if action.icon.nil?

          cmd.small_icon = Render::Icons.small(action.icon)
          cmd.large_icon = Render::Icons.large(action.icon)
        rescue StandardError => e
          Log.exception("Commands icons #{action.id}", e)
          nil
        end

        # SketchUp calls this every time the toolbar or menu is redrawn, which
        # is often — so it must be cheap and it must never raise. A raising
        # validation proc greys the command out permanently with no diagnostic.
        def attach_validation(cmd, action)
          id = action.id
          cmd.set_validation_proc do
            current = session
            if current.nil?
              MF_GRAYED
            elsif !Interact::Actions.enabled?(id, current)
              MF_GRAYED
            elsif Interact::Actions.checked?(id, current)
              MF_CHECKED
            else
              MF_UNCHECKED
            end
          end
        rescue StandardError => e
          Log.exception("Commands validation #{action.id}", e)
          nil
        end
      end
    end
  end
end

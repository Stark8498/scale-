# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # The mouse cursor, and the one thing about it that actually matters:
    # putting it back.
    #
    # A Tool that sets a cursor in onSetCursor and never restores it leaves the
    # user with a scale cursor over the native Select tool, which looks like a
    # SketchUp bug and is reported as one. UI.set_cursor(DEFAULT) on deactivate
    # is the whole reason this file exists as its own module rather than three
    # lines inside ScaleTool.
    #
    # WHY THE TABLE IS ALMOST EMPTY. SketchUp has a large set of built-in cursor
    # ids, but the list is not in the API documentation — it circulates as
    # community lore, the numbers differ between versions, and an unrecognised
    # id is not an error: set_cursor simply returns and you get whatever was
    # there before. Shipping guessed numbers would mean a cursor that is right
    # on the developer's machine and wrong on someone else's, with no signal
    # either way. So every role resolves to DEFAULT until a real id is confirmed
    # on hardware, and #ids= is how the Tier 3 pass fills them in.
    #
    # Custom cursors from assets/cursors/*.png are the other route, and the
    # honest reason they are not here is that the artwork does not exist yet.
    # #register is ready for them.
    module Cursors
      DEFAULT = 0

      ROLES = %i[default hover_handle dragging hover_dim].freeze

      class << self
        # @return [Hash{Symbol=>Integer}] role -> cursor id
        def ids
          @ids ||= ROLES.each_with_object({}) { |role, h| h[role] = DEFAULT }
        end

        # Tier 3 seam. Unknown roles are refused rather than silently stored, or
        # a typo becomes a cursor that never appears and never explains itself.
        def ids=(table)
          table.each do |role, id|
            raise ArgumentError, "unknown cursor role #{role.inspect}" unless ROLES.include?(role)

            ids[role] = id.to_i
          end
          ids
        end

        # Create a cursor from a PNG in assets/cursors and bind it to a role.
        # @return [Integer, nil] the new id, or nil if the file is absent
        def register(role, filename, hot_x = 0, hot_y = 0)
          # OUTSIDE the rescue. An unknown role is a programming error and must
          # reach the programmer; a method-level rescue would swallow it and
          # leave a cursor that never appears and never explains itself.
          raise ArgumentError, "unknown cursor role #{role.inspect}" unless ROLES.include?(role)

          begin
            path = File.join(HtuScalePlusPlus::PATH, 'assets', 'cursors', filename)
            return nil unless File.file?(path)

            ids[role] = UI.create_cursor(path, hot_x, hot_y)
          rescue StandardError => e
            Log.exception("Cursors.register #{role}", e)
            nil
          end
        end

        # @return [Boolean] whether onSetCursor should report that it handled it
        def set(role)
          UI.set_cursor(ids.fetch(role, DEFAULT))
          true
        rescue StandardError => e
          Log.exception("Cursors.set #{role}", e)
          false
        end

        def reset
          set(:default)
        end

        # The role implied by the machine's state. Kept here rather than in the
        # Tool so that the state -> cursor mapping is one table in one place
        # when M5 adds the dimension and button roles.
        def role_for(state, hover_kind)
          return :dragging if state == :dragging
          return :hover_handle if hover_kind == :handle
          return :hover_dim if hover_kind == :dim_label

          :default
        end

        def forget!
          @ids = nil
          self
        end
      end
    end
  end
end

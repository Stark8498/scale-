# frozen_string_literal: true

module HtuScalePlusPlus
  # Every render tuning number in the extension, in LOGICAL PIXELS, frozen.
  #
  # These are NOT settings. The user never sees them and never changes them.
  # The distinction is load-bearing: a tuning number that becomes a setting has
  # to be validated, persisted, migrated, documented and shown in a dialog, and
  # forty of them turn the settings surface into a liability. Settings expose
  # *choices* (show dimensions or not); Metrics express *craft* (how far the
  # arrowhead sits from the extension line).
  #
  # tc_settings_audit.rb fails the build if any name here also exists in
  # Settings.defs, so the two can never drift into disagreeing about a value.
  module Metrics
    # --- silhouette (feature #2) ---------------------------------------------
    SILHOUETTE_W        = 2.0

    # --- handles (feature #6) ------------------------------------------------
    # Declared BEFORE the dimensions, because DIM_OFFSET is derived from these
    # and a constant cannot be read before it exists.
    HANDLE_OFFSET       = 34.0   # radial pixel displacement from the true anchor
    HANDLE_SIZE         = 9.0
    HANDLE_HIT_SLOP     = 3.0    # added to the hit radius, not to the drawn one
    HANDLE_CAP          = 26     # 8 corners + 6 faces + 12 edges
    HANDLE_OUTLINE_W    = 1.0
    HANDLE_SPOKE_W      = 1.0
    LEADER_W            = 1.0
    ANCHOR_DOT_R        = 2.0    # the dot left at the handle's TRUE position
    # Outermost pixel any part of a handle occupies, including the invisible
    # slop around its hit circle.
    HANDLE_REACH        = HANDLE_OFFSET + (HANDLE_SIZE * 0.5) + HANDLE_HIT_SLOP

    # --- dimensions (features #3, #5) ----------------------------------------
    # DERIVED, and it used to be 26.0 — which put the shaft, and the label ten
    # pixels beyond it, INSIDE the ring of handles that reaches 41.5 (D76). A
    # handle sits at z 60 and a label at z 50, so the handle wins the overlap,
    # correctly and by design — and the effect was that clicking the number to
    # type into it grabbed a handle and resized the object instead. Feature #5,
    # unreachable, wherever the two collided. Fourteen handles hid it; drawing
    # all twenty-six made it happen every time.
    #
    # So the shaft is placed OUTSIDE everything the handles occupy, plus air.
    DIM_CLEARANCE       = 12.0
    DIM_OFFSET          = HANDLE_REACH + DIM_CLEARANCE
    DIM_EXT_OVERSHOOT   = 6.0    # how far an extension line runs past the shaft
    DIM_ARROW           = 8.0
    DIM_ARROW_HALF_W    = 3.0
    DIM_LINE_W          = 1.5
    DIM_EXT_W           = 1.0
    DIM_LABEL_GAP       = 10.0   # from the shaft to the label's centre line
    ACTIVE_BOX_PAD      = 4.0    # padding of the box around an armed label
    # A label reading "2'" is four pixels wide and would be unclickable. The hit
    # quad is floored so every dimension has the same target size regardless of
    # how short its text happens to be.
    DIM_HIT_MIN_W       = 30.0
    DIM_HIT_MIN_H       = 18.0
    # How far the shaft's horizontal run must swing past vertical before the
    # label flips end-for-end. Without a band, a shaft hovering near vertical
    # flips on sub-pixel camera jitter and the text strobes.
    FLIP_HYSTERESIS     = 5.0

    # --- snap ticks (feature #14) --------------------------------------------
    SNAP_TICK_W         = 1.0
    SNAP_TICK_MINOR     = 3.0    # half-length of an ordinary tick
    SNAP_TICK_MAJOR     = 5.5    # every fifth one, so the grid is countable

    # --- tooltips ------------------------------------------------------------
    TOOLTIP_DWELL_S     = 0.45
    TOOLTIP_TEXT        = 12.0
    TOOLTIP_PAD_X       = 8.0
    TOOLTIP_PAD_Y       = 5.0
    TOOLTIP_RADIUS      = 5.0
    TOOLTIP_MARGIN      = 6.0    # never closer than this to a viewport edge
    TOOLTIP_OFFSET      = [16.0, 20.0].freeze # below-right, clear of the pointer

    # --- repaint -------------------------------------------------------------
    # 16 ms ~ 60 Hz. view.invalidate has no HUD-only path, so every repaint
    # re-renders the whole 3D scene. With the cursor-following pet toolbar
    # removed (D43) nothing tracks the cursor continuously any more, so this
    # throttle now guards only the tooltip dwell — but it stays, because the
    # cost it guards against is the user's entire model.
    REPAINT_MIN_MS      = 16

    # --- text (feature #11) --------------------------------------------------
    # THE text size table. 12 is the derived legibility floor: below it Nunito
    # Bold's counters close up under the halo pass and digits turn to blobs.
    TEXT_SIZE           = { 'small' => 12.0, 'medium' => 15.0, 'large' => 19.0 }.freeze
    GLYPH_TOL_PX        = 0.35   # flattening tolerance, PHYSICAL px (see Px.device)
    # Nominal width of a glyph's own contour. Nothing strokes a glyph at this
    # width in the healthy case — it exists so Palette.halo_width can derive the
    # halo pass from it, exactly as every other stroke in the extension does,
    # and so a glyph that failed to tessellate has a width to be outlined at.
    GLYPH_OUTLINE_W     = 1.0

    # --- solver --------------------------------------------------------------
    MIN_SPAN_PX         = 24.0   # gain floor: an edge-on axis must stay draggable
    MIN_EXTENT_IN       = 1.0e-3 # SketchUp's own geometric tolerance, inches
    CIRCLE_SEGS         = 16

    # --- caps (features #12, #13) --------------------------------------------
    REF_DIM_CAP         = 200
    REF_DIM_BUDGET_S    = 0.10
    FAVORITES_CAP       = 500    # THE single favourites limit

    class << self
      # Diagnostics and the settings-audit test. Deliberately computed rather
      # than hand-listed, so a new constant cannot escape the audit.
      def names
        constants.sort
      end

      def text_size(token)
        TEXT_SIZE.fetch(token.to_s, TEXT_SIZE['medium'])
      end
    end
  end
end

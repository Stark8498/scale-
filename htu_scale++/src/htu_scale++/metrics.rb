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

    # --- orientation triad (D92) ---------------------------------------------
    # Thinner than a witness line. It answers "which way is this object facing",
    # a question the user asks once and then stops asking, and it must not
    # compete with the three coloured lines that carry the measurement.
    AXIS_LINE_W         = 1.0

    # --- handles (feature #6) ------------------------------------------------
    # Declared BEFORE the dimensions, because DIM_OFFSET is derived from these
    # and a constant cannot be read before it exists.
    # A handle is drawn ON its anchor. It moves only when it would otherwise
    # overlap another handle, and then never further than this from the point it
    # means (D90). It used to be an UNCONDITIONAL 34 LP radial displacement,
    # which fanned all twenty-six handles into a rosette around the centroid:
    # correct for a 0.01" panel, and on an ordinary box a cluster of dots that
    # no longer drew the shape of the thing being scaled.
    #
    # This is a LEASH, not an offset — `separate!` enforces it after every pass,
    # so HANDLE_REACH below is now a real bound rather than a hope. Before D90
    # relaxation could push a handle past HANDLE_REACH and nothing stopped it.
    HANDLE_FAN_MAX      = 34.0
    HANDLE_SIZE         = 9.0
    HANDLE_HIT_SLOP     = 3.0    # added to the hit radius, not to the drawn one
    HANDLE_CAP          = 26     # 8 corners + 6 faces + 12 edges
    HANDLE_OUTLINE_W    = 1.0
    # The closest two handles may be drawn and still read as two. Used twice,
    # and the two uses are the same question asked from opposite ends: the
    # relaxation pushes anything closer than this apart, and D100 refuses to
    # draw two handles whose separation an AXIS cannot provide in the first
    # place. Named rather than written as HANDLE_SIZE + 2 in two files.
    HANDLE_MIN_GAP      = HANDLE_SIZE + 2.0
    LEADER_W            = 1.0
    ANCHOR_DOT_R        = 2.0    # the dot left at the handle's TRUE position
    # What a handle occupies around wherever it is drawn, including the
    # invisible slop around its hit circle.
    HANDLE_FOOTPRINT    = (HANDLE_SIZE * 0.5) + HANDLE_HIT_SLOP
    # Outermost pixel a handle can EVER occupy, measured from the point it
    # means. The worst case, for anything that has to be safe without knowing
    # what this frame looks like.
    HANDLE_REACH        = HANDLE_FAN_MAX + HANDLE_FOOTPRINT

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
    #
    # D87 MOVED THE LABEL TO THE INSIDE of the shaft, and re-created that exact
    # defect: with the shaft at 53.5 the label's inner edge landed at 31.5,
    # back inside the ring, and `test_every_dimension_is_clickable_at_its_own_
    # label` went straight to `:handle`. The gate D76 left behind caught it on
    # the first run.
    #
    # So the term that has to clear the ring is no longer the shaft — it is the
    # LABEL PLATE, which is the thing the user actually clicks.
    #
    # D91 MADE IT A FUNCTION rather than a constant, because as a constant every
    # term in it had to be the WORST CASE simultaneously — the largest text size,
    # against handles fanned as far as they can ever fan — and the sum was 80.5
    # LP of empty space on the ordinary box where none of those worst cases were
    # true. Asked for a third of it. A third is 26.8 and is NOT REACHABLE while
    # the number sits between the edge and the line: at the shipping text size
    # the label alone spans 21.4 and a handle occupies 7.5, so the arithmetic
    # floor is 28.9 with the two touching. What IS reachable is 32.9 — 41% of
    # what it was, and every term of it measured rather than budgeted.
    DIM_CLEARANCE       = 4.0    # air between the handle footprint and the plate
    LABEL_PLATE_PAD     = 1.5    # plate edge to glyph ink — tight (D88)
    DIM_LABEL_CLEAR     = 2.0    # air between the top of the plate and the shaft
    DIM_EXT_OVERSHOOT   = 6.0    # how far a witness line runs past the shaft
    # And how far the shaft runs past the witness line, so the two cross in a
    # small tick instead of meeting in a T (D89). Shorter than the witness
    # overshoot: the cross should read as a mark, not as a plus sign.
    DIM_TICK_OVER       = 4.0
    # 2.5, not 1.5. The halo is drawn UNDER the coloured stroke at
    # Palette.halo_width, so at 1.5 the shaft was 1.5 LP of colour inside 4.5 LP
    # of near-white — two thirds of what the eye saw was the halo, and the
    # dimension lines read as white with coloured arrowheads (D86). The
    # arrowheads never had a halo, which is exactly why they alone looked right.
    DIM_LINE_W          = 2.5
    DIM_HALO_RATIO      = 1.7    # narrower than the global 3.0, for the same reason
    DIM_EXT_W           = 1.0
    ACTIVE_BOX_PAD      = 4.0    # padding of the box around an armed label
    # A label reading "2'" is four pixels wide and would be unclickable. The hit
    # quad is floored so every dimension has the same target size regardless of
    # how short its text happens to be.
    DIM_HIT_MIN_W       = 30.0
    DIM_HIT_MIN_H       = 18.0
    # The frame drawn around a hovered number (D105). Thinner than the shaft it
    # hangs off — the box is an offer, not a measurement — and thicker than a
    # witness line, or it disappears against the model at 1 LP.
    DIM_HOVER_BOX_W     = 1.5
    # How far the shaft's horizontal run must swing past vertical before the
    # label flips end-for-end. Without a band, a shaft hovering near vertical
    # flips on sub-pixel camera jitter and the text strobes.
    FLIP_HYSTERESIS     = 5.0

    # The three SNAP_TICK_* numbers lived here until D102. The ruler they sized
    # is gone; snapping itself is not, and needs no pixels to work.

    # --- grab (D106) ---------------------------------------------------------
    # How far the pointer must travel while the button is held before a press
    # counts as a DRAG rather than a CLICK. Below it, the press arms a
    # click-move-click scale (press, release, move with the button UP, click to
    # commit — the native Scale tool's model); above it, the release commits, so
    # the old press-drag still works. Measured from the down point, so a drag
    # that wanders out and returns still commits: once travelled, always a drag.
    CLICK_SLOP_LP       = 4.0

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

      # How far a dimension shaft sits from the edge it measures, in LP.
      #
      # Every term is a real distance and none of them is a budget:
      #
      #   fan        how far the handles ACTUALLY moved this frame. Zero on any
      #              box with room, which is the common case since D90, and up
      #              to HANDLE_FAN_MAX on a sliver.
      #   footprint  the handle itself, plus its invisible hit slop.
      #   label      the MEASURED ink height of this dimension's own number,
      #              plus the plate padding around it and the air above it. The
      #              plate hangs entirely inside the shaft (D87), so a taller
      #              number pushes the shaft out rather than covering it.
      #   clearance  air.
      #
      # A handle sits at z 60 and a label at z 50, so a handle correctly WINS an
      # overlap — and the effect of losing one is that clicking the number to
      # type into it grabs a handle and resizes the object instead. That is D76,
      # and it is why this is a clickability guarantee rather than a taste.
      #
      # @param ink_h [Float] measured height of the label's glyphs
      # @param fan_lp [Float] the largest distance any handle was displaced
      def dim_offset(ink_h, fan_lp = 0.0)
        fan = fan_lp.to_f
        fan = 0.0 unless fan.finite? && fan.positive?
        fan = HANDLE_FAN_MAX if fan > HANDLE_FAN_MAX
        ink = ink_h.to_f
        ink = 0.0 unless ink.finite? && ink.positive?
        fan + HANDLE_FOOTPRINT + ink + (2.0 * LABEL_PLATE_PAD) +
          DIM_LABEL_CLEAR + DIM_CLEARANCE
      end
    end
  end
end

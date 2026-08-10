# frozen_string_literal: true

module HtuScalePlusPlus
  # HtuScalePlusPlus's own colour system. Original values — deliberately not lifted from
  # any other extension.
  #
  # Two design decisions worth recording, because both differ from the product that
  # inspired the interaction design:
  #
  # 1. AXIS COLOURS follow SketchUp's own red/green/blue convention, because that is
  #    the *host application's* language and users already read it fluently. The
  #    specific values here are chosen for legibility against both a white viewport
  #    and a dark one, which pure #FF0000 / #00FF00 / #0000FF are not.
  #
  # 2. THE BRAND ACCENT IS VIOLET, not blue. A blue accent collides with the Z-axis
  #    colour — an active toolbar button and a Z dimension would read as the same
  #    semantic. Violet is unambiguous against all three axis hues and against the
  #    amber selection highlight.
  #
  # Everything is expressed in logical pixels and 8-bit sRGB. Colours are memoised
  # because Sketchup::Color allocation inside a per-frame draw callback is waste.
  module Palette
    HEX = {
      # --- axes -------------------------------------------------------------
      axis_x: '#E03131',
      axis_y: '#2F9E44',
      axis_z: '#1971C2',

      # --- brand ------------------------------------------------------------
      accent:            '#6D4AFF',
      accent_hover:      '#8E75FF', # accent mixed 25% toward white
      accent_pressed:    '#5A3CD6', # accent mixed 15% toward black
      accent_wash:       '#EDE9FF', # accent mixed 90% toward white — hover fill
      accent_wash_edge:  '#C7BCFF',

      # --- structure --------------------------------------------------------
      halo:        '#FFFFFF', # pass 1 of every two-pass stroke
      # The silhouette's own halo is DARK, not white. Yellow on white viewport
      # under a white halo is two invisible strokes stacked; this is the one
      # place the two-pass technique has to invert to keep working — and the
      # move from amber to yellow (D86) makes that inversion matter MORE, not
      # less, because yellow is the brighter of the two.
      bbox_halo:   '#12161C',
      outline:     '#1A1D21',
      # Bounding-box silhouette. Yellow, on the product owner's instruction
      # (D86); previously amber #FFB020. Still clear of all three axis hues,
      # which is the constraint this colour actually has to satisfy.
      selection:   '#FFE800',
      leader:      '#9AA0A6', # dotted handle leader lines
      # The plate under a dimension number (D87). Opaque, not a tint: the label
      # now sits over the object, and a translucent plate over a dark face is a
      # grey smear with a number somewhere in it.
      label_plate: '#FFFFFF',

      # --- handle disc ------------------------------------------------------
      # GREEN, and deliberately not our green #2 (axis_y, #2F9E44). A handle and
      # a Y dimension appearing in the same hue would be two meanings in one
      # colour, which is the exact mistake this palette already refused when it
      # rejected a blue brand accent for colliding with axis Z. This one is
      # lighter and higher-chroma, so the two never read as the same thing even
      # when a handle sits on the green shaft.
      #
      # Bright rather than neutral (D76): the near-white cube it replaced was
      # chosen not to compete with the amber silhouette, and the result was a
      # grab target the eye slid off. A handle SHOULD be the thing you notice —
      # it is the only part of the HUD you can actually take hold of. The accent
      # violet is still reserved for hover and drag, where it says "this one".
      handle_fill:  '#35D06A',
      handle_edge:  '#12161C', # ring outline and cross, on every state
      # Handles while the pointer is on a dimension NUMBER (D105). Still there,
      # still clickable, just not claiming to be what you are aiming at. Grey
      # rather than transparent: twenty-six half-visible squares read as a
      # rendering fault, twenty-six grey ones read as a set that is resting.
      handle_muted: '#C2C8D0',

      # `snap_tick` lived here until D104. It outlived the ruler it coloured by
      # two decisions, because a colour nothing asks for costs nothing and so
      # nothing notices it. Swept with the ghost ticks, which were the last
      # graduations on any shaft.

      # --- tooltip ----------------------------------------------------------
      # Dark tooltip on purpose: a light tooltip disappears against SketchUp's
      # default near-white sky, and this reads over any model.
      tooltip_fill: '#1A1D21',
      tooltip_edge: '#3A4048',
      tooltip_text: '#FFFFFF'
    }.freeze

    # Alpha values, 0-255. Kept separate from HEX so a colour can be reused at
    # several opacities without duplicating its hex.
    ALPHA = {
      dim_inactive: 200, # dimensions not currently being edited
      bbox_halo: 165,    # dark enough to separate, light enough not to read as a stroke
      axis_hint: 130,    # the orientation triad: readable, never mistaken for a dimension
      leader: 90,        # a handle's dotted tether — it explains, it does not announce
      leader_dot: 110    # and the anchor it points back to
    }.freeze

    # Two-pass halo stroke ratios. Measured from the reference product's own icon
    # artwork, where a white pass of width 14 sat under a coloured pass of width 8,
    # and a white 12 under a dark 4.
    HALO_RATIO_THIN  = 3.0 # for hairlines and glyph outlines
    HALO_RATIO_THICK = 1.9 # for structural strokes 4pt and up
    HALO_RATIO_BREAK = 4.0 # width at or above which THICK applies

    class << self
      # @param name [Symbol] key in HEX
      # @param alpha [Integer, nil] 0-255; falls back to ALPHA[name], else opaque
      # @return [Sketchup::Color]
      def color(name, alpha: nil)
        a = alpha || ALPHA[name] || 255
        cache_key = [name, a]
        cache[cache_key] ||= build(HEX.fetch(name), a)
      end

      # Axis colour by index: 0 = X, 1 = Y, 2 = Z.
      def axis(index, alpha: nil)
        color(%i[axis_x axis_y axis_z].fetch(index), alpha: alpha)
      end

      # Halo width for a given main stroke width.
      def halo_width(main_width)
        ratio = main_width >= HALO_RATIO_BREAK ? HALO_RATIO_THICK : HALO_RATIO_THIN
        main_width * ratio
      end

      def clear_cache
        @cache = nil
      end

      private

      def cache
        @cache ||= {}
      end

      def build(hex, alpha)
        rgb = hex.delete_prefix('#')
        Sketchup::Color.new(
          rgb[0, 2].to_i(16),
          rgb[2, 2].to_i(16),
          rgb[4, 2].to_i(16),
          alpha
        )
      end
    end
  end
end

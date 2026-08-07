# frozen_string_literal: true

module HtuScalePlusPlus
  # Single normalisation point for the SketchUp 2025.0 pixel-unit change.
  #
  # Up to and including SU2024, every screen coordinate the API hands us or accepts
  # is an Integer in PHYSICAL device pixels. From SU2025.0 onward they are Floats in
  # LOGICAL pixels. The change affects:
  #
  #   * x, y on every Sketchup::Tool and Sketchup::Overlay mouse callback
  #   * the point coordinates passed to View#draw2d
  #   * the Point3d returned by View#screen_coords
  #   * x, y, aperture on View#pick_helper and PickHelper#do_pick / #init
  #   * x, y on InputPoint#pick
  #
  # EVERYTHING inside HtuScalePlusPlus works in LOGICAL pixels as Float. Two reasons:
  # it is the direction the API is moving, and it makes widget geometry
  # device-independent — a 14pt button is the same physical size on a Retina panel
  # and on a 96-DPI monitor without any per-call fiddling.
  #
  # No other file in this extension may reference UI.scale_factor or branch on
  # Sketchup.version for pixel reasons. If you find yourself wanting to, the
  # conversion belongs here instead.
  module Px
    # True when the host API already speaks logical pixels natively.
    NATIVE_LOGICAL = HOST_VERSION >= 25

    class << self
      # Physical pixels per logical pixel: 2.0 on Retina, 1.0 / 1.25 / 1.5 / 2.0 on
      # Windows depending on the display-scaling setting.
      #
      # Not memoised on purpose — the user can move the window to a monitor with a
      # different scale factor mid-session, and SketchUp does not notify us.
      def scale
        return 1.0 unless UI.respond_to?(:scale_factor)

        factor = UI.scale_factor
        factor && factor > 0 ? factor.to_f : 1.0
      rescue StandardError
        1.0
      end

      # ---------------------------------------------------------------- inbound
      # API -> HtuScalePlusPlus. Call on anything the API hands us.

      # Normalise a coordinate pair from a mouse callback.
      # @return [Array(Float, Float)] logical pixels
      def in_xy(x, y)
        return [x.to_f, y.to_f] if NATIVE_LOGICAL

        factor = scale
        [x.to_f / factor, y.to_f / factor]
      end

      # Normalise a scalar distance received from the API.
      def in_len(value)
        NATIVE_LOGICAL ? value.to_f : value.to_f / scale
      end

      # Normalise View#screen_coords output.
      #
      # screen_coords is documented to return nil when the model point cannot be
      # projected (for instance the camera eye itself), so every caller must handle
      # nil. Returning nil rather than a zero point keeps that failure visible
      # instead of silently drawing at the top-left corner.
      #
      # @return [Array(Float, Float), nil] logical pixels, or nil if unprojectable
      def in_screen_point(point)
        return nil if point.nil?

        in_xy(point.x, point.y)
      end

      # --------------------------------------------------------------- outbound
      # HtuScalePlusPlus -> API. Call on anything we hand back to the API.

      def out_len(value)
        NATIVE_LOGICAL ? value.to_f : value.to_f * scale
      end

      def out_xy(x, y)
        return [x.to_f, y.to_f] if NATIVE_LOGICAL

        factor = scale
        [x.to_f * factor, y.to_f * factor]
      end

      # Build the Geom::Point3d array that View#draw2d expects from logical [x, y]
      # pairs. draw2d ignores Z, so it is always 0.
      #
      # @param pairs [Array<Array(Numeric, Numeric)>] logical-pixel pairs
      # @return [Array<Geom::Point3d>]
      def out_points(pairs)
        if NATIVE_LOGICAL
          pairs.map { |x, y| Geom::Point3d.new(x, y, 0) }
        else
          factor = scale
          pairs.map { |x, y| Geom::Point3d.new(x * factor, y * factor, 0) }
        end
      end

      # View#line_width is documented as a Float in pixels, and the 2025.0 release
      # notes describe the unit change in terms of *coordinates* without mentioning
      # line width. Since our coordinates are converted to physical pixels on
      # SU2023/2024, stroke widths must be converted the same way or strokes would
      # render at half thickness on a Retina display relative to the geometry they
      # outline.
      #
      # VERIFY ON HARDWARE: draw a 1px hairline and a 16px bar on a Retina Mac under
      # SU2024 and again under SU2026, and confirm they match physically. If they do
      # not, this method is the only place that needs changing.
      def out_width(value)
        out_len(value)
      end

      # Aperture for View#pick_helper / PickHelper#do_pick, which follows the same
      # unit convention as x/y.
      def out_aperture(value)
        out_len(value)
      end

      # ------------------------------------------------------------- perceptual
      # PHYSICAL pixels. The ONLY legitimate consumers are curve-flattening
      # tolerance and glyph tessellation bucketing: those are perceptual
      # quantities and the perceptual unit is the physical pixel.
      #
      # On SU2025+ at 2x this DIVERGES from out_len: a 15 LP label is handed to
      # draw2d as 15 (the API scales it) but must be tessellated as if 30, or it
      # is visibly faceted on exactly the panels whose owners notice.
      def device(lp)
        lp.to_f * scale
      end

      # Viewport size in LP.
      #
      # DEFENSIVE: the SU2025.0 release notes do not state whether vpwidth /
      # vpheight changed unit along with the coordinate APIs. We assume they
      # follow the same convention (physical <= 2024, logical 2025+), which is
      # what in_len encodes. This is the ONLY place that assumption lives; if
      # TC_Px_Units shows otherwise on hardware, change this method and nothing
      # else. Values are used only for clamping widgets on screen, so a wrong
      # guess is a cosmetic bug, never a maths bug.
      def vp(view)
        [in_len(view.vpwidth), in_len(view.vpheight)]
      rescue StandardError
        [1000.0, 700.0]
      end

      # Intent alias for the pick egress. Semantically identical to out_xy;
      # exists so `rake verify`'s grep gate can prove every pick call converted.
      #
      # Every view.pickray, view.pick_helper, PickHelper#do_pick, PickHelper#init
      # and InputPoint#pick in the codebase goes through this or out_xy. A pick
      # that skips it mis-picks by up to 2x on HiDPI under SU2023/2024 — and is
      # invisible on the newest host, so nobody notices until a user reports it.
      def pick_xy(x_lp, y_lp)
        out_xy(x_lp, y_lp)
      end

      # ------------------------------------------------------------------ debug
      def describe
        format(
          'Px: host=SU%<host>d native_logical=%<native>s scale_factor=%<scale>.3f',
          host: HOST_VERSION, native: NATIVE_LOGICAL, scale: scale
        )
      end
    end
  end
end

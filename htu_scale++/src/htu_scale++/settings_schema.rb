# frozen_string_literal: true

module HtuScalePlusPlus
  # THE schema. Nineteen keys, and no more without a reason that survives the
  # question "is this a choice the user makes, or a number we tuned?" — tuning
  # numbers belong in Metrics, which the audit test enforces.
  #
  # Deleted from earlier drafts, each for a specific reason:
  #
  #   units_override        the display path is Length#to_s plus sanitisation by
  #                         mandate, which cannot honour an override, and
  #                         model.options['UnitsOptions']['LengthUnit'] stops
  #                         returning anything meaningful once LengthFormat is
  #                         not Decimal.
  #   min_abs_scale         a user-writable 1e-9 defeats the degenerate guard.
  #                         The floor is derived from the target's own extent.
  #   line_width_scale      that is Px's job and nobody else's.
  #   favorites_max         one cap: Metrics::FAVORITES_CAP.
  #   reference_dims_scope  feature #12 is siblings-in-context, full stop.
  #   passive_preview       the Overlays panel checkbox already is that switch.
  #
  # docs/settings.md is generated from this file by `rake docs:settings`.
  module Settings
    define :schema_version,          :int,    SCHEMA_VERSION

    # --- gesture (features #8, #9) -------------------------------------------
    define :axis_lock,               :enum,   'free',     :values => %w[free x y z xyz]
    define :uniform_from_corner,     :bool,   true
    define :origin_mode,             :enum,   'opposite', :values => %w[handle opposite center]

    # --- dimensions (features #3, #10, #11) ----------------------------------
    define :show_dimensions,         :bool,   true
    # 'small' (12 LP), not 'medium', on the product owner's instruction (D88).
    # 12 is the documented legibility floor for Nunito Bold under a halo pass —
    # and the number now sits on an opaque plate, which is a kinder ground than
    # a halo over model geometry, so the floor has more margin than when it was
    # set. Note this default is the ONLY way a user gets it while the settings
    # dialog is withdrawn (D85).
    define :dim_text_size,           :enum,   'small',    :values => %w[small medium large]

    # --- handles (feature #6) ------------------------------------------------
    define :handles_visible,         :bool,   true
    # 'faces' is the six face-centre handles and nothing else — the same set
    # SketchUp's own Scale tool leaves when `no_scale_mask` is 120. We reach it
    # by drawing six handles instead of fourteen, NOT by writing a mask into
    # every ComponentDefinition in the document, which is what the reference
    # extension did (D74).
    #
    # Default 'all' — 26 handles — because that is what the product owner drew
    # (D76). The earlier default of 14 was a guess at restraint; the drawing is
    # evidence. `corners` and `faces` are there for people who want less.
    define :handle_set,              :enum,   'all',
           :values => %w[corners faces corners_faces all]

    # --- tooltips ------------------------------------------------------------
    # pet_toolbar_visible and pet_toolbar_follow were removed with feature #7
    # (D43). Nothing migrates: an obsolete key left in the registry is simply
    # never read, and re-declaring it later would be a fresh decision anyway.
    define :tooltips_visible,        :bool,   true

    # --- snapping (feature #14) ----------------------------------------------
    define :snap_enabled,            :bool,   false
    # 0.0 is a SENTINEL, not a value: "derive the increment from the model's
    # own unit settings". Model::Snapping resolves it; nothing else may.
    define :snap_increment,          :length, 0.0,        :min => 0.0
    define :snap_to_reference,       :bool,   true

    # --- referenced dimensions (feature #12) ---------------------------------
    define :reference_dims_enabled,  :bool,   true

    # --- scale to parent (feature #15) ---------------------------------------
    define :parent_fit_mode,         :enum,   'stretch',  :values => %w[stretch fit fill]
    define :parent_fit_axes,         :enum,   'xyz',      :values => %w[xyz xy x y z]

    # --- entry point (D74) ---------------------------------------------------
    # Pressing Scale — the native button, or the S key — activates OUR tool
    # instead of SketchUp's. Default true, because the alternative is two scale
    # tools that look the same and behave differently, and the user picking the
    # wrong one is the extension's fault, not theirs.
    #
    # The takeover is CONDITIONAL and App::ModelBinding owns the condition: a
    # selection we cannot target (loose geometry, several objects, a locked or
    # empty group) is left to the native tool, which can scale things we cannot.
    define :replace_native_scale_tool, :bool,  true

    # --- application --------------------------------------------------------
    # Seeded onto a FRESH overlay only, never onto one the user has already
    # unchecked for this model. See Interact::OverlayInstaller.
    define :overlay_enabled_default, :bool,   true
    define :log_level,               :enum,   'error',    :values => %w[off error warn info debug]
    define :log_to_file,             :bool,   false
  end
end

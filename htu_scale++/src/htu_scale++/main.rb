# frozen_string_literal: true

module HtuScalePlusPlus
  # THE LOAD CHAIN. Order matters and is the dependency order from
  # docs/PLAN.md §3 — a file may only name constants from a strictly lower
  # layer at load time, so loading them in layer order means a missing entry
  # here fails immediately and loudly rather than at the first mouse move.
  #
  # Sketchup.require, never require_relative: require_relative cannot load the
  # .rbe files the Extension Warehouse produces from an encrypted submission,
  # so an extension that works perfectly in development would simply never
  # load once released. `rake verify` greps for it.
  FILES = [
    # L0 — no dependencies on anything of ours
    'errors',
    'platform',
    'px',
    'metrics',
    'palette',
    'signal',
    'log',
    'guard',
    'json_store',
    'settings',
    'settings_schema',
    # L1 — geometry and the glyph asset
    'geo/vec2',
    'geo/oriented_box',
    'render/text/length_format',
    'render/text/flatten',
    'render/text/tess',
    'render/text/font',
    'render/text/cache',
    # L2 — screen-space hit testing, units, the text interface
    'units',
    'ui2d/hit_regions',
    'render/text/renderer',
    # L3 — model
    'model/baseline',
    'model/target',
    'model/target_resolver',
    'model/solver',
    'model/applier',
    'model/snapping',
    'model/parent_fit',
    'model/reference_dims',
    'model/favorites',
    'model/favorites_csv',
    # L4 — rendering
    'render/prims',
    'render/canvas',
    'render/projector',
    'render/icons',
    'render/perf',
    'render/repaint',
    'render/extents',
    'render/parts/silhouette',
    'render/parts/reference_ghosts',
    'render/parts/handles',
    'render/parts/dimensions',
    'render/parts/snap_ticks',
    'render/parts/tooltip',
    'render/layout',
    'render/hud',
    # L5 — interaction
    'interact/modifiers',
    'interact/cursors',
    'interact/machine',
    'interact/vcb',
    'interact/gesture',
    'interact/actions',
    'interact/context_menu',
    'interact/scale_tool',
    'interact/overlay_installer',
    'interact/scale_overlay',
    # L6 — dialogs
    'dialogs/host',
    'dialogs/settings_dialog',
    'dialogs/favorites_dialog',
    # L7 — application
    'app/session',
    'app/commands',
    'app/toolbar',
    'app/menus',
    'app/observers',
    'app/model_binding',
    'app/boot'
  ].freeze

  FILES.each { |name| Sketchup.require(File.join(PATH, name)) }

  unless file_loaded?(__FILE__)
    boot
    file_loaded(__FILE__)
  end
end

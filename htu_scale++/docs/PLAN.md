# HtuScalePlusPlus — Unified Implementation Plan (v1.0, authoritative)

**Status:** final. This supersedes the four design slices and all three critiques. Where this document and any slice disagree, this document wins. Every question an implementer can ask is answered here; if you find one that is not, treat the *simplest* option consistent with §1 as decided and log it in `docs/decisions.md`.

**Ground truth check performed.** `d:\htu_scale++` already exists and contains: `src/htu_scale++.rb` (root loader, working), `src/htu_scale++/px.rb`, `src/htu_scale++/palette.rb`, `Rakefile`, `.rubocop.yml`, `Gemfile`, `tools/build_glyphs.js`, `tools/fonts/Nunito-Bold.ttf` + `OFL.txt`. **The glyph JSON asset does not exist yet** — the generator has never been run. All four existing Ruby files are adopted as-is (extended, not rewritten). Two critiques asserted facts about on-disk state that are wrong: there is no committed `nunito-bold.json`, and `px.rb`'s `out_xy`/`out_aperture` *already are* the pick egress that api-correctness #3 says is missing.

---

## 1. Scope and platform contract

| Item | Decision |
|---|---|
| Product / module / folder | HtuScalePlusPlus / `HtuScalePlusPlus` / `htu_scale++` |
| Root | `d:\htu_scale++` (exists) |
| Hosts | SU2023–SU2026, Windows + macOS. `MIN_SU_VERSION = 23`. |
| Ruby syntax floor | **2.7.** No endless `def`, no `Data.define`, no `Hash#except`, no `Array#intersect?`, no anonymous block forwarding, no `in` pattern matching. Allowed: `filter_map`, `Struct.new(keyword_init: true)`, `&.`, `<<~`. |
| Features | **17 in v1.0.** Nothing is deferred to v1.1. Feature #7, the cursor-following pet toolbar, was **removed by the product owner** after M3 — see D43 in `docs/decisions.md`. Every edit below marked *(D43)* follows from that one decision. |
| Targets | **Exactly one** `Group` or `ComponentInstance` at a time. Multi-selection is refused with a status hint. Loose geometry, `Image`, `SectionPlane`, `Text`, `Dimension` are refused. |
| Font | Nunito **Bold** (the static Bold already fetched into `tools/fonts/`), OFL 1.1, shipped as a subsetted outline JSON derivative + `OFL.txt`. |
| HtmlDialog stack | Vanilla HTML/CSS/JS, ES2017, flexbox/grid only, `Aerilius/sketchup-bridge` vendored (see §12.3). |
| Undo | One `start_operation`/`commit_operation` pair per user gesture or command. `Model::Applier` is the only module that calls those three methods. |

**Rejected finding (the only one).** *pragmatism #9* proposes shipping 12 features in v1.0 and deferring Favorites (#13) and Referenced Dimensions (#12) to v1.1. **Rejected:** the user explicitly chose all features for the first version. Its *ordering* advice is accepted in full — #12 and #13 are built last, in M7, and both are scope-trimmed (§10, §9).

Everything else flagged BLOCKER or MAJOR by the three critiques is fixed below. Dispositions are tabulated in §14.

---

## 2. Definitive file tree

`src/htu_scale++.rb` and the four existing files stay exactly where they are. Filename case is load-bearing (macOS APFS bug in `Sketchup.require`) — all lowercase snake_case, no exceptions.

```
d:\htu_scale++\
├─ Gemfile                      (exists)
├─ Rakefile                     (exists — extended, §13)
├─ .rubocop.yml                 (exists — extended, §13)
├─ .github/workflows/ci.yml
├─ docs/
│  ├─ decisions.md
│  ├─ settings.md               (generated)
│  └─ qa/manual-checklist.md
├─ tools/
│  ├─ build_glyphs.js           (exists — extended, §7.1)
│  ├─ build_icons.rb
│  ├─ package.json, package-lock.json, node_modules/
│  └─ fonts/Nunito-Bold.ttf, OFL.txt      (exists)
├─ test/
│  ├─ support/{su_stub.rb, fake_view.rb, recording_canvas.rb, golden/}
│  ├─ unit/                     (Tier 1 — plain MRI, CI)
│  │  ├─ tc_layering.rb         tc_px.rb            tc_settings.rb
│  │  ├─ tc_units.rb            tc_length_format.rb tc_flatten.rb
│  │  ├─ tc_tess.rb             tc_oriented_box.rb  tc_solver.rb
│  │  ├─ tc_snapping.rb         tc_parent_fit.rb    tc_favorites_csv.rb
│  │  ├─ tc_hit_regions.rb      tc_layout.rb        tc_machine.rb
│  │  └─ tc_settings_audit.rb   tc_syntax_27.rb
│  └─ testup/                   (Tier 2 — inside SketchUp)
│     ├─ TC_Px_Units.rb         TC_Overlay_Install.rb  TC_Tool_Lifecycle.rb
│     ├─ TC_Applier_Undo.rb     TC_Draw_Smoke.rb       TC_Glyph_Format.rb
│     ├─ TC_Nested_Target.rb    TC_Settings_Roundtrip.rb TC_Dialog_Bridge.rb
│     └─ TC_Single_Operation.rb
└─ src/
   ├─ htu_scale++.rb             (exists — root loader, unchanged except description)
   └─ htu_scale++/
      ├─ main.rb
      ├─ errors.rb              HtuScalePlusPlus::{Error,StateError,DegenerateScaleError,LimitError}
      ├─ platform.rb            HtuScalePlusPlus::Platform
      ├─ px.rb                  HtuScalePlusPlus::Px             (exists — extended)
      ├─ metrics.rb             HtuScalePlusPlus::Metrics
      ├─ palette.rb             HtuScalePlusPlus::Palette        (exists — extended)
      ├─ signal.rb              HtuScalePlusPlus::Signal
      ├─ log.rb                 HtuScalePlusPlus::Log
      ├─ guard.rb               HtuScalePlusPlus.guard, HtuScalePlusPlus::DrawBreaker
      ├─ settings.rb            HtuScalePlusPlus::Settings
      ├─ settings_schema.rb     (reopens Settings)
      ├─ json_store.rb          HtuScalePlusPlus::JsonStore
      ├─ units.rb               HtuScalePlusPlus::Units
      ├─ geo/
      │  ├─ vec2.rb             Geo::Vec2
      │  └─ oriented_box.rb     Geo::OrientedBox
      ├─ ui2d/
      │  └─ hit_regions.rb      UI2D::HitRegions, UI2D::HitRegions::Entry
      │                         (widget.rb deleted with feature #7 — D43)
      ├─ model/
      │  ├─ target.rb           Model::Target
      │  ├─ target_resolver.rb  Model::TargetResolver
      │  ├─ baseline.rb         Model::Baseline
      │  ├─ solver.rb           Model::Solver, Model::Solver::Plan
      │  ├─ applier.rb          Model::Applier
      │  ├─ snapping.rb         Model::Snapping
      │  ├─ reference_dims.rb   Model::ReferenceDims
      │  ├─ parent_fit.rb       Model::ParentFit
      │  ├─ favorites.rb        Model::Favorites, Model::Favorites::Row
      │  └─ favorites_csv.rb    Model::FavoritesCsv
      ├─ render/
      │  ├─ text/
      │  │  ├─ length_format.rb Render::Text::LengthFormat
      │  │  ├─ font.rb          Render::Text::Font
      │  │  ├─ flatten.rb       Render::Text::Flatten
      │  │  ├─ tess.rb          Render::Text::Tess
      │  │  ├─ cache.rb         Render::Text::Cache
      │  │  └─ renderer.rb      Render::Text::Renderer
      │  ├─ prims.rb            Render::Prims
      │  ├─ canvas.rb           Render::Canvas
      │  ├─ projector.rb        Render::Projector
      │  ├─ icons.rb            Render::Icons
      │  ├─ layout.rb           Render::Layout{,::Input,::Handle,::DimPlacement}
      │  ├─ parts/
      │  │  ├─ silhouette.rb    dimensions.rb   handles.rb
      │  │  ├─ tooltip.rb       snap_ticks.rb   reference_ghosts.rb
      │  │  └─                  (pet_toolbar.rb removed — D43)
      │  ├─ hud.rb              Render::Hud
      │  ├─ extents.rb          Render::Extents
      │  ├─ repaint.rb          Render::Repaint
      │  └─ perf.rb             Render::Perf
      ├─ interact/
      │  ├─ machine.rb          Interact::Machine
      │  ├─ modifiers.rb        Interact::Modifiers
      │  ├─ cursors.rb          Interact::Cursors
      │  ├─ vcb.rb              Interact::Vcb
      │  ├─ actions.rb          Interact::Actions
      │  ├─ context_menu.rb     Interact::ContextMenu
      │  ├─ gesture.rb          Interact::Gesture
      │  ├─ scale_tool.rb       Interact::ScaleTool
      │  ├─ scale_overlay.rb    Interact::ScaleOverlay
      │  └─ overlay_installer.rb Interact::OverlayInstaller
      ├─ dialogs/
      │  ├─ host.rb             Dialogs::Host
      │  ├─ favorites_dialog.rb Dialogs::FavoritesDialog
      │  └─ settings_dialog.rb  Dialogs::SettingsDialog
      ├─ app/
      │  ├─ session.rb          HtuScalePlusPlus::Session
      │  ├─ model_binding.rb    App::ModelBinding
      │  ├─ observers.rb        App::Observers::{App,Selection,Model,Entities,Units}
      │  ├─ commands.rb         App::Commands
      │  ├─ toolbar.rb          App::Toolbar
      │  ├─ menus.rb            App::Menus
      │  └─ boot.rb             HtuScalePlusPlus.boot / .shutdown
      └─ assets/
         ├─ glyphs/nunito-bold.json, nunito-bold.meta.json, OFL.txt
         ├─ icons/*.svg *.pdf *.24.png *.32.png
         ├─ cursors/*.png
         └─ html/{favorites.html, settings.html, css/ps.css, js/ps.js}
```

**Deleted from the slices, permanently:** `geom/mat4`, `geom/vec2` as a class, `core/settings` `:json` type, `unsupported.rb`, `render/scene`, `render/scene_builder`, `render/painter`, `render/text/polygon_filler`, `render/text/glyph_font`, `render/text/path_flattener`, `render/text/glyph_cache`, `render/text/text_layout`, `render/text/text_painter`, `state/*`, `Prof`, `Theme`, `Gfx::*`, `Glyph::*`, `Space::ObbBuilder`, `Lru`, `RefDims`, `ResetStore`, `SelectionWatcher`, `DragContext`, `OriginalTransform`, `core/color`, `core/keys`, `core/json_store`'s chunked-registry favourites store.

**Namespace rules (non-negotiable):**
1. `HtuScalePlusPlus::Geom` is **forbidden** — it shadows `::Geom` inside the module and every `Geom::Point3d` in the extension would break. Use `HtuScalePlusPlus::Geo`.
2. Cross-cutting singletons are flat (`Px`, `Palette`, `Metrics`, `Settings`, `Units`, `Log`, `Signal`, `JsonStore`, `Session`); subsystems are namespaced by folder.
3. One constant per concept. There is exactly one `Px`, one `Session`, one `Layout`, one selection observer, one text-size table, one glyph cache key, one zero-scale guard, one favourites cap.

---

## 3. Module / dependency map

Eight layers. **The graph is acyclic.** The enforced rule: *a file may name constants only from strictly lower layers at load time; same-layer references must be call-time only; no file may name a constant from a higher layer at all — higher layers reach lower ones by calling, lower layers reach higher ones only through parameters passed in.*

```
L0  errors · platform · px · metrics · palette · signal · log · guard · settings ·
    settings_schema · json_store
L1  geo/vec2 · geo/oriented_box · render/text/length_format · render/text/flatten ·
    render/text/tess · render/text/font · render/text/cache
L2  units · ui2d/hit_regions · ui2d/widget · render/text/renderer
L3  model/target · target_resolver · baseline · solver · applier · snapping ·
    reference_dims · parent_fit · favorites · favorites_csv
L4  render/prims · canvas · projector · icons · perf · repaint · extents ·
    render/parts/* · render/layout · render/hud
L5  interact/machine · modifiers · cursors · vcb · actions · context_menu ·
    gesture · scale_tool · scale_overlay · overlay_installer
L6  dialogs/host · favorites_dialog · settings_dialog
L7  app/session · model_binding · observers · commands · toolbar · menus · boot
```

Three inversions worth calling out, because they are what make the graph acyclic:

* **`Render::Layout` never names `Session`.** It is a pure function of `(view, Layout::Input)`. `Session` (L7) builds the `Input` struct and owns the `Layout` instance. This kills the renderer-slice's `Session.current` global and makes layout Tier-1 testable.
* **`Interact::ScaleTool` never names `Session`.** The session is injected at construction (`ScaleTool.new(session)`), duck-typed.
* **`Units.format` delegates down to `Render::Text::LengthFormat.sanitize`** (L1), so length formatting has one owner and `render/` never calls `to_s`/`to_l` itself.

`test/unit/tc_layering.rb` parses every `src/**/*.rb`, extracts `HtuScalePlusPlus::`-rooted constant references, maps each file to its layer from a table in the test, and fails on any reference to an equal-or-higher layer that is not inside a method body marked `# call-time:`. It also fails if a file in `render/` matches `/\bview\.draw_points|GL_POINTS|view\.draw\(/`.

---

## 4. Definitive interface contracts

Exact signatures at every subsystem boundary. Anything not listed here is private to its file.

### 4.1 Pixel units — `HtuScalePlusPlus::Px`

Canonical 2D unit throughout the extension is **LP = logical pixel = DIP = CSS px**, `Float`. There is one name for it: **LP**. All `_dip` suffixes from the architecture slice are gone.

```ruby
Px::NATIVE_LOGICAL                       # => Boolean (HOST_VERSION >= 25)
Px.scale                                 # => Float, physical px per LP, never memoised
# inbound: API -> LP
Px.in_xy(x, y)                           # => [Float, Float]   mouse callbacks
Px.in_len(v)                             # => Float            vpwidth/vpheight, apertures
Px.in_screen_point(pt3d_or_nil)          # => [Float,Float] | nil
# outbound: LP -> API
Px.out_xy(x, y)                          # => [Float,Float]  pickray / pick_helper /
                                         #    InputPoint#pick / draw_text anchor
Px.out_len(v)                            # => Float
Px.out_points(pairs)                     # => Array<Geom::Point3d>  for draw2d
Px.out_width(v)                          # => Float          view.line_width
Px.out_aperture(v)                       # => Float
# physical, for tessellation tolerance ONLY
Px.device(lp)                            # => Float  lp * scale
Px.vp(view)                              # => [Float, Float] viewport size in LP
Px.describe                              # => String, diagnostics
```

`Px.out_xy` **is** the pick egress. Every `view.pickray`, `view.pick_helper`, `PickHelper#do_pick`, `PickHelper#init`, `InputPoint#pick` and `view.draw_text` anchor goes through it. RuboCop-adjacent grep gate in `rake verify` fails the build if `pickray|pick_helper|do_pick|InputPoint` appears on a line that does not also contain `Px.out_xy` or `Px.out_aperture`.

**No calibration probe.** `Platform::LOGICAL_SCREEN_COORDS` (`HOST_VERSION >= 25`) plus `UI.scale_factor` fully determine the ratio; a runtime probe can only disagree with the truth and cannot be unit-tested meaningfully. Tier 2 `TC_Px_Units` and Tier 3's DPI matrix verify it against real hardware.

### 4.2 Constants — `HtuScalePlusPlus::Metrics`, `HtuScalePlusPlus::Palette`

`Metrics` holds every render tuning number as a frozen constant in LP. Not settings. Users never see them.

```ruby
Metrics::SILHOUETTE_W        = 2.0
Metrics::DIM_OFFSET          = 26.0
Metrics::DIM_EXT_OVERSHOOT   = 6.0
Metrics::DIM_ARROW           = 8.0
Metrics::DIM_LINE_W          = 1.5
Metrics::ACTIVE_BOX_PAD      = 4.0
Metrics::HANDLE_OFFSET       = 34.0
Metrics::HANDLE_SIZE         = 9.0
Metrics::HANDLE_HIT_SLOP     = 3.0
Metrics::TOOLTIP_DWELL_S     = 0.45
Metrics::REPAINT_MIN_MS      = 16
# PILL_H / PILL_BTN_D / PILL_GAP / PILL_OFFSET / FOLLOW_DEADBAND: removed (D43)
Metrics::TEXT_SIZE           = { 'small' => 12.0, 'medium' => 15.0, 'large' => 19.0 }.freeze
Metrics::MIN_SPAN_PX         = 24.0
Metrics::MIN_EXTENT_IN       = 1.0e-3
Metrics::CIRCLE_SEGS         = 16
Metrics::HANDLE_CAP          = 26
Metrics::GLYPH_TOL_PX        = 0.35
Metrics::REF_DIM_CAP         = 200
Metrics::REF_DIM_BUDGET_S    = 0.10
Metrics::FAVORITES_CAP       = 500          # THE single favourites limit
```

`Metrics` contains **no text-size constant other than `TEXT_SIZE`**, and `TEXT_SIZE` is 12/15/19 — the 11/13/16 triple is deleted (12.0 is glyphtext's derived legibility floor; 11 closes Nunito Bold's counters under the halo). `tc_settings_audit.rb` asserts `Metrics` defines no key that also exists in `Settings.defs`.

`Palette` (on disk) gains one token — `bbox_halo: '#12161C'` at alpha 165 — because a white halo on the amber silhouette is invisible against a white viewport. `Palette.halo_width(main)` already exists and is the single source of halo ratio.

### 4.3 Geometry — `HtuScalePlusPlus::Geo`

```ruby
Geo::Vec2.norm(dx, dy)                   # => [Float, Float] unit, [0.0,0.0] if degenerate
Geo::Vec2.len(dx, dy)                    # => Float
Geo::Vec2.dot(ax, ay, bx, by)            # => Float
Geo::Vec2.perp(dx, dy)                   # => [Float, Float]

Geo::OrientedBox.from_definition(defn)   # => OrientedBox   (DEF space, axis-aligned there)
box.corners_def                          # => Array<Geom::Point3d>(8)  L/R x F/B x B/T order
box.center_def                           # => Geom::Point3d
box.spans_def                            # => [Float,Float,Float]  x,y,z extents, inches
box.corner_def(ix, iy, iz)               # => Geom::Point3d   ix/iy/iz in {0,1}
box.face_center_def(axis, side)          # => Geom::Point3d   axis 0..2, side 0|1
box.edge_center_def(axis, s1, s2)        # => Geom::Point3d
box.empty?                               # => Boolean  (any span < 1e-9)
```

`OrientedBox` is built from `definition.bounds` only. `instance.bounds` is never read anywhere in the codebase (grep gate in `rake verify`).

### 4.4 Target — `HtuScalePlusPlus::Model`

```ruby
Model::TargetResolver.from_selection(model)   # => Model::Target | nil
Model::TargetResolver.reason                 # => String | nil  ("select one group…")

Model::Target#entity          # => Sketchup::Group | ComponentInstance
Model::Target#entity_id       # => Integer   cached at acquisition (onElementRemoved)
Model::Target#definition      # => Sketchup::ComponentDefinition
Model::Target#model           # => Sketchup::Model
Model::Target#box             # => Geo::OrientedBox      (DEF space)
Model::Target#t0              # => Geom::Transformation  pre-gesture, context space
Model::Target#refresh_t0!     # => self
Model::Target#edit_tf         # => Geom::Transformation  model.edit_transform at acquisition
Model::Target#to_world        # => Geom::Transformation  edit_tf * entity.transformation
Model::Target#to_world0       # => Geom::Transformation  edit_tf * t0
Model::Target#axis_len(i)     # => Float  |column i| of to_world0, inches per DEF unit
Model::Target#length(i)       # => Float  spans_def[i] * axis_len(i), inches (live)
Model::Target#dynamic?        # => Boolean
Model::Target#valid?          # => Boolean
Model::Target#xform_key       # => String  cheap fingerprint of entity.transformation
```

`to_world` is the single answer to "the active edit context". `model.edit_transform` is read once at acquisition and re-read on `onActivePathChanged`. Every projection uses `to_world`; every solve uses DEF space.

### 4.5 Solver — pure Floats, zero SketchUp types in or out

```ruby
Model::Solver::Plan = Struct.new(
  :axes,          # Array<Integer> subset of [0,1,2] actually being scaled
  :factors,       # [Float,Float,Float]  1.0 on untouched axes
  :fixed_def,     # [Float,Float,Float]  fixed point in DEF coords
  :lengths,       # [Float,Float,Float]  resulting world lengths, inches
  keyword_init: true
)

Model::Solver.grip(handle_role, handle_index, axis_lock, origin_mode, box)
# => { anchor_def:, fixed_def:, dirs_def:, axes:, uniform: }   pure Hash of Floats

Model::Solver.plan_from_drag(grip, box, axis_lens, gain, du_lp)
#   gain  : { axis_index => Float pixels_per_unit_factor }  (>= Metrics::MIN_SPAN_PX)
#   du_lp : [Float, Float] cursor travel in LP since mouse-down
# => Plan

Model::Solver.plan_from_lengths(grip, box, axis_lens, lengths)  # => Plan   (VCB / favourite)
Model::Solver.clamp(plan, box, axis_lens)                       # => Plan   (never singular)
```

### 4.6 Applier — the ONLY module that touches operations

```ruby
Model::Applier.busy?                              # => Boolean
Model::Applier.transaction(model, name) { }       # => Object  yields; commits on truthy,
                                                  #    aborts on falsy/raise. Never nests.
Model::Applier.begin_gesture(target, name)        # => true    (records baseline)
Model::Applier.update_gesture(target, plan)       # => Geom::Transformation applied
Model::Applier.end_gesture                       # => Boolean
Model::Applier.cancel_gesture                    # => Boolean
Model::Applier.forget_gesture                    # => Boolean (external undo: no abort)
Model::Applier.compose(target, plan)              # => Geom::Transformation  pure, testable
```

`Applier.busy?` is checked at the top of **every** command, dialog callback and menu item. `Interact::Gesture` is the only caller of `begin/update/end/cancel_gesture`.

### 4.7 Hit registry — `HtuScalePlusPlus::UI2D::HitRegions`

```ruby
UI2D::HitRegions::Entry = Struct.new(:kind, :id, :payload, :z, :shape, :enabled,
                                    keyword_init: true)
#   kind    : :handle | :dim_label | :button | :chrome
#   id      : Symbol or Integer, unique within a frame
#   payload : Layout::Handle | Layout::DimPlacement   (UI2D::Widget gone — D43)
registry = UI2D::HitRegions.new
registry.clear!
registry.circle(kind:, id:, payload:, z:, cx:, cy:, r:, enabled: true)   # => Entry
registry.rect(kind:, id:, payload:, z:, x:, y:, w:, h:, enabled: true)   # => Entry
registry.quad(kind:, id:, payload:, z:, pts:, enabled: true)             # => Entry
registry.hit(x_lp, y_lp)                # => Entry | nil   highest z, enabled only
registry.hit_any(x_lp, y_lp)            # => Entry | nil   includes disabled
registry.size                           # => Integer
```

### 4.8 Layout — pure function of view + input

```ruby
Render::Layout::Input = Struct.new(
  :target, :machine_state, :hover_id, :active_dim, :dragging_handle_id,
  :cursor_lp, :axis_lock, :origin_mode, :show_dimensions,
  :handles_visible, :handle_set, :text_size,
  :tooltips_visible, :snap_ticks, :reference_values, :epoch,
  keyword_init: true)     # pill_anchor_lp, pet_toolbar_visible removed (D43)

Render::Layout::Handle = Struct.new(
  :id,             # Symbol, e.g. :c_101, :f_x1, :e_z01  — stable across frames
  :role,           # :corner | :face | :edge
  :index,          # Integer 0..25, stable ordering
  :axes,           # Array<Integer> axes this handle can drive
  :uniform,        # Boolean (corner in :free lock)
  :anchor_def,     # [Float,Float,Float]
  :opposite_def,   # [Float,Float,Float]
  :anchor_lp,      # [Float,Float]   true projected position
  :draw_lp,        # [Float,Float]   pixel-displaced position
  :radius_lp,      # Float
  :state,          # :idle | :hover | :active
  keyword_init: true)

Render::Layout::DimPlacement = Struct.new(
  :axis,           # 0|1|2
  :length_in,      # Float inches
  :label,          # String, already formatted + sanitised + downcased
  :a_lp, :b_lp,    # [Float,Float] dimension line endpoints
  :ext_a_lp, :ext_b_lp,   # extension line segments, 2 pairs each
  :mid_lp,         # [Float,Float]
  :dir_lp,         # [Float,Float] unit, already flip-resolved
  :flipped,        # Boolean
  :text_w, :text_asc, :text_desc,   # Float LP, from Renderer.measure
  :box_quad_lp,    # Array<[Float,Float]>(4) rotated active-state box
  :hit_quad_lp,    # Array<[Float,Float]>(4) always present, even when inactive
  :active,         # Boolean
  keyword_init: true)

layout = Render::Layout.new
layout.ensure!(view, input)          # => Boolean (rebuilt?)  NEVER calls view.draw*
layout.handles                       # => Array<Handle>
layout.dims                          # => Array<DimPlacement>  (0..3 entries)
layout.silhouette_segments           # => Array<Float> flat LP pairs, 24 values
layout.centroid_lp                   # => [Float,Float]
layout.registry                      # => UI2D::HitRegions
layout.tooltip                       # => Hash | nil     (layout.widgets: D43)
layout.invalidate!(*tiers)           # tiers: :target, :frame, :text, :theme
layout.flip_state                    # => Hash{Integer=>Boolean}  hysteresis, owned HERE
```

**Flip hysteresis lives in `Layout`, not in the text renderer.** That closes coherence #11: the box quad, the hit quad and the glyph baseline all derive from one `dir_lp`.

### 4.9 Canvas and primitives

```ruby
Render::Prims.pack(pairs)                    # => Array<Geom::Point3d>  (== Px.out_points)
Render::Prims.disc_tris(cx, cy, r, segs)     # => Array<Float> flat LP, 6 per triangle
Render::Prims.rrect_tris(x, y, w, h, r, segs)
Render::Prims.rrect_outline(x, y, w, h, r, segs)  # => flat LP pairs for GL_LINES
Render::Prims.quad_tris(pts4)
Render::Prims.arrow_tris(tip, dir, len, half_w)
Render::Prims.cube_glyph(cx, cy, size)       # => { faces: flat, outline: flat, spokes: flat }
Render::Prims.polyline_to_lines(flat_pts, closed)  # => flat GL_LINES pairs

canvas = Render::Canvas.new(view)
canvas.forget!                               # forget assumed pen state
canvas.restore_defaults!
canvas.lines(flat_lp, color, width, stipple = '')
canvas.halo_lines(flat_lp, color, width, stipple = '', halo: nil)
canvas.tris(flat_lp, color)
canvas.quads(flat_lp, color)
canvas.text_fallback(x_lp, y_lp, str, size_lp, color, align)
```

**Batching law.** Only `GL_LINES`, `GL_TRIANGLES` and `GL_QUADS` may batch disjoint shapes in one call. `GL_TRIANGLE_FAN`, `GL_POLYGON`, `GL_LINE_STRIP` and `GL_LINE_LOOP` consume the whole array as one shape and are **never** used for batched content. `GL_POINTS` and `view.draw_points` are banned outright (SU2024 draw2d bug). Discs and cube faces are pre-triangulated at layout time.

### 4.10 Text

```ruby
Render::Text::LengthFormat.subset            # => Set<String>  derived from the ASSET keys
Render::Text::LengthFormat.sanitize(str)     # => String  translit + downcase + TOFU
Render::Text::LengthFormat.missing_report    # => Hash{String=>Integer}

Units.format(inches)                         # => String  model formatter, honours suppressed units
Units.format_dimension(inches, model)        # => String  viewport dimension, always names current unit
Units.parse(str)                             # => Length | nil   (rescues ArgumentError)
Units.parse_multi(str)                       # => Array<Length> | nil  1 or 3 tokens
Units.parse_factor(str)                      # => Float | nil    dimensionless, uses to_f

Render::Text::Font.default                   # => Font | nil
font.available?                              # => Boolean
font.load_error                              # => String | nil
font.units_per_em                            # => Integer
font.advance(char)                           # => Float em units
font.commands(char)                          # => Array<Array>

Render::Text::Flatten.contours(cmds, tol_em) # => Array<Array<Float>> flat em pairs
Render::Text::Tess.triangulate(contours)     # => Array<Float> flat em, 6 per triangle
Render::Text::Cache.tris(char, bucket)       # => Array<Float>
Render::Text::Cache.outline(char, bucket)    # => Array<Float> flat GL_LINES em pairs
Render::Text::Cache.clear!

Render::Text::Renderer.measure(str, size_lp)
# => { w: Float, asc: Float, desc: Float, bucket: Integer }
Render::Text::Renderer.draw(canvas, str, size_lp, origin_lp, dir_lp, color, halo:)
# => Boolean (false => fallback was used)
Render::Text::Renderer.degraded?
```

`measure` and `draw` derive `bucket` from the same expression (`Px.device(size_lp).round`), so the active box always fits the text it wraps.

### 4.11 Session — sole owner of shared interaction state

```ruby
Session.new(model)
session.model / #layout / #machine / #breaker / #target / #target=
session.tool_state              # => :none | :active | :suspended
session.tool_state=(sym)
session.tool_active?            # => tool_state == :active
session.hover_id / #hover_id=(id_or_nil)     # => Boolean dirty
session.active_dim / #active_dim=(axis_or_nil)
session.cursor_lp / #cursor_lp=(pair)   # records only; no repaint (D43)
session.tooltip_deadline        # Float monotonic seconds | nil
session.reference_values        # => Array<Hash>
session.reference_epoch / #mark_reference_dirty!
session.epoch                   # Integer, bumped by invalidate
session.on_change               # => Signal
session.layout_input            # => Render::Layout::Input
session.invalidate(*reasons)    # bumps epoch, invalidates layout tiers, calls Repaint
session.note_degraded(kind, reason)
session.diagnostics             # => Hash for the diagnostics panel
```

**One invalidation entry point.** `session.invalidate(:selection)` etc. is the *only* thing that both dirties caches and calls `Render::Repaint.request(model.active_view, reason)`. `App::ModelBinding#refresh!`, the `Settings.on_change` subscriber, `Applier.update_gesture` and the Tool all funnel here. That closes coherence #20.

### 4.12 Repaint / Perf

```ruby
Render::Repaint.request(view, reason)   # => Boolean (issued?)  throttle Metrics::REPAINT_MIN_MS
Render::Repaint.force(view)             # bypass throttle (state changed discretely)
Render::Perf.sample(ms)                 # log/diagnostics only — NO behaviour
Render::Perf.average                    # => Float
```

Throttle rule: a request is issued immediately if `reason` is discrete (`:hover`, `:mode`, `:selection`, `:drag`, `:active_dim`, `:settings`); a continuous reason (`:cursor`) is dropped if under 16 ms has elapsed and flushed on the next move. **(D43)** With the pet toolbar gone nothing tracks the raw pointer, so `Session#cursor_lp=` records without invalidating and the continuous path now serves only the tooltip dwell; the follow deadband is deleted along with the pill.

**There is no LOD governor.** `Render::Perf` measures and logs. Static caps only (`HANDLE_CAP`, `CIRCLE_SEGS`, `handle_set`). Nothing at runtime may ever remove an interactive element or a dimension label.

### 4.13 Hud / Extents

```ruby
Render::Hud.draw(session, view, mode)   # mode: :active | :passive
Render::Extents.for(session, view)      # => Geom::BoundingBox, guaranteed NON-EMPTY
```

`Extents.for` returns the 8 world OBB corners; on nil target or any raise it returns `model.bounds` when non-empty, else a 1"-cube box around `view.camera.target`. **`camera.eye` is never added** (it drags the near plane forward and clips the user's model — pragmatism #15 accepted, renderer §8.5 overruled). Both `ScaleTool#getExtents` and `ScaleOverlay#getExtents` delegate here; there is one implementation and it cannot return an empty box.

---

## 5. Load-bearing code

All samples are Ruby 2.7-parseable. Copy them literally.

### 5.1 Pixel-unit abstraction layer — additions to the existing `px.rb`

The on-disk file stays. Append inside `class << self`:

```ruby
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
      def pick_xy(x_lp, y_lp)
        out_xy(x_lp, y_lp)
      end
```

Every call site pattern, memorised:

| API | Conversion |
|---|---|
| `onMouseMove(flags,x,y,view)` | `x_lp, y_lp = Px.in_xy(x, y)` |
| `view.screen_coords(pt)` | `Px.in_screen_point(view.screen_coords(pt))` — **handle nil, never fake a point** |
| `view.draw2d(GL_LINES, pts)` | `Px.out_points(pairs)` |
| `view.line_width = w` | `[Px.out_width(w), 1.0].max` |
| `view.pickray(x, y)` | `view.pickray(*Px.pick_xy(x_lp, y_lp))` |
| `view.pick_helper(x, y, ap)` | `view.pick_helper(*Px.pick_xy(x_lp, y_lp), Px.out_aperture(ap))` |
| `inputpoint.pick(view, x, y)` | `ip.pick(view, *Px.pick_xy(x_lp, y_lp))` |
| `view.draw_text(pt, …)` | anchor via `Px.out_xy`, size via `Px.out_len` on ≤2024, raw LP on 2025+ |
| tessellation tolerance | `Px.device(size_lp)` |
| viewport clamp | `Px.vp(view)` |

### 5.2 Halo-stroke primitives — `render/canvas.rb`

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    # The ONLY writer of view.line_width / drawing_color / line_stipple in the
    # whole extension. Memoises pen state so a 50-call frame issues ~12 state
    # changes, and restores defaults on the way out so we never leak stipple
    # into another vendor's overlay.
    class Canvas
      SOLID = ''

      def initialize(view)
        @view = view
        forget!
      end

      # We cannot know what another overlay left behind, so assume nothing.
      def forget!
        @color = nil
        @width = nil
        @stipple = nil
      end

      def restore_defaults!
        @view.line_stipple = SOLID
        @view.line_width = 1.0
        @stipple = SOLID
        @width = 1.0
      rescue StandardError
        nil
      end

      # flat_lp: [x0,y0, x1,y1, ...] consumed as GL_LINES pairs.
      def lines(flat_lp, color, width, stipple = SOLID)
        return if flat_lp.nil? || flat_lp.size < 4

        pen(color, width, stipple)
        @view.draw2d(GL_LINES, Px.out_points(each_pair(flat_lp)))
        nil
      end

      # THE two-pass halo. Pass 1 is a THICK pass in the halo colour, pass 2 the
      # coloured stroke thinner on top. Ratio comes from Palette.halo_width
      # (3.0 for hairlines, 1.9 above 4 LP) -- one source, never a setting.
      #
      # Both passes are batched GL_LINES, so a whole label's outline or all 12
      # silhouette edges cost exactly 2 draw calls regardless of vertex count.
      # Interleaving per shape would let each halo gnaw its neighbour's fill,
      # because draw2d composites in call order with no depth test.
      def halo_lines(flat_lp, color, width, stipple = SOLID, halo: nil)
        return if flat_lp.nil? || flat_lp.size < 4

        w = width.to_f
        if halo != false
          hw = [Palette.halo_width(w), 8.0].min   # >8 LP is clamped by some GL drivers
          lines(flat_lp, halo || Palette.color(:halo, alpha: 205), hw, stipple)
        end
        lines(flat_lp, color, w, stipple)
        nil
      end

      # flat_lp: 6 floats per triangle.
      def tris(flat_lp, color)
        return if flat_lp.nil? || flat_lp.size < 6

        pen(color, nil, nil)
        @view.draw2d(GL_TRIANGLES, Px.out_points(each_pair(flat_lp)))
        nil
      end

      def quads(flat_lp, color)
        return if flat_lp.nil? || flat_lp.size < 8

        pen(color, nil, nil)
        @view.draw2d(GL_QUADS, Px.out_points(each_pair(flat_lp)))
        nil
      end

      # Unrotated fallback text. Three-way branch, in ONE place, because
      # draw_text's :size is POINTS on Windows and PIXELS on Mac up to SU2024,
      # and draw_text has auto-scaled by UI.scale_factor since SU2017 -- so it
      # takes LOGICAL sizes while its ANCHOR follows the draw2d convention.
      def text_fallback(x_lp, y_lp, str, size_lp, color, align = TextAlignCenter)
        ax, ay = Px.out_xy(x_lp, y_lp)
        opts = { :color => color, :align => align,
                 :vertical_align => TextVerticalAlignCenter, :bold => true }
        if Platform::TEXT_PIXEL_SIZE
          opts[:pixel_size] = size_lp.round
        elsif Platform::WINDOWS
          opts[:size] = (size_lp * 0.75).round      # px @96dpi -> points
        else
          opts[:size] = size_lp.round
        end
        @view.draw_text(Geom::Point3d.new(ax, ay, 0), str, opts)
        true
      rescue StandardError
        false
      end

      private

      def pen(color, width, stipple)
        if color && !color.equal?(@color)
          @view.drawing_color = color
          @color = color
        end
        if width
          w = [Px.out_width(width), 1.0].max      # SU2026 clamps; negative raises
          if @width != w
            @view.line_width = w
            @width = w
          end
        end
        return if stipple.nil? || @stipple == stipple

        @view.line_stipple = stipple
        @stipple = stipple
      end

      def each_pair(flat)
        out = Array.new(flat.size / 2)
        i = 0
        j = 0
        while i < flat.size - 1
          out[j] = [flat[i], flat[i + 1]]
          i += 2
          j += 1
        end
        out
      end
    end
  end
end
```

### 5.3 Widget hit-test registry — `ui2d/hit_regions.rb`

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module UI2D
    # PickHelper and InputPoint cast a ray at MODEL geometry. There is no API
    # that can hit-test our own draw2d output. So every widget records its
    # screen-space shape as it is laid out, and onMouseMove / onLButtonDown do
    # plain 2D maths against the raw x,y (normalised through Px.in_xy).
    #
    # Drawing and hit-testing MUST consume the same numbers: parts/* read shapes
    # off the Layout structs, and the registry is filled from those same structs
    # in the same pass. Nothing re-derives a position.
    class HitRegions
      Entry = Struct.new(:kind, :id, :payload, :z, :shape, :enabled,
                         keyword_init: true)

      def initialize
        @entries = []
      end

      def clear!
        @entries.clear
        self
      end

      def size
        @entries.size
      end

      def circle(kind:, id:, payload:, z:, cx:, cy:, r:, enabled: true)
        push(kind, id, payload, z, [:circle, cx.to_f, cy.to_f, r.to_f], enabled)
      end

      def rect(kind:, id:, payload:, z:, x:, y:, w:, h:, enabled: true)
        push(kind, id, payload, z, [:rect, x.to_f, y.to_f, w.to_f, h.to_f], enabled)
      end

      # pts: Array of 4 [x,y] in order, convex, wound consistently.
      def quad(kind:, id:, payload:, z:, pts:, enabled: true)
        push(kind, id, payload, z, [:quad, pts], enabled)
      end

      def hit(x, y)
        find_hit(x, y, true)
      end

      def hit_any(x, y)
        find_hit(x, y, false)
      end

      private

      def push(kind, id, payload, z, shape, enabled)
        e = Entry.new(:kind => kind, :id => id, :payload => payload, :z => z,
                      :shape => shape, :enabled => enabled)
        @entries << e
        e
      end

      # Topmost wins. Ties break toward the LATER insertion, which matches the
      # painter order in Hud (later layers draw on top), so what looks clickable
      # is clickable.
      def find_hit(x, y, require_enabled)
        best = nil
        i = @entries.size - 1
        while i >= 0
          e = @entries[i]
          i -= 1
          next if require_enabled && !e.enabled
          next unless inside?(e.shape, x, y)
          return e if best.nil? || e.z >= best.z

          best = e
        end
        best
      end

      def inside?(shape, x, y)
        case shape[0]
        when :circle
          dx = x - shape[1]
          dy = y - shape[2]
          (dx * dx) + (dy * dy) <= shape[3] * shape[3]
        when :rect
          x >= shape[1] && x <= shape[1] + shape[3] &&
            y >= shape[2] && y <= shape[2] + shape[4]
        when :quad
          point_in_quad?(shape[1], x, y)
        else
          false
        end
      end

      # Winding-agnostic convex test: all cross products share a sign.
      def point_in_quad?(pts, x, y)
        sign = 0
        i = 0
        while i < 4
          ax, ay = pts[i]
          bx, by = pts[(i + 1) % 4]
          cross = ((bx - ax) * (y - ay)) - ((by - ay) * (x - ax))
          if cross > 1e-9
            return false if sign < 0

            sign = 1
          elsif cross < -1e-9
            return false if sign > 0

            sign = -1
          end
          i += 1
        end
        true
      end
    end
  end
end
```

Z-layer constants (also the Hud paint order — one list, §6.1): silhouette 10, leaders 20, ref ghosts 30, dim lines 40, dim text + active box 50, handles 60, snap ticks 70, tooltip 90. **80 was the pet toolbar and is left as a gap (D43)** — the numbers are shared with the hit registry, and renumbering a published z-order to close a hole is how two lists quietly stop agreeing.

### 5.4 Handle pixel-displacement algorithm — `render/parts/handles.rb` (layout half)

This is the whole point of feature #6, and the naive version has two failure modes (NaN on a zero radial vector, and still-overlapping handles in orthographic views). Both are handled.

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Parts
      module Handles
        # Deterministic fallback angles, one per handle index. Used when the
        # radial vector degenerates (handle projects onto the centroid: looking
        # straight down an axis at a face handle, or a corner exactly behind the
        # centre). Golden-angle spread so no two indices collide.
        FALLBACK_ANGLE = Array.new(26) { |i| i * 2.399963229728653 }

        # role/index enumeration is STABLE and shared with Solver.grip:
        #   0..7   corners   (ix,iy,iz bits)
        #   8..13  faces     (axis*2 + side)
        #   14..25 edges     (axis, s1, s2)
        def self.build(target, input, projector, registry)
          box = target.box
          defs = enumerate(box, input.handle_set)
          items = []
          cx, cy = projector.centroid_lp
          return items if cx.nil?

          # ---- 1. project, radially displace -----------------------------
          defs.each do |d|
            p = projector.to_lp(d[:anchor_def])
            next if p.nil?                       # screen_coords returned nil: skip,
                                                 # and register NO hit region for it

            rx = p[0] - cx
            ry = p[1] - cy
            len = Math.sqrt((rx * rx) + (ry * ry))
            if len < 0.5
              a = FALLBACK_ANGLE[d[:index]]
              ux = Math.cos(a)
              uy = Math.sin(a)
            else
              ux = rx / len
              uy = ry / len
            end
            off = Metrics::HANDLE_OFFSET
            items << Layout::Handle.new(
              :id => d[:id], :role => d[:role], :index => d[:index],
              :axes => d[:axes], :uniform => d[:uniform],
              :anchor_def => d[:anchor_def], :opposite_def => d[:opposite_def],
              :anchor_lp => p,
              :draw_lp => [p[0] + (ux * off), p[1] + (uy * off)],
              :radius_lp => (Metrics::HANDLE_SIZE * 0.5) + Metrics::HANDLE_HIT_SLOP,
              :state => :idle
            )
          end

          # ---- 2. one de-overlap relaxation pass -------------------------
          # A fixed pixel offset along the RADIAL direction makes the offset
          # zoom-independent, but two handles that project to nearly the same
          # screen point share a radial direction and stay coincident after
          # offsetting -- exactly what happens in Top/Front/Side views, which is
          # where users live. One relaxation pass fixes it for <= 26 items and
          # costs microseconds. The honest promise is "handles remain
          # separable", not "handles never coincide before relaxation".
          separate!(items, Metrics::HANDLE_SIZE + 2.0)

          # ---- 3. state + hit regions ------------------------------------
          items.each do |h|
            h.state = if input.dragging_handle_id == h.id then :active
                      elsif input.hover_id == h.id then :hover
                      else :idle
                      end
            registry.circle(:kind => :handle, :id => h.id, :payload => h, :z => 60,
                            :cx => h.draw_lp[0], :cy => h.draw_lp[1], :r => h.radius_lp)
          end
          items
        end

        def self.separate!(items, min_d)
          n = items.size
          return if n < 2

          items.sort_by! { |h| h.draw_lp[0] }
          i = 0
          while i < n - 1
            j = i + 1
            while j < n
              a = items[i].draw_lp
              b = items[j].draw_lp
              dx = b[0] - a[0]
              break if dx > min_d          # sorted by x: no later item can be closer

              dy = b[1] - a[1]
              d = Math.sqrt((dx * dx) + (dy * dy))
              if d < min_d
                if d < 1.0e-6
                  ux = 1.0
                  uy = 0.0
                  d = 1.0e-6
                else
                  ux = dx / d
                  uy = dy / d
                end
                push = (min_d - d) * 0.5
                a[0] -= ux * push
                a[1] -= uy * push
                b[0] += ux * push
                b[1] += uy * push
              end
              j += 1
            end
            i += 1
          end
          nil
        end
      end
    end
  end
end
```

The leader line is drawn from `draw_lp` back to `anchor_lp` (which lies between the displaced handle and the centroid), stippled `"."` in `Palette.color(:leader, alpha: 175)`, all leaders batched into one `GL_LINES` call. Handle glyph = `Prims.cube_glyph` → three quads-as-triangles + a hex outline (halo + colour) + three spokes; fills batched per distinct shade, outlines batched wholesale.

### 5.5 Glyph tessellation — decision and implementation

**Decision, final (revised at M6 — see D62):** scanline decomposition into trapezoids under the **nonzero winding rule**, emitted as batched `GL_QUADS`, cached per `[char, bucket]` in em space.

**What this section said before, and why it was wrong.** It specified ear clipping with hole bridging, and overrode the brief's "use nonzero winding for counters/holes" on the grounds that a winding rule is unreachable: no stencil buffer, no `glEnable`, no shader access from Ruby. That is true of the GL pipeline and it does not follow for the tessellator, which can apply the winding rule itself before a single vertex reaches GL. The harness in §14 is what settled it: run over every glyph at every bucket, the area invariant failed on `e`, where ear clipping ran out of ears and bailed with a fifth of the letter missing. Nunito Bold's `e` is one contour that traces the bowl, detours through the crossbar and comes back, **crossing itself** — and ear clipping's first assumption is a simple polygon. 47 of the 86 characters in the asset self-overlap, including every digit but `0`; ear clipping survived the others only by stacking triangles over the overlap, which is invisible because the fill is opaque.

**The algorithm.** Cut the glyph into horizontal bands at every vertex y and at every edge crossing, so that within a band the active edge set is fixed and no two of its edges cross. Sample the winding number along the band's midline; every stretch where it is non-zero becomes one trapezoid, its slanted sides evaluated on the exact edges that bounded it. This is not an approximation of the contour set — it is an exact decomposition of it, and the only approximation left in the pipeline is the flattening that produced the contours. A counter needs no special case: it is a ring wound the other way and the scanline walks past it. `GL_QUADS` rather than `GL_TRIANGLES` because a trapezoid is four vertices as a quad and six as two triangles, and quads batch under the same law (§4). Triangulation is affine-invariant, so we tessellate **once per (char, bucket) in em units** and apply the rotate+scale+translate per frame — that is what makes rotated text affordable.

Counters in the shipped subset, all verified by name in `tc_tess`: `0 4 6 8 9 a b d e g o p q A B D O P Q R`.

Asset contract (adopt on-disk reality, extend the generator):

```
src/htu_scale++/assets/glyphs/nunito-bold.json          COMMITTED
src/htu_scale++/assets/glyphs/nunito-bold.meta.json     COMMITTED
src/htu_scale++/assets/glyphs/OFL.txt                   COMMITTED
```
Commands are **arrays**, as `build_glyphs.js` already emits: `["M",x,y]`, `["L",x,y]`, `["Q",x1,y1,x,y]`, `["C",x1,y1,x2,y2,x,y]`, `["Z"]`. Y points **up** in font units. Weight is **Bold** (the generator already refuses anything else — trap 2 in its header is real and that guard ships). Three additions to `build_glyphs.js`: emit `"format":"htuscaleplusplus.glyphs/1"`, `"fontSha256"`, `"subsetSha256"`; write the sidecar `.meta.json`; and keep `CHARSET` exactly as it is (it already covers all four `LengthFormat` modes plus uppercase, `{}`, `?!#%`, `×`, `°`). `LengthFormat.subset` is derived from the loaded asset's `glyphs` keys at runtime — so the Ruby subset can never drift from the asset, and the drift test the glyphtext slice wanted becomes structurally impossible.

The JSON contains non-ASCII (`×`, `°`), so it is read with an explicit encoding.

```ruby
# frozen_string_literal: true

require 'json'   # plain require: this is stdlib, not an intra-extension file

module HtuScalePlusPlus
  module Render
    module Text
      class Font
        FORMAT = 'htuscaleplusplus.glyphs/1'

        attr_reader :load_error, :units_per_em, :ascender, :descender, :cap_height

        def self.default
          @default ||= new(File.join(HtuScalePlusPlus::PATH, 'assets', 'glyphs',
                                     'nunito-bold.json'))
        end

        def initialize(path)
          @path = path
          @state = :failed          # set BEFORE touching the disk
          @glyphs = {}
          @load_error = nil
          load!
        end

        def available?
          @state == :ok
        end

        def chars
          @glyphs.keys
        end

        def advance(char)
          g = @glyphs[char]
          g ? g['adv'].to_f : 0.0
        end

        def commands(char)
          g = @glyphs[char]
          g ? g['cmds'] : nil
        end

        private

        def load!
          raw = File.read(@path, :mode => 'r:UTF-8')
          data = JSON.parse(raw)
          fmt = data['format']
          # Fail LOUDLY on schema drift: a silent fallback would ship the
          # product permanently unrotated and nobody would notice.
          if fmt && fmt != FORMAT
            @load_error = "glyph asset format #{fmt.inspect}, expected #{FORMAT.inspect}"
            Log.error(@load_error)
            return
          end
          @units_per_em = data['unitsPerEm'].to_i
          @ascender = data['ascender'].to_f
          @descender = data['descender'].to_f
          @cap_height = (data['capHeight'] || (@units_per_em * 0.71)).to_f
          @glyphs = data['glyphs'] || {}
          if @units_per_em <= 0 || @glyphs.empty?
            @load_error = 'glyph asset has no metrics or no glyphs'
            Log.error(@load_error)
            return
          end
          @state = :ok
        rescue Errno::ENOENT
          @load_error = "glyph asset missing: #{@path}"
          Log.error(@load_error)
        rescue JSON::ParserError => e
          @load_error = "glyph asset unparseable: #{e.message}"
          Log.error(@load_error)
        rescue StandardError => e
          @load_error = "glyph asset load failed: #{e.class}: #{e.message}"
          Log.error(@load_error)
        end
      end
    end
  end
end
```

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Render
    module Text
      # Command list -> closed polygonal contours, flat [x0,y0,x1,y1,...] in em.
      module Flatten
        def self.contours(cmds, tol_em)
          out = []
          cur = nil
          cx = 0.0
          cy = 0.0
          sx = 0.0
          sy = 0.0
          cmds.each do |c|
            case c[0]
            when 'M'
              out << cur if cur && cur.size >= 6
              cx = c[1].to_f
              cy = c[2].to_f
              sx = cx
              sy = cy
              cur = [cx, cy]
            when 'L'
              next if cur.nil?

              cx = c[1].to_f
              cy = c[2].to_f
              cur << cx << cy
            when 'Q'
              next if cur.nil?

              x1 = c[1].to_f
              y1 = c[2].to_f
              x = c[3].to_f
              y = c[4].to_f
              n = steps(dev(cx, cy, x1, y1, x, y), tol_em)
              i = 1
              while i <= n
                t = i.to_f / n
                mt = 1.0 - t
                a = mt * mt
                b = 2.0 * mt * t
                d = t * t
                cur << ((a * cx) + (b * x1) + (d * x)) << ((a * cy) + (b * y1) + (d * y))
                i += 1
              end
              cx = x
              cy = y
            when 'C'
              next if cur.nil?

              x1 = c[1].to_f
              y1 = c[2].to_f
              x2 = c[3].to_f
              y2 = c[4].to_f
              x = c[5].to_f
              y = c[6].to_f
              n = steps([dev(cx, cy, x1, y1, x, y), dev(cx, cy, x2, y2, x, y)].max, tol_em)
              i = 1
              while i <= n
                t = i.to_f / n
                mt = 1.0 - t
                a = mt * mt * mt
                b = 3.0 * mt * mt * t
                d = 3.0 * mt * t * t
                e = t * t * t
                cur << ((a * cx) + (b * x1) + (d * x2) + (e * x)) \
                    << ((a * cy) + (b * y1) + (d * y2) + (e * y))
                i += 1
              end
              cx = x
              cy = y
            when 'Z'
              out << cur if cur && cur.size >= 6
              cur = nil
              cx = sx
              cy = sy
            end
          end
          out << cur if cur && cur.size >= 6
          out.map { |c| dedup(c) }.select { |c| c.size >= 6 }
        end

        # Perpendicular distance of a control point from the chord: a cheap,
        # conservative proxy for curve flatness.
        def self.dev(x0, y0, cxp, cyp, x1, y1)
          dx = x1 - x0
          dy = y1 - y0
          len = Math.sqrt((dx * dx) + (dy * dy))
          return Math.sqrt(((cxp - x0)**2) + ((cyp - y0)**2)) if len < 1.0e-9

          (((cxp - x0) * dy) - ((cyp - y0) * dx)).abs / len
        end

        def self.steps(deviation, tol_em)
          return 1 if deviation <= tol_em

          n = Math.sqrt(deviation / tol_em).ceil * 2
          n < 2 ? 2 : (n > 24 ? 24 : n)
        end

        def self.dedup(flat)
          out = [flat[0], flat[1]]
          i = 2
          while i < flat.size - 1
            if ((flat[i] - out[-2]).abs > 1.0e-7) || ((flat[i + 1] - out[-1]).abs > 1.0e-7)
              out << flat[i] << flat[i + 1]
            end
            i += 2
          end
          # drop a closing duplicate of the start point
          if out.size >= 6 && (out[0] - out[-2]).abs < 1.0e-7 && (out[1] - out[-1]).abs < 1.0e-7
            out.pop
            out.pop
          end
          out
        end
      end
    end
  end
end
```

`src/htu_scale++/render/text/tess.rb` — the module is ~180 lines and the file itself is the reference; a copy here would rot. The shape:

```
Tess.quads(contours) -> Array<Float>, 8 per trapezoid, GL_QUADS order

  edges_of   drop horizontal edges (they cross no scanline), keep a winding
             sign per edge
  bands      every vertex y, plus every proper edge-edge crossing y, sorted
             and deduplicated. The crossing split is what guarantees that no
             trapezoid comes out twisted into a bowtie.
  band       walk the midline crossings left to right, accumulate the winding
             number, and open a span on 0 -> non-zero, close it on
             non-zero -> 0
  trapezoid  evaluate the two bounding edges at the band's OWN top and bottom,
             not at the midline — that is what keeps it exact rather than
             stepped, and it makes adjacent bands share bit-identical vertices
             so no seam can open between them
```

Never raises; worst case returns `[]`. `MAX_SPLITS` caps the crossing search so that a substituted font with pathological outlines costs a slow build rather than an unbounded one, and says so in the log.

Cache — a plain Hash, no LRU. The live working set is ≤ 3 text sizes × ≤ 2 scale factors × ~70 chars; it never approaches a cap, so eviction can only introduce bugs.

```ruby
module HtuScalePlusPlus
  module Render
    module Text
      module Cache
        def self.bucket_for(size_lp)
          Px.device(size_lp).round      # THE one bucket function, project-wide
        end

        def self.tris(char, bucket)
          store[[char, bucket]] ||= build(char, bucket)[:tris]
        end

        def self.outline(char, bucket)
          store[[char, :o, bucket]] ||= build(char, bucket)[:outline]
        end

        def self.clear!
          @store = nil
          @scale = nil
        end

        def self.sync_scale!
          s = Px.scale
          clear! if @scale && (@scale - s).abs > 1.0e-6
          @scale = s
        end

        def self.store
          @store ||= {}
        end

        def self.build(char, bucket)
          font = Font.default
          cmds = font && font.available? ? font.commands(char) : nil
          return { :tris => [], :outline => [] } if cmds.nil?

          tol_em = Metrics::GLYPH_TOL_PX / [bucket, 1].max.to_f * font.units_per_em
          contours = Flatten.contours(cmds, tol_em)
          outline = []
          contours.each { |c| outline.concat(Prims.polyline_to_lines(c, true)) }
          { :tris => Tess.triangulate(contours), :outline => outline }
        end
      end
    end
  end
end
```

Per-frame draw: `Renderer.draw` walks the string, accumulates each glyph's cached em-space trapezoids through one 2×2 rotate + uniform scale + translate derived from `dir_lp` and `origin_lp`, appends to flat arrays — all outlines, then all fills — and issues **two** calls per label (`canvas.lines(outline_flat, halo_colour, halo_w)` then `canvas.quads(fill_flat, colour)`). Screen y points down and glyph y points up: that flip is one sign in the 2×2, applied per drawn vertex rather than baked into every cached glyph. Halo is a batched **`GL_LINES`** stroke of the outlines (a true dilation), never `GL_LINE_STRIP` — a strip would draw spurious segments between contours and between glyphs, a visible web across every label.

A **third** call appears only when some glyph produced contours but no fill: those contours are stroked again in the text colour, so the character is outlined rather than absent. `Cache` takes the outline before the fill and keeps it whatever happens to the fill, which is what makes that guarantee real (D64).

Fallback chain, three independent classes, none able to raise out of `draw`: asset won't load → `available? == false`, `draw` returns false and `Canvas#text_fallback` draws horizontal centred text at the right place, colour, size and value; runtime raise → `degrade!` (idempotent, session-wide) + fallback for this frame and all subsequent ones + `session.note_degraded(:glyphs, reason)`; one glyph tessellates to nothing → the outline pass still draws it, so the character is outlined rather than missing. Out-of-subset character → translit → downcase → **visible TOFU box**, never a silent drop (`150 mm` rendering as `150 m` is wrong data presented as correct — the worst possible failure for a dimension tool). Under fallback the renderer draws **text only** — the active-state box is always `Layout`'s job.

### 5.6 Scale transform computation — `model/solver.rb` + `model/applier.rb`

**The multiplication side, settled by derivation, once.**

`instance.transformation` maps DEFINITION coordinates into the instance's **containing context**, not the world. So:

* We build the oriented box from `definition.bounds` — its axes and corners are **DEF-space** quantities.
* The fixed point and the three scale factors are therefore DEF-space quantities.
* `S = Geom::Transformation.scaling(fixed_def, fx, fy, fz)` is a **DEF-space** operator.
* Composing DEF-then-map gives `entity.transformation = t0 * S` — **right-multiply**.

There is no world→parent inversion anywhere, because we never build a world-space scaling operator. `Applier`'s left-multiply and its comment are **deleted**; the engine slice's DEF-space rule is correct and is the only rule. `model.edit_transform` is used for exactly two things: projecting to screen (`to_world = edit_tf * entity.transformation`), and nothing else. Multi-target union is deleted with v1's single-target decision, which removes the one case that would have needed a shared world frame.

**Sensitivity, settled.** Gain is derived from **screen** travel, not model span. `f = 1 + du_model/span_model` gives a factor in the hundreds per pixel on a 0.01″ panel — the exact geometry that motivated feature #6 — so the feature designed for thin objects would be unusable on them.

Universal formula, one line, all three origin modes and all four axis locks:

```
f_i = 1 + (Δcursor_lp · d_i) / g_i
```
* `d_i` — unit screen direction of DEF axis `i`, **signed outward at the grabbed handle** (sign = sign of the grabbed corner's DEF coordinate relative to the box centre).
* `g_i` — LP distance from the mode's fixed point to the grabbed anchor, along `d_i`, clamped to `≥ Metrics::MIN_SPAN_PX` (24 LP).

The mode's `k` factor falls out automatically: origin `opposite` → `g` = full projected span; `center` → half span (so the factor doubles, correctly); `handle` → fixed point is the grabbed corner, `g` is measured to the opposite corner and `d` still points outward at the grab, so dragging away from the body grows it. No per-mode branch in the arithmetic.

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # Pure Floats in, pure Floats out. No Geom types, no SketchUp calls.
    # 100% Tier-1 testable, which is the whole reason `geom/mat4` was deleted:
    # a hand-rolled matrix library can only prove it agrees with itself, and the
    # one bug class that matters (wrong side, wrong fixed point) lives in the
    # three lines of composition that CI cannot see anyway.
    module Solver
      Plan = Struct.new(:axes, :factors, :fixed_def, :lengths, keyword_init: true)

      # handle: Render::Layout::Handle (only its pure fields are read)
      def self.grip(handle, axis_lock, origin_mode, box)
        c = box.center_def
        a = handle.anchor_def
        o = handle.opposite_def
        signs = [0, 1, 2].map do |i|
          d = a[i] - [c.x, c.y, c.z][i]
          d.abs < 1.0e-9 ? 0.0 : (d.negative? ? -1.0 : 1.0)
        end
        uniform = axis_lock == 'xyz' || (axis_lock == 'free' && handle.role == :corner &&
                                         Settings.uniform_from_corner)
        axes = case axis_lock
               when 'x' then [0]
               when 'y' then [1]
               when 'z' then [2]
               when 'xyz' then [0, 1, 2]
               else handle.axes
               end
        fixed = case origin_mode
                when 'center' then [c.x, c.y, c.z]
                when 'handle' then a.dup
                else o.dup                       # 'opposite' is the default
                end
        ref = origin_mode == 'handle' ? o.dup : a.dup
        { :anchor_def => a.dup, :opposite_def => o.dup, :fixed_def => fixed,
          :ref_def => ref, :signs => signs, :axes => axes, :uniform => uniform }
      end

      # gain: { axis_index => Float LP per unit factor }, already floored.
      # dirs: { axis_index => [Float,Float] unit LP, outward at the grab }
      def self.plan_from_drag(grip, box, axis_lens, gain, dirs, du_lp)
        f = [1.0, 1.0, 1.0]
        if grip[:uniform]
          i = grip[:axes].first || 0
          d = dirs[i] || [1.0, 0.0]
          g = gain[i] || Metrics::MIN_SPAN_PX
          k = 1.0 + (((du_lp[0] * d[0]) + (du_lp[1] * d[1])) / g)
          f = [k, k, k]
        else
          grip[:axes].each do |i|
            d = dirs[i] || [1.0, 0.0]
            g = gain[i] || Metrics::MIN_SPAN_PX
            f[i] = 1.0 + (((du_lp[0] * d[0]) + (du_lp[1] * d[1])) / g)
          end
        end
        clamp(build(grip, box, axis_lens, f), box, axis_lens)
      end

      # lengths: [Float|nil, ...] desired WORLD lengths in inches (VCB, favourite,
      # reference dim, parent fit). nil leaves that axis alone.
      def self.plan_from_lengths(grip, box, axis_lens, lengths)
        spans = box.spans_def
        f = [1.0, 1.0, 1.0]
        [0, 1, 2].each do |i|
          want = lengths[i]
          next if want.nil?

          cur = spans[i] * axis_lens[i]
          next if cur.abs < 1.0e-12

          f[i] = want.to_f / cur
        end
        if grip[:uniform]
          driver = [0, 1, 2].find { |i| lengths[i] }
          f = [f[driver], f[driver], f[driver]] if driver
        end
        clamp(build(grip, box, axis_lens, f), box, axis_lens)
      end

      # A zero or near-zero factor is unrecoverable on SU2023-2025 (silent
      # flatten) and an ArgumentError on SU2026. The floor is derived from the
      # target's OWN extent so it is expressed in model units on every axis:
      # a dimensionless 1e-6 floor on a 100" object yields a 1e-4" extent, well
      # under SketchUp's ~1e-3" tolerance, i.e. flattened anyway.
      def self.clamp(plan, box, axis_lens)
        spans = box.spans_def
        f = plan.factors.dup
        [0, 1, 2].each do |i|
          scale_i = spans[i] * axis_lens[i]
          floor = scale_i.abs < 1.0e-12 ? 1.0 : (Metrics::MIN_EXTENT_IN / scale_i).abs
          floor = 1.0e-6 if floor < 1.0e-6
          next if f[i].abs >= floor

          # Clamp on |f|, never on f: negative scale is intentional mirroring
          # and is API-equivalent to the native Flip tool. Clamp rather than
          # raise: during a drag the user WILL sweep through zero, and throwing
          # every frame is not a user experience.
          f[i] = f[i].negative? ? -floor : floor
        end
        Plan.new(:axes => plan.axes, :factors => f, :fixed_def => plan.fixed_def,
                 :lengths => [0, 1, 2].map { |i| spans[i] * axis_lens[i] * f[i] })
      end

      def self.build(grip, box, axis_lens, f)
        spans = box.spans_def
        Plan.new(:axes => grip[:axes], :factors => f, :fixed_def => grip[:fixed_def],
                 :lengths => [0, 1, 2].map { |i| spans[i] * axis_lens[i] * f[i] })
      end
    end
  end
end
```

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Model
    # THE ONLY module in HtuScalePlusPlus that calls start_operation /
    # commit_operation / abort_operation. Every drag, menu command, toolbar
    # button and dialog callback goes through here. Operations cannot nest --
    # starting one implicitly commits the open one -- so a second manager would
    # silently commit half a drag. There is no second manager.
    module Applier
      class << self
        def busy?
          !@open.nil?
        end

        def in_gesture?
          !@gesture.nil?
        end

        # Generic single-shot operation (Scale to Parent, Reset, Clear, Apply
        # Favourite). Commits on a truthy block result, aborts otherwise.
        # We NEVER pass transparent = true, so abort_operation is always legal.
        # next_transparent is deprecated and never passed.
        def transaction(model, name)
          raise HtuScalePlusPlus::StateError, 'operation already open' if @open

          model.start_operation(name, true)
          @open = model
          ok = false
          begin
            ok = yield
          ensure
            begin
              ok ? model.commit_operation : model.abort_operation
            rescue StandardError => e
              Log.exception('Applier.transaction close', e)
            end
            @open = nil
          end
          ok
        end

        def begin_gesture(target, name)
          raise HtuScalePlusPlus::StateError, 'operation already open' if @open

          target.refresh_t0!
          model = target.model
          model.start_operation(name, true)     # disable_ui: a drag emits many updates
          @open = model
          @gesture = target
          # Baseline is captured HERE, from the CACHED PRE-DRAG t0 -- not at
          # commit time, and not from the live transformation. Capturing at the
          # end records the already-scaled matrix, and first-write-wins would
          # make Reset a permanent no-op that survives save/reload.
          Baseline.remember(target.entity, target.t0)
          true
        end

        def update_gesture(target, plan)
          raise HtuScalePlusPlus::StateError, 'no gesture' unless @gesture

          tf = compose(target, plan)
          target.entity.transformation = tf
          tf
        end

        def end_gesture
          t = @gesture
          return false unless t

          model = @open
          # Clear the marker BEFORE committing. Since SU2016 all queued observer
          # events fire during commit_operation, so leaving in_gesture? true
          # here would suppress the very post-commit re-snapshot we rely on.
          @gesture = nil
          @open = nil
          model.commit_operation
          true
        rescue StandardError => e
          Log.exception('Applier.end_gesture', e)
          @gesture = nil
          @open = nil
          false
        end

        def cancel_gesture
          model = @open
          @gesture = nil
          @open = nil
          return false unless model

          model.abort_operation
          true
        end

        # External undo landed (onCancel reason 2): the operation is already
        # gone. Aborting a non-existent operation raises, so we only forget.
        def forget_gesture
          @gesture = nil
          @open = nil
          true
        end

        # Pure and testable: no operation, no assignment.
        #
        # RIGHT-multiply. `plan.fixed_def` and `plan.factors` are DEFINITION-space
        # quantities (the oriented box comes from definition.bounds), and
        # entity.transformation maps DEF -> containing context. Composing
        # DEF-then-map is t0 * S. Left-multiplying would apply S in the parent's
        # frame, which is the "scales about the wrong point" bug -- and it is
        # PARENT space, not world space, whatever a comment might claim.
        def compose(target, plan)
          fx, fy, fz = plan.factors
          fixed = Geom::Point3d.new(*plan.fixed_def)
          s = Geom::Transformation.scaling(fixed, fx, fy, fz)
          target.t0 * s
        end
      end
    end
  end
end
```

`Baseline` (`model/baseline.rb`) replaces both `OriginalTransform` and `ResetStore`: one attribute dictionary `'HtuScalePlusPlus'`, keys `'tf0'` (16 Floats) and `'tf0_v'` (1), API `remember(entity, tf)` / `read(entity)` / `exist?(entity)` / `forget(entity)`, plus a per-session read-through memo keyed on `entityID`. Attributes on a `ComponentInstance` are per-instance, so no `make_unique` — and we never touch `definition.entities`, so `make_unique` appears nowhere in the codebase.

### 5.7 Gesture state machine — `interact/machine.rb`

Pure object, no SketchUp types, fully Tier-1 testable. This is the single answer to "what happens to an active dimension when a drag starts", which seven features all mutate.

```ruby
# frozen_string_literal: true

module HtuScalePlusPlus
  module Interact
    # States:
    #   :idle          nothing hovered
    #   :hover         a widget is under the cursor (handle / dim / button)
    #   :dim_active    a dimension is armed for typing; VCB owns the caret
    #   :dragging      left button held on a handle; an operation is OPEN
    #
    # :dim_active and :dragging are MUTUALLY EXCLUSIVE. l_down on a handle wins
    # and cancels :dim_active. Escape is never handled in onKeyDown (returning
    # true there suppresses onCancel(0)); it arrives as :cancel from onCancel.
    class Machine
      STATES = %i[idle hover dim_active dragging].freeze

      attr_reader :state, :hover, :active_dim, :drag_handle

      def initialize
        reset!
      end

      def reset!
        @state = :idle
        @hover = nil
        @active_dim = nil
        @drag_handle = nil
        self
      end

      # event: Symbol; ctx: Hash. Returns Array<Symbol> of effects for the Tool
      # to execute. The machine itself performs NO side effects -- that is what
      # makes it testable and what stops seven features drifting apart.
      def handle(event, ctx = {})
        case event
        when :mouse_move   then on_move(ctx)
        when :l_down       then on_down(ctx)
        when :l_up         then on_up(ctx)
        when :key_return   then on_return
        when :cancel       then on_cancel(ctx)
        when :user_text    then on_user_text(ctx)
        when :selection_change, :target_lost then hard_reset
        when :deactivate   then hard_reset
        else []
        end
      end

      private

      def on_move(ctx)
        entry = ctx[:entry]
        id = entry && entry.id
        return [] if @state == :dragging && id == @hover

        if @state == :dragging
          @hover = id
          return %i[drag_update repaint]
        end
        return [] if id == @hover

        @hover = id
        @state = if id.nil?
                   @active_dim ? :dim_active : :idle
                 else
                   @active_dim ? :dim_active : :hover
                 end
        %i[cursor repaint tooltip_arm]
      end

      def on_down(ctx)
        entry = ctx[:entry]
        return %i[deselect_dim repaint] if entry.nil? && @active_dim && (@active_dim = nil).nil?

        return [] if entry.nil?

        case entry.kind
        when :handle
          @active_dim = nil            # a drag always wins
          @drag_handle = entry.payload
          @state = :dragging
          %i[drag_begin repaint]
        when :dim_label
          @active_dim = entry.payload.axis
          @state = :dim_active
          %i[vcb_arm repaint]
        when :button
          %i[action_invoke repaint]
        else
          []
        end
      end

      def on_up(_ctx)
        return [] unless @state == :dragging

        @drag_handle = nil
        @state = @hover ? :hover : :idle
        %i[drag_commit repaint]
      end

      # Return with a dimension armed but no text typed: advance to the next
      # axis, which is the only affordance the VCB permits (there is no
      # per-keystroke VCB callback, so there is no live echo to advance).
      def on_return
        return [] unless @state == :dim_active

        @active_dim = (@active_dim + 1) % 3
        %i[vcb_arm repaint]
      end

      def on_cancel(ctx)
        if @state == :dragging
          @drag_handle = nil
          @state = :idle
          return ctx[:external_undo] ? %i[drag_forget repaint] : %i[drag_cancel repaint]
        end
        if @active_dim
          @active_dim = nil
          @state = @hover ? :hover : :idle
          return %i[vcb_clear repaint]
        end
        %i[tool_pop]
      end

      def on_user_text(_ctx)
        return %i[apply_text repaint] if @active_dim
        return %i[apply_text repaint] if @state == :dragging

        %i[beep]
      end

      def hard_reset
        reset!
        %i[drag_cancel_if_open repaint]
      end
    end
  end
end
```

**Feature #5, decided.** `enableVCB? → true`; the VCB is the text-entry channel; `onUserText(text, view)` fires only on Enter. There is **no live typed-value echo** anywhere in the design — the API provides no per-keystroke VCB access, and reconstructing keystrokes in `onKeyDown` would require the undocumented `VK_*` values the brief forbids. Arming a dimension does three visible things: the label gets a bordered box (`Layout` builds the rotated quad), `Sketchup.vcb_label = 'X length'` / `vcb_value = Units.format(current)`, and `Sketchup.status_text` states the prompt. Enter applies. That is the whole feature, it is honest, and `Metrics::ACTIVE_BOX_PAD` plus `Renderer.measure`'s metric ascent/descent still earn their keep because the box must not breathe.

Button-state tracking: `@lbutton_down` is set in `onLButtonDown` and cleared in `onLButtonUp`. The `flags` bitmask is **never** consulted for button state (documented Mac=2 vs Win=1 for the same left-drag); `Interact::Modifiers` reads it only through `CONSTRAIN_MODIFIER_MASK`, `COPY_MODIFIER_MASK`, `ALT_MODIFIER_MASK`. `onKeyDown` returns `false` unconditionally so `onCancel(0)` fires.

**Suspend/resume:** `suspend(view)` **commits** the open gesture (`Applier.end_gesture`) and sets `session.tool_state = :suspended`; `resume(view)` sets `:active` and re-arms from the cached `t0`. We never leave an operation open across a callback boundary we do not control — an orbit mid-drag is routine, and any other extension's `start_operation` would implicitly commit our half-finished one.

### 5.8 HtmlDialog Ruby↔JS message contract

One `Dialogs::Host`, two dialogs, one contract. Only JSON-representable types cross: `Boolean`, `Numeric`, `String`, `Array`, `Hash`. **No `Symbol`, no `Geom::Point3d`, no `Length`.** All lengths cross as `Float` inches plus a preformatted `label` String. All ids are `Integer`.

```ruby
Dialogs::Host.open(kind)          # kind: :favorites | :settings
Dialogs::Host.close(kind)
Dialogs::Host.close_all
Dialogs::Host.push(kind, channel, payload)   # Ruby -> JS
Dialogs::Host.open?(kind)
```

Construction (SU2023 quirk handled unconditionally):

```ruby
dlg = UI::HtmlDialog.new(
  :dialog_title => 'HtuScalePlusPlus — Favorite Dimensions',
  :preferences_key => 'HtuScalePlusPlus.FavoritesDialog',   # size/position persistence:
  :scrollable => true, :resizable => true,           # do NOT reimplement it
  :width => 620, :height => 520, :min_width => 420, :min_height => 320,
  :style => UI::HtmlDialog::STYLE_DIALOG,
  :use_content_size => true
)
dlg.set_file(File.join(HtuScalePlusPlus::PATH, 'assets', 'html', 'favorites.html'))
dlg.show
# On SU2023 the constructor's left/top are relative to the SketchUp main
# window, not the screen. Always show first, then position. Harmless on 2024+.
dlg.set_position(l, t) if l && t
```

**JS → Ruby.** Every callback name is prefixed `ps_`. Every handler is wrapped in `HtuScalePlusPlus.guard`, returns a Hash, and refuses when `Model::Applier.busy?` with `{'ok' => false, 'reason' => 'busy'}`.

| Callback | Args (JSON) | Reply (JSON) |
|---|---|---|
| `ps_ready` | `{}` | `{ok, state:{settings:{…}, units:{label,format}, target:{name,lengths:[3],labels:[3]}\|null, favorites:{rows,cap}, reference:{rows}}}` |
| `ps_settings_get` | `{}` | `{ok, settings:{name→value}}` |
| `ps_settings_set` | `{name→value}` | `{ok, invalid:[name,…], settings:{…}}` |
| `ps_settings_reset` | `{}` | `{ok, settings:{…}}` |
| `ps_favorites_list` | `{}` | `{ok, rows:[{id,name,axis,inches,label,order}], cap}` |
| `ps_favorites_upsert` | `{id\|null, name, axis, value}` (`value` = String, parsed by `Units.parse`) | `{ok, id, row, error:null\|'bad_length'\|'table_full'\|'bad_axis'}` |
| `ps_favorites_delete` | `{ids:[Integer]}` | `{ok, rows}` |
| `ps_favorites_reorder` | `{ids:[Integer]}` | `{ok, rows}` |
| `ps_favorites_apply` | `{id}` | `{ok, reason:null\|'busy'\|'no_target'\|'degenerate'}` |
| `ps_favorites_add_from_selection` | `{}` | `{ok, rows, added:Integer}` |
| `ps_favorites_import_csv` | `{}` (Ruby opens `UI.openpanel`) | `{ok, added, skipped:[{line,code}], rows}` |
| `ps_favorites_export_csv` | `{}` (Ruby opens `UI.savepanel`) | `{ok, path}` |
| `ps_reference_list` | `{}` | `{ok, rows:[{axis,inches,label,source_id,source_name}]}` |
| `ps_apply_length` | `{axis:0..2, value:String}` | `{ok, reason}` |
| `ps_diagnostics` | `{}` | `{ok, text:String}` |
| `ps_close` | `{}` | `{ok}` |

**Ruby → JS.** Exactly one entry point, so there is one thing to debug:

```ruby
def push(kind, channel, payload)
  dlg = @dialogs[kind]
  return false unless dlg

  json = JSON.generate(stringify(payload))    # stringify: Symbol keys -> String,
  dlg.execute_script(                          # Length -> Float, nil-safe
    "window.PS && window.PS.push(#{JSON.generate(channel.to_s)}, #{json});"
  )
  true
rescue StandardError => e
  Log.exception('Dialogs::Host.push', e)
  false
end
```

Channels: `'state'`, `'settings'`, `'favorites'`, `'reference'`, `'target'`, `'busy'` (`{busy:Boolean}` — the dialog disables Apply during a drag), `'toast'` (`{level,'message'}`).

JS side, ES2017, no optional chaining, no nullish coalescing, no `Array#at`, no `:has()`, no CSS nesting — and **no branching on Chromium/CEF version**, which is genuinely ambiguous for SU2023 across sources. Feature-detect instead:

```js
// assets/html/js/ps.js
(function (w) {
  'use strict';
  var handlers = {};
  w.PS = {
    push: function (channel, payload) {
      var list = handlers[channel] || [];
      for (var i = 0; i < list.length; i++) {
        try { list[i](payload); } catch (e) { PS.call('ps_log', { level: 'error', message: String(e) }); }
      }
    },
    on: function (channel, fn) {
      if (!handlers[channel]) { handlers[channel] = []; }
      handlers[channel].push(fn);
    },
    // Promise when available, callback otherwise. sketchup-bridge supplies the
    // promise layer; this wrapper means the page still works if it does not load.
    call: function (name, args, cb) {
      if (w.Bridge && w.Bridge.call) { return w.Bridge.get(name, args).then(cb || function () {}); }
      if (w.sketchup && w.sketchup[name]) {
        w.sketchup[name](args || {}, { onCompleted: cb || function () {} });
        return null;
      }
      return null;
    },
    supportsPromise: (typeof w.Promise === 'function')
  };
  w.addEventListener('DOMContentLoaded', function () { PS.call('ps_ready', {}, PS.applyState); });
}(window));
```

Debugging is right-click → **Inspect Element** inside the dialog (undocumented but real; there is no Ruby API for it). Documented in `docs/qa/manual-checklist.md`.

---

## 6. Defensive approaches for the three genuine ambiguities

### 6.1 Depth / z-order (undocumented)

We depend on **exactly one** property of `draw2d`: our own calls composite in call order. Everything else is engineered away.

* **Every element uses `draw2d`.** 3D `view.draw` is not called anywhere — which makes both the depth ambiguity and the reported "3D draw sometimes ignores `drawing_color` and renders black" bug unreachable. The yellow silhouette is `draw2d` from projected corners deliberately: requirement #2 asks for a *silhouette*, i.e. always visible, not depth-occluded.
* **Exactly one drawer per frame**, by explicit tri-state, not a heartbeat:
  ```ruby
  # Interact::ScaleOverlay#draw
  def draw(view)
    return if @session.tool_state == :active     # :suspended still draws
    @session.breaker.run('hud.passive') { Render::Hud.draw(@session, view, :passive) }
  end
  # Interact::ScaleTool#draw
  def draw(view)
    @session.breaker.run('hud.active') { Render::Hud.draw(@session, view, :active) }
  end
  ```
  A suspended Tool receives no `draw`, so gating on `:active` alone (not on any decayed timestamp) means the HUD is **continuously visible through every orbit, pan and zoom** — precisely when the user is judging the scale they just applied.
* **One numbered layer list, one method.** `Render::Hud.draw` paints, in this order and no other: 10 silhouette → 20 handle leaders + anchor dots → 30 reference-dimension ghosts → 40 extension lines + shafts + arrowheads → 50 dimension text (halo pass, then fill) + active-dimension box → 60 handle cube glyphs, far→near, hovered/dragged last → 70 snap ticks → 90 tooltip (80, the pet toolbar, is a deliberate gap — D43). The hit-region `z` values are the same numbers.
* `canvas.forget!` at the top (we cannot know what another overlay left behind) and `canvas.restore_defaults!` in an `ensure` (we must not leave stipple behind).
* Compositing order **between** extensions is undocumented; we never rely on being above or below another vendor.
* `getExtents` returns a guaranteed-non-empty box **without `camera.eye`** (§4.13).
* The breaker is the **outermost** wrapper, so an exception from `Layout.ensure!` or any `Parts::*` is contained where it repeats. `HtuScalePlusPlus.guard` is used for one-shot callbacks only and is never used for `draw`.

### 6.2 CEF / Chromium version (ambiguous for SU2023)

No version branch, ever. ES2017 syntax ceiling; feature-detect (`typeof w.Promise === 'function'`, `if (w.Bridge && w.Bridge.call)`); CSS limited to flexbox + grid + custom properties; no `:has()`, no CSS nesting, no `subgrid`, no `gap` on flex without a margin fallback. `rake verify` greps `assets/html/js/*.js` for `?.`, `??`, `.at(`, `structuredClone`, `top-level await` and fails on a hit. Verified manually by loading both dialogs on SU2023 and SU2026 (Tier 3 row).

### 6.3 Overlay enabled-state persistence

Enabled state lives with the **in-memory model**, not as an app preference, and there is no callback for the Overlays-panel checkbox. Therefore:

```ruby
# interact/overlay_installer.rb
module HtuScalePlusPlus
  module Interact
    module OverlayInstaller
      OVERLAY_ID = 'net.luvina.htuscaleplusplus.scale_overlay'

      def self.find(model)
        model.overlays.find do |o|
          o.overlay_id == OVERLAY_ID && o.is_a?(ScaleOverlay)
        end
      rescue StandardError => e
        Log.warn("overlay lookup failed: #{e.message}")
        nil
      end

      def self.ensure(model, session)
        existing = find(model)
        if existing
          existing.session = session       # re-point after an in-session reload
          return existing
        end
        # A stale overlay from a PREVIOUS class definition matches the id but
        # not the class, and would draw with a dead session every frame.
        stale = model.overlays.find { |o| o.overlay_id == OVERLAY_ID }
        safe { model.overlays.remove(stale) } if stale

        overlay = ScaleOverlay.new(session)
        # ORDER IS MANDATORY: enabled= raises RuntimeError on an overlay that
        # has not been added to a model yet.
        model.overlays.add(overlay)
        return nil unless overlay.valid?

        # Seed from our persisted default ONLY on a fresh add, so a user who
        # unchecked us in the Overlays panel for THIS model is never overridden.
        begin
          overlay.enabled = Settings.overlay_enabled_default
        rescue RuntimeError => e
          Log.warn("overlay enable failed: #{e.message}")
        end
        overlay
      rescue RuntimeError, ArgumentError => e
        Log.warn("overlay install failed: #{e.class}: #{e.message}")
        nil
      end

      # No callback exists for the panel checkbox, so sample the real state at
      # the moments we are guaranteed to run, and persist it as the default for
      # the NEXT new model.
      def self.sample_enabled(model)
        o = find(model)
        Settings.overlay_enabled_default = o.enabled? if o
      rescue StandardError
        nil
      end

      def self.safe
        yield
      rescue StandardError
        nil
      end
    end
  end
end
```

`sample_enabled` is called from `ScaleTool#activate`, `ScaleTool#deactivate` and `AppObserver#onQuit`. `ModelBinding.attach` calls `ensure` for every model — from `onNewModel`, `onOpenModel`, `onActivateModel`, `onExtensionsLoaded` **and** an explicit call in `HtuScalePlusPlus.boot` against `Sketchup.active_model` (because `onOpenModel` does *not* fire for a model opened by double-click or command line). `AppObserver#expectsStartupModelNotifications` returns `true`. On Windows, File ▸ New/Open reuses the same `Sketchup::Model` object while resetting `model.overlays`, so `ModelBinding#reattach` re-adds the overlay **and** unconditionally calls `rebind_entities_observer` (a returning-early `install_observers` would otherwise leave the `EntitiesObserver` bound to the discarded collection).

`view.invalidate` is called manually after any state change detected in `Overlay#onMouseMove` — through `session.invalidate(:hover)` → `Render::Repaint`.

---

## 7. Settings and persistence

18 keys. Every render tuning number moved to `Metrics`. Only `String`, `Boolean`, `Float`, `Integer` reach `write_default`. **`:length` is cached and returned as `Float` inches on every path** — cold read, after `set`, and after an error — so a caller can never get a `Length` one moment and a `Float` the next.

```ruby
SCHEMA_VERSION = 1
define :schema_version,          :int,   1
define :axis_lock,               :enum,  'free',     values: %w[free x y z xyz]
define :uniform_from_corner,     :bool,  true
define :origin_mode,             :enum,  'opposite', values: %w[handle opposite center]
define :show_dimensions,         :bool,  true
define :dim_text_size,           :enum,  'medium',   values: %w[small medium large]
define :handles_visible,         :bool,  true
define :handle_set,              :enum,  'corners_faces',
                                 values: %w[corners corners_faces all]
define :tooltips_visible,        :bool,  true
# pet_toolbar_visible, pet_toolbar_follow: removed with feature #7 (D43)
define :snap_enabled,            :bool,  false
define :snap_increment,          :length, 0.0, min: 0.0   # 0.0 => derive from model units
define :snap_to_reference,       :bool,  true
define :reference_dims_enabled,  :bool,  true
define :parent_fit_mode,         :enum,  'stretch',  values: %w[stretch fit fill]
define :parent_fit_axes,         :enum,  'xyz',      values: %w[xyz xy x y z]
define :overlay_enabled_default, :bool,  true
define :log_level,               :enum,  'error',    values: %w[off error warn info debug]
define :log_to_file,             :bool,  false       # opt-in, not default
```

Accessors: `Settings.snap_increment` → `Float` inches; `Settings.snap_increment_length` → `Length` for the two display call sites. Enums persist as their **token string**, not an index (survives reordering the value list, readable in `regedit` during support). `set` runs its value through `decode(d, encode(d, v))` so the cached type is byte-identical on both paths — asserted by `tc_settings.rb`.

`units_override` is **deleted**: the display path is `Length#to_s` + sanitise by mandate, which cannot honour an override, and `model.options["UnitsOptions"]["LengthUnit"]` stops returning a meaningful value when `LengthFormat` is not Decimal. `min_abs_scale` is **deleted** (a user-writable 1e-9 would defeat the degenerate guard; the floor is now derived from the target's extent). `line_width_scale`, `favorites_store`, `favorites_json`, `favorites_max`, `reset_scope`, `reference_dims_scope`, `reference_dims_max`, `passive_preview`, `status_hints`, `first_run_version` are deleted.

`tc_settings_audit.rb` (Tier 1) is the coupling guard: every `Settings.<name>` reference in `src/**` must exist in `Settings.defs`, and every key in `Settings.defs` must be referenced by at least one non-test file. That is what makes feature #17 real rather than nominal.

**The `Settings` ↔ `Log` recursion is broken:** `Settings.get`'s rescue assigns `@cache[name]` **before** logging, and `Log` reads its level and file target from ivars seeded in `Log.start` and refreshed by the existing `Settings.on_change` subscription — `Log.write` never calls back into `Settings`.

`Log`: level-gated, **file target off by default**, writes under `File.join(Sketchup.find_support_file('Plugins'), '..', 'HtuScalePlusPlus')` resolved to a user data dir (tmpdir fallback), **opens/appends/closes per write** (a long-lived handle inside the Plugins tree blocks extension update/uninstall on Windows), rotates at 512 KB. **The Ruby Console path is gone from the shipped source entirely** — no `Object.const_get(:SKETCHUP_CONSOLE)`, no dynamic constant resolution to hide output from the cops. Console echoing lives in `dev/reload.rb`, which is excluded from the `.rbz` by the staging manifest. Dynamic resolution whose stated purpose is to hide debug output from a reviewer is exactly what gets a submission rejected.

`UI.messagebox` appears **twice**: the unsupported-version notice already in the on-disk root loader (which is why `unsupported.rb` is deleted — a greyed menu item can never be clicked, so it could never have shown the notice), and a favourites CSV import that failed to parse. Everything else is `Sketchup.status_text` + `UI.beep`.

`require 'json'` (plain `require`, stdlib) appears at the top of `json_store.rb`, `render/text/font.rb` and `dialogs/host.rb`.

---

## 8. Observers — one owner

`App::ModelBinding` owns **every** observer. The Tool holds none. `Interact::SelectionWatcher`/`DragContext`/`RefDims` from the engine slice are deleted; a `SelectionObserver` holding a dead Tool is a classic crash-on-next-selection.

Five observers per model: `Selection` (on `model.selection`), `Model` (on `model`), `Entities` (on `model.active_entities`, **rebound on `onActivePathChanged`** — `model.entities` goes deaf the moment the user opens a group, which is where nested scaling happens), `Units` (`OptionsProviderObserver` on `model.options['UnitsOptions']`), plus one process-wide `App`.

Rules the API forces, implemented literally:

1. `onSelectionBulkChange` + `onSelectionCleared` are primary (the native Select tool fires bulk-change even for one entity; Added/Removed may never fire). All six funnel into `request_refresh(:selection)`. `alias onSelectedRemoved onSelectionRemoved` for the known misspelled dispatch.
2. **No callback ever does work.** Each one calls `request_refresh(reason)`, which appends a reason and schedules a single `UI.start_timer(0, false)` one-shot. Observer events inside a transaction are queued until `commit_operation` (SU2016+), we may be inside somebody else's transaction, and editing from an observer is forbidden.
3. `onElementRemoved` yields only an `entity_id`, so `Target` caches `entityID` at acquisition and the comparison is Integer-to-Integer.
4. `Observers::Model#touch` returns early when `Applier.in_gesture?` — and because `end_gesture` clears the marker **before** `commit_operation`, the post-commit re-snapshot for our own gestures does fire.
5. `ModelBinding#refresh!` re-resolves the target, resets the breaker on `:selection`, **marks reference dims dirty (never rescans)**, invalidates command validation, and calls `session.invalidate(*reasons)` — the one path that both dirties caches and issues `view.invalidate`.
6. A `Settings.on_change` subscriber calls `session.invalidate(:settings)` for every bound model, and a `RenderingOptionsObserver` supplies `:theme` for the background-luminance flip (so a dark style never leaves a white halo on white).

No `ToolsObserver`: frame ownership is the explicit `session.tool_state` tri-state (§6.1).

---

## 9. Feature → module map (17 planned, #7 removed by D43, #19 added by D74)

| # | Feature | Owner(s) | Trimmed how |
|---|---|---|---|
| 1 | Interactive non-uniform scale | `Solver`, `Applier`, `Gesture`, `ScaleTool` | Single target only. **M4: done** |
| 2 | Yellow silhouette | `Parts::Silhouette` | 12 edges, 2 calls |
| 3 | Three axis dimension lines | `Parts::Dimensions`, `Layout` | **M6: done.** Labels rotate along the shaft. An axis with no projected extent is dropped (D51) |
| 4 | Rotated dimension text | `Render::Text::*` | **M6: done.** Nunito Bold, tessellated, two calls per label. Interface + `measure` shipped early at M4 (D44), so M6 changed no call site |
| 5 | Click a dimension, type a size | `Machine`, `Vcb`, `Layout` | Commit-on-Enter; no live echo. **M5: done.** One value sets the armed axis, three separated by `;` set all three; mid-drag the text is a FACTOR and it replaces the drag rather than compounding (D55) |
| 6 | Pixel-displaced handles + leaders | `Parts::Handles` | Fallback dir + 1 relaxation pass. **M4: done** |
| ~~7~~ | ~~Pet toolbar~~ | **REMOVED (D43)** | Its actions were never exclusive to it: `Actions.registry` already feeds `UI::Command`, so the native toolbar, the Extensions menu and the right-click context menu — all three still in M5 — carry every one of them. What is lost is the no-mouse-travel ergonomics, not any capability. |
| 8 | Axis lock X/Y/Z/XYZ | `Settings.axis_lock`, `Solver.grip`, `Modifiers` | **M4: done.** Shift overrides for one drag without persisting (D52) |
| 9 | Origin: handle / opposite / centre | `Settings.origin_mode`, `Solver.grip`, `Modifiers` | `k` falls out of `g_i`. **M4: done.** Ctrl overrides mid-drag, re-deriving from the same mouse-down state |
| 10 | Show/hide dimensions | `Settings.show_dimensions` | **M4: done** |
| 11 | Text size S/M/L | `Settings.dim_text_size` → `Metrics::TEXT_SIZE` 12/15/19 | One table. **M4: done** |
| 12 | Referenced dimensions | `Model::ReferenceDims` | **M7: done.** Siblings in the target's immediate context only, lazily once per dirty epoch, cap 200, 100 ms budget — both limits enforced, because a cap on the OUTPUT cannot protect a context with five thousand siblings. Feeds snap candidates, the ghost ticks (`Parts::ReferenceGhosts`, z 30) and the dialog's Nearby tab. A ghost gets its label only when the gap to its neighbour can hold it |
| 13 | Favorite dimensions | `Model::Favorites`, `FavoritesCsv`, `FavoritesDialog` | **M7: done.** File store only (`JsonStore`), one cap (`Metrics::FAVORITES_CAP` = 500), stored in INCHES so the list is unit-agnostic and re-labels itself. Applying one takes the same Solver→Applier path as a typed size, so Reset can undo it. CSV rejects non-`.` decimals as `bad_length` and reports every skipped line by number (D69) |
| 14 | Length snapping | `Model::Snapping` (sole owner of the maths **and** the tick positions) | **M5 + M7: done.** The `0.0` sentinel resolves inside `Snapping` from the model's units; a uniform drag snaps ONE axis (D59); ticks below 4 LP apart are dropped rather than drawn as a smear. From M7 a nearby object's size is a candidate alongside the grid and the nearer one wins, within half a grid step — the grid is a guess about a round number, a sibling's size is a fact about what the user is matching |
| 15 | Scale to parent | `Model::ParentFit` | **M5: done.** `parent.definition.bounds` only; `stretch`/`fit`/`fill` × 5 axis subsets. Scales in place about the object's own centre — positioning it inside the parent is a translation, and one command must not be two operations |
| 16 | Reset | `Model::Baseline` + `Actions[:reset]` | **M5: done.** One store; the baseline is captured at `begin_gesture` AND by every other path that resizes (scale-to-parent, typed size), so Reset is never a no-op |
| 17 | Settings persistence | `Settings` (19 keys) + audit test | **M7: done.** The pending list is empty — every key has a consumer. The dialog's form is GENERATED from the schema (D67), so there is no second list to forget one from. 19th key is `replace_native_scale_tool` (D74) |
| 18 | Observers | `App::ModelBinding` | **M7: done.** One owner, **seven** observers per model, and no callback does work: each appends a reason and schedules one zero-delay timer. The seventh is `Observers::Tools` (D74), whose callback defers a `select_tool` rather than a refresh — same law, same reason |
| 19 | **Scale button opens our tool** | `Observers::Tools`, `ModelBinding#take_over_native_scale`, `Settings.replace_native_scale_tool` | **Added after M8 by the product owner (D74).** Not in the original 17. Choosing SketchUp's Scale activates ours instead — unless the selection is one the native tool can scale and we cannot (loose geometry, several objects, locked or empty), in which case we step aside. `handle_set` gains `'faces'`, the six single-axis handles, which is the same intent as the reference extension's `no_scale_mask` without writing anything into the document |

---

## 10. Build order (dependency sequence)

Every milestone ends with a **runnable, installable extension**. The single most important change from the slices: the glyph tessellator moves **behind** first-working-scale, not in front of it. Its own design specifies a complete fallback, so putting the riskiest subsystem on the critical path to the product is unjustified — and building the fallback first gives the tessellator a known-good build to be visually diffed against, the only practical way to catch hole-bridging regressions.

**M1 — foundation.** `errors`, `platform`, extend `px`, `metrics`, extend `palette`, `signal`, `log`, `guard`, `settings` + `settings_schema`, `json_store`, `main.rb`, extend `Rakefile` (+`ruby -c`, grep gates), `.rubocop.yml` split, CI. Deliverable: a Plugins menu item that logs. Tier 1: `tc_px`, `tc_settings`, `tc_syntax_27`, `tc_layering`, `tc_settings_audit` green.

**M2 — maths, no UI.** `geo/vec2`, `geo/oriented_box`, `model/target`, `target_resolver`, `baseline`, `solver`, `applier`. Deliverable: nothing visible. Tier 1: `tc_oriented_box`, `tc_solver` (all 3 origin modes × 4 axis locks × rotated / mirrored / nested / 0.01″ / 1000″ spans) green. **The hard maths is finished before a single pixel is drawn.**

**M3 — first visible output.** `prims`, `canvas`, `projector`, `extents`, `repaint`, `perf`, `ui2d/*`, `layout` (silhouette only), `parts/silhouette`, `hud`, a bare `ScaleTool` that only draws. Deliverable: select a group, activate the tool, see the yellow silhouette. Verify `Px` against a screen ruler at 100 % and 200 %.

**M4 — first real scaling. DONE.** `parts/handles`, `interact/machine`, `modifiers`, `cursors`, `gesture`, full `ScaleTool` input. `parts/dimensions` with labels via **`Canvas#text_fallback`** (horizontal). `Render::Text::LengthFormat` + `Units.format`. Deliverable: **a shippable scale tool.** Features 1, 2, 3 (partial), 6, 8, 9, 10, 11. Tier 1: `tc_units`, `tc_handles`, `tc_dimensions`, `tc_machine`, `tc_gesture` green; 409 runs. **(D44)** `render/text/font` and `render/text/renderer` came forward from M6 — the two risk-free files — so `measure` is already final and M6 changes no call site. **(D45)** dimension labels compute a hit quad but register no hit region until the VCB exists.

**M5 — entry, commands, toolbar. DONE.** `vcb`, `actions`, `context_menu`, `parts/tooltip`, `parts/snap_ticks`, `snapping`, `parent_fit`, `app/commands`, `toolbar`, `menus`, `icons`. Features 5, 14, 15, 16. Tier 1: `tc_snapping`, `tc_actions`, `tc_vcb`, `tc_icons` green; 527 runs. **(D43)** `parts/pet_toolbar` is gone, so `actions`, `context_menu`, `toolbar` and `menus` are the ONLY route to axis lock, origin mode, reset and scale-to-parent. **(D54)** `parts/tooltip` was re-decided and KEPT, scoped to dimension labels only — that a label can be typed into is otherwise invisible. **(D57)** the artwork is generated by `tools/build_icons.rb`; `rake icons:verify` byte-compares it, as `glyphs:verify` does for the font.

**M6 — glyph text. DONE.** `render/text/{flatten,tess,cache}` and the tessellated branch inside `Renderer#draw`. **(D44)** `font` and `renderer` already existed and `rake glyphs:verify` already passed, so what was left was exactly the risky part — and it bit: the area harness proved ear clipping cannot draw Nunito's `e`, and **(D62)** replaced it with a scanline decomposition under the nonzero winding rule, which also deleted hole bridging outright. **(D61)** the closed-polyline helper moved down to L1 so the cache could reach it. **(D63)** two oracles, because the area identity is only valid for the 266 of 602 glyph-by-bucket combinations that do not self-cross. **(D64)** the outline is taken before the fill and survives it. NO call site changes — `Parts::Dimensions` and `Parts::Tooltip` already called `Renderer.draw`. Features 3 and 4 complete. Tier 1: `tc_flatten`, `tc_tess`, `tc_glyph_cache`; 602 runs, 31.5k assertions.

**M7 — sync + dialogs. DONE.** `app/{model_binding,observers,boot}`, `interact/{scale_overlay,overlay_installer}`, `dialogs/*`, `model/{reference_dims,favorites,favorites_csv}`, `render/parts/reference_ghosts`, and the two HTML pages. Features 12, 13, 17, 18 — and the settings PENDING list is **empty**: all eighteen keys have a consumer a grep can find. **(D65)** the Aerilius bridge is not vendored and `ps.js` carries its own promise layer, correlated by request id rather than by callback name. **(D66)** `Actions.dialogs` is the third dependency inversion, and the pattern is now the stated rule. **(D67)** the settings form is generated from the schema, so there is no second list of keys to forget one from. **(D68)** `Platform.now` is the monotonic clock at L0. **(D69)** CSV is hand-rolled and a comma decimal is refused rather than guessed. Tier 1: `tc_reference_dims`, `tc_favorites`, `tc_observers`, `tc_dialogs`, `tc_overlay`; 752 runs.

**M8 — release. WRITTEN, NOT RUN.** Everything that can be authored from a desk exists: the 10 Tier 2 suites in `test/testup/`, the Tier 3 matrix in `docs/qa/manual-checklist.md`, `NOTICE.md` with a generated inventory (**D73**), and the three tasks §12.1 listed but nobody had added — `notice`, `dev:install`, `version:set`. **(D71)** the store listing described the pet toolbar for three milestones after D43 deleted it; it is fixed and `verify` now holds a list of retired claims. **(D72)** the dialog suite is split into tests and probes, because a TestUp method holds the main thread that HtmlDialog callbacks need. CI checks the Tier 2 suites for 2.7 syntax and for being discoverable at all — a suite that fails to parse reports as zero failures, not as a failure.

**M9 — the Scale button (D74), added by the product owner after M8.** `Observers::Tools`,
`ModelBinding#native_scale_activated` / `#take_over_native_scale`, `Settings.replace_native_scale_tool`,
the `toggle_native_scale` menu item, and `handle_set = 'faces'`. Tier 1: 10 new tests in
`tc_observers` and `tc_handles`; 764 runs. Both new gates were proved by tripping — a wrong
`NATIVE_SCALE` constant fails two, and removing the resolver guard fails the three that
prove we step aside. Tier 2: three probes in `TC_Tool_Lifecycle`, because **the one fact
that decides the feature — what string SketchUp reports the native scale tool under — is
exactly what Tier 1 cannot check**, since the test asserts against the same constant the
code matches on.

**What is left needs hardware, and all of it:** run the 10 suites on SU2023 and SU2026, walk the 20-cell Tier 3 matrix, install one genuinely Warehouse-encrypted build, and choose a `LICENSE` — there is none, and `NOTICE.md` says not to submit without one.

---

## 11. Verification

### Tier 1 — plain MRI, in CI, the only automated safety net

There is no headless or mocked SketchUp test framework in existence, so Tier 1 is bought by keeping the maths free of SketchUp types. `test/support/su_stub.rb` defines the handful of constants and shims needed (`Geom::Point3d`, `Geom::Transformation`, `UI.scale_factor`, `Sketchup.version`, `GL_*`, `TextAlign*`); `fake_view.rb` gives scriptable `screen_coords` / `pixels_to_model` / `vpwidth`; `recording_canvas.rb` records `[:lines, flat, color, width, stipple]` tuples.

| Suite | Proves |
|---|---|
| `tc_layering` | The dependency graph is acyclic; no `GL_POINTS`/`draw_points`/3D `view.draw` in `render/`; no `instance.bounds`; every published constant resolves after a simulated boot |
| `tc_syntax_27` | `ruby -c` over every `src/**/*.rb` under a 2.7 parser — a SyntaxError is a parse failure, not a lint offence, so `TargetRubyVersion` alone cannot catch it |
| `tc_px` | All eight conversions on both version hypotheses × scale 1.0/1.5/2.0; `device` ≠ `out_len` on SU2025+@2×; `in_screen_point(nil)` → nil |
| `tc_settings` | Every coercion/clamp path; `get` returns the **same class** before and after `set` for every type; `:length` round-trips as Float inches |
| `tc_settings_audit` | Schema ↔ consumer bijection; `Metrics` defines no settings key |
| `tc_units` / `tc_length_format` | Parse, multi-value VCB split, translit, TOFU, subset derived from the asset |
| `tc_flatten` / `tc_tess` | Golden contour output; **area conservation** — Σ triangle areas == \|outer\| − Σ\|holes\| within 1e-3, for every glyph in the asset at buckets 12/15/19/24/30/38. This one assertion catches every class of hole/spill/drop bug |
| `tc_solver` | All 3 origin modes × 4 axis locks; grabbed handle stays fixed for `opposite`; centre stays fixed for `center`; **rotated, mirrored, and nested-under-scaled-parent** fixtures; spans 0.01″/1″/1000″ produce bounded gain; `clamp` never yields a factor whose resulting extent is under 1e-3″; explicit assertion that `t0 * S` (the shipping path) reproduces hand-computed corner positions and `S * t0` does not |
| `tc_snapping` / `tc_parent_fit` | Sentinel resolution; ticks == applied increments; `stretch`/`fit`/`fill` × 5 axis subsets against a **rotated** parent's `definition.bounds` |
| `tc_favorites_csv` | Round-trip with quoting; non-`.` decimals **rejected** as `bad_length` |
| `tc_hit_regions` | Topmost-wins, tie-break toward later insertion, disabled exclusion, quad winding-agnostic |
| `tc_layout` | Against `RecordingCanvas`: three dim lines one per axis with two arrowheads and two extension lines each; every `:handle` and `:dim_label` entry carries a non-nil model-space anchor / axis index; handle separation ≥ diameter after relaxation in top/front/side/edge-on/zero-thickness fixtures; no NaN anywhere |
| `tc_machine` | The full transition table; `dim_active` and `dragging` mutually exclusive; `l_down` on a handle cancels `dim_active` |

### Tier 2 — TestUp-2, inside the real SketchUp process, run manually per release

What TestUp **can** cover: anything that needs the real API but not a human eye.

| Suite | Proves |
|---|---|
| `TC_Px_Units` | **Records the empirical unit of `view.vpwidth`/`vpheight`** on SU2024 and SU2025 at 100 % and 200 %, and fails if it contradicts `Px.vp`. Also: a synthetic 100-LP square measures 100 LP back through `screen_coords`; a `pickray` from a converted LP coordinate hits a known model point at 200 % scaling |
| `TC_Overlay_Install` | add-then-enable ordering; `enabled=` before `add` raises; id uniqueness; survives File ▸ New; stale-class overlay is replaced |
| `TC_Tool_Lifecycle` | activate/deactivate/suspend/resume; `onCancel(0)` fires because `onKeyDown` returns false; `flags` is never consulted for button state; suspend commits and resume re-arms |
| `TC_Single_Operation` | Fires Apply-Favorite, Scale-to-Parent and Reset during a synthetic drag; asserts each is refused by `Applier.busy?` and that the undo stack has exactly one entry per gesture |
| `TC_Applier_Undo` | One undo entry per gesture; abort restores; near-zero refused; SU2026 `ArgumentError` caught; **scale twice, Reset once, transform equals the pre-first-drag matrix element-wise** |
| `TC_Nested_Target` | An instance three levels deep inside a rotated, non-uniformly-scaled ancestor: drawn corners match `screen_coords` of the world OBB, and the grabbed handle stays fixed |
| `TC_Draw_Smoke` | Every `Parts::*` paints without raising in both modes with degenerate targets: zero-thickness, mirrored, off-screen, empty definition, top/front/side, edge-on |
| `TC_Glyph_Format` | All 4 `LengthFormat` modes × 4 units × 6 precisions × 11 values produce no TOFU |
| `TC_Settings_Roundtrip` | Real registry/plist; a Float never becomes a String |
| `TC_Dialog_Bridge` | Round-trip both directions; a Symbol/Point3d/Length is serialised before crossing; `busy` push disables Apply |

What TestUp **cannot** cover: whether anything looks right. It cannot read pixels, cannot measure a drawn offset, cannot judge blur, cannot verify a halo is legible, cannot test HiDPI physical size, cannot exercise a real mouse drag, and cannot open a second monitor.

### Tier 3 — manual, `docs/qa/manual-checklist.md`

Matrix: SU2023 / 2024 / 2025 / 2026 × Windows / macOS × display scale 100 / 125 / 150 / 200 %, plus one two-monitor mixed-DPI drag (the case `Px.scale` is deliberately not memoised for). Each cell:

1. Handle offsets measure ~34 LP against an on-screen ruler; text is not blurry, doubled or faceted; line weights match across versions; hit targets land where they are drawn.
2. **Orbit mid-selection with the tool active** — the HUD stays continuously visible with no pop and no double-draw.
3. **Activate the tool on a large model** — no new clipping or z-fighting appears (the `getExtents` check).
4. Cursor-follow feel on the largest available model — no stutter at mouse-move rate.
5. Both dialogs open, render and round-trip on SU2023 and SU2026; right-click ▸ Inspect Element works.
6. One install of an **actually Warehouse-encrypted** build, exercising the dialogs (the `.rbe` + vendored-bridge path).
7. Dark style: haloes still read; `:theme` invalidation fired.

---

## 12. Three remaining implementation notes

### 12.1 Build/packaging gates (extend the existing `Rakefile`)

Keep `manifest`, `verify`, `glyphs`, `rbz`, `lint`, `release`. Add to `verify`: `ruby -c` per file; grep for endless `def` (`/^\s*def\s+[\w.?!=\[\]]+\s*(\([^)]*\))?\s*=\s*[^=]/`); grep that every `pickray|pick_helper|do_pick|InputPoint` line also names `Px.`; grep for `instance\.bounds`, `GL_POINTS`, `draw_points`, `view\.draw\(`; grep `assets/html/js` for ES2018+ syntax; grep every staged file under the encrypted directory for `require_relative` or a project-relative `require`. Add tasks: `glyphs:verify` (regenerate to a temp dir, byte-compare the committed JSON, compare TTF+subset SHA-256 from the sidecar), `icons`, `notice`, `rbz:verify`, `dev:install`, `docs:settings`, `version:set`.

`rbz:verify` asserts: archive roots are exactly `['htu_scale++', 'htu_scale++.rb']`; no entry name contains a backslash (ZIP names are always `/`-separated — `File.join` on Windows yields `\` and produces an archive that installs a folder literally named `htu_scale++\render` on macOS); no `/test/`; **no `.ttf`** (a legal guard — shipping the TTF embeds the font rather than a subsetted derivative); `assets/glyphs/*.json` present; both `.24.png` and `.32.png` plus the platform vector exist for every command id.

`.rubocop.yml`: two invocations, not one. Blocking — `rubocop --only SketchupRequirements,SketchupDeprecations,SketchupBugs --fail-level convention` (this is the Warehouse acceptance gate: globals, `$LOAD_PATH`/`ENV` mutation, `eval`, `exit`, `UI::WebDialog`, debug output, file structure). Advisory — everything else at `--fail-level error`. Add `Style/EndlessMethod: {EnforcedStyle: disallow}` explicitly. **Remove `src/htu_scale++/vendor/**/*` from `AllCops/Exclude`** and exclude vendor from the Style/Metrics departments only, so the SketchUp cops still see the vendored bridge — otherwise a `require_relative` inside it is invisible and the dialogs simply never open in the encrypted release while working perfectly in development. CI: `ruby -c` under 2.7 on a syntax-only leg (no gem resolution against an EOL Ruby), RuboCop + Tier 1 on 3.2, `glyphs:verify` on a Node leg, `rbz`+`rbz:verify` on **windows-latest** (the backslash bug only reproduces there).

Icons: `Render::Icons.small(base)` → `.24.png`, `Render::Icons.large(base)` → platform vector (SVG on Windows, PDF on Mac) falling back to `.32.png`. **Two methods, not one** — a single helper assigns the 32 px raster to `small_icon` and produces a blurry downscale while never referencing the required 24 px asset.

### 12.2 Documentation deliverables

`docs/decisions.md` (this document's decision log), `docs/settings.md` (generated from `Settings.defs`), `docs/qa/manual-checklist.md`, `NOTICE.md` (generated from `vendor/*/LICENSE` + `assets/glyphs/OFL.txt`; the task fails if a vendor dir has no LICENSE).

### 12.3 The bridge — NOT vendored (revised at M7, see D65)

This section specified vendoring `Aerilius/sketchup-bridge` (MIT) as one patched file. **It is not vendored, and there is no `vendor/` directory.** The file was never in this repository, and the two ways to comply are both wrong: shipping something we wrote under a third party's name and MIT notice is a licensing lie, and leaving the section in place describes a file that does not exist.

It is also unnecessary. The bridge exists to marshal arbitrary Ruby objects across the boundary and to wrap the callback in a promise. §5.8 restricts the wire to JSON-representable types, so the marshalling half has nothing to do; the promise half is thirty lines in `assets/html/js/ps.js` — `PS.call` stamps a `__rid` on every request, `Dialogs::Host#reply` echoes it back, and a resolver map turns that into a Promise. This section's own fallback sentence already conceded the layer was optional.

One correction came with it: `reply` correlated by callback NAME, and two clicks on the same button in flight at once would be handed each other's replies — a favourite applied to the wrong axis, not an error anyone would see. It correlates by request id, and `tc_dialogs` asserts it.

`rake verify` greps `assets/html/**/*.{js,html,css}` for the ES2017 and CSS ceilings (§6.2) and fails on a page that references a file we do not ship.

---

## 13. Risk register — ranked, each with the cheapest early proof

| # | Risk | Why it is likely wrong first time | Cheapest proof, and when |
|---|---|---|---|
| 1 | **Wrong multiplication side / wrong fixed point** | Non-commutative, and it passes the first smoke test on an axis-aligned box while being wrong on every rotated group. Two slices asserted opposite answers, each calling the other the #1 bug. | **M2, before any pixel is drawn.** `tc_solver` + `Applier.compose` against **hand-computed** corner coordinates for a rotated + mirrored instance, asserting `t0 * S` matches and `S * t0` does not. ~40 lines, runs in CI, no SketchUp. |
| 2 | **Pixel units on SU2023/2024 HiDPI** | The bug is invisible on the newest version and reproduces only on the two oldest — the worst failure distribution. A wrong pick egress offsets the drag ray by up to 2×. | **M3.** Draw a 100-LP square and a 34-LP handle offset, photograph against a screen ruler at 100 % and 200 % on SU2024 and SU2026. Then `TC_Px_Units`' `pickray` assertion at 200 %. Half a day, once. |
| 3 | **`view.vpwidth`/`vpheight` unit (unverified)** | Not in the verified fact set. If wrong, tooltips and any on-screen clamping land in the wrong quarter of the window on HiDPI — and a FakeView test that encodes the same assumption passes anyway. (Lower impact since D43: the pill was the main consumer.) | **M3.** `TC_Px_Units` prints the raw `vpwidth` alongside `UI.scale_factor` on SU2024@200 % and SU2025@200 %. Two numbers decide it. `Px.vp` is the only line that changes. |
| 4 | **Glyph tessellation** | Hand-rolled computational geometry, 20 glyphs with counters, silent failure modes (a dropped hole looks like a bold letter). | **CLOSED at M6, and the harness is what closed it.** The area invariant caught ear clipping failing on `e`, so the algorithm changed (D62) to one with no failure mode: no ear test to stall, no hole to bridge, no unbridgeable case to drop. Two oracles now guard it (D63) — exact area over the 266 non-self-crossing combinations, and 20k interior points against a winding-number oracle that shares no code with the tessellator. Verified visually against the M4 `draw_text` build. |
| 5 | **Handle overlap in orthographic views** | The headline promise of feature #6 is *not* delivered by radial offset alone: coincident projections share a radial direction. A zero radial vector also NaNs `draw`, which trips the breaker and kills **all** drawing. | **M4.** `tc_layout` fixtures: top/front/side, edge-on, zero-thickness, corner behind centroid. Assert no NaN and pairwise separation ≥ diameter. Pure Tier 1. |
| 6 | **Drag feel on thin and near-edge-on axes** | `f = 1 + du/span_model` explodes on a 0.01″ panel — the exact geometry feature #6 exists for. Screen-space gain plus a 24 LP floor is the fix, but the *feel* still has to be judged. | **M4.** Drag a 0.01″, a 1″ and a 1000″ box side by side; the pixels-per-doubling must feel identical. Ten minutes, by hand, no test can do it. |
| 7 | **Cursor-follow repaint cost** — **largely retired (D43)** | `view.invalidate` has no HUD-only path, so every repaint re-renders the whole 3D scene. Removing the cursor-following pill removed the only thing that repainted per mouse-move: `Session#cursor_lp=` now records without invalidating, and what remains is hover, which repaints only when the hovered ID *changes*. | **M4, not M5.** Still measure: activate on the largest available model and log `Render::Perf.average` while sweeping the mouse over the handles. The mitigation is no longer "pin the pill" but "raise the hover hysteresis". |
| 8 | **Encrypted-build (`.rbe`) dialog failure** | Works perfectly in development, fails only in the released `.rbz`, and only for features 13/17. `require_relative` inside the vendored bridge is the classic cause. | **M7.** One encrypted install before submission (Tier 3 row 6), plus the `rake verify` grep gate that fails on any `require_relative` under the encrypted directory. |
| 9 | **Overlay re-add / enabled state across File ▸ New on Windows** | The same `Sketchup::Model` object is reused while `model.overlays` is reset, and there is no callback for the Overlays-panel checkbox. Symptom: the passive HUD silently stops, or the `EntitiesObserver` goes deaf. | **M7.** `TC_Overlay_Install`: add, File ▸ New, assert the overlay is present, enabled as expected, and that `session.target` still tracks selection. |
| 10 | **Baseline capture point (Reset)** | Getting it wrong is permanent and unrecoverable — the wrong baseline persists in the `.skp` and first-write-wins means later gestures never correct it. | **M2/M4.** `TC_Applier_Undo`: scale twice, Reset once, assert element-wise equality with the pre-first-drag matrix. |
| 11 | **draw2d z-order and cross-extension compositing** | Undocumented. Mitigated to a single dependency (our own calls composite in call order) — but the tri-state frame ownership has to actually hold. | **M7.** Tier 3 row 2: orbit mid-selection with another vendor's overlay enabled; look for doubled haloes, doubled alpha fills and pops. |
| 12 | **CEF/Chromium capability on SU2023** | Genuinely ambiguous across sources; a syntax error in the JS is a blank dialog with no Ruby-side signal. | **M7.** Open both dialogs on SU2023 and SU2026, right-click ▸ Inspect Element, confirm a clean console. The `rake verify` JS grep gate prevents regression. |

---

## 14. Findings disposition

**api-correctness:** 1 fixed (§1, §12.1 — no endless `def` anywhere, `ruby -c` gate). 2 fixed (§5.6 — solve in DEF space, right-multiply, no world/parent conversion needed *because* no world-space operator is ever built). 3 fixed (§4.1 — `Px.out_xy`/`pick_xy` is the egress; `pickray`, `inputpoint` and the `draw_text` anchor added; grep gate). 4 fixed (§4.6 — one `Applier`). 5 fixed (§5.6 — baseline at `begin_gesture` from cached `t0`). 6 fixed (§5.6 — marker cleared before commit). 7 fixed (§6.1 — tri-state, no heartbeat). 8 fixed (§4.9 — batching law; discs and glyph halos are `GL_TRIANGLES`/`GL_LINES`). 9 fixed (§2, §3 — one namespace map). 10 fixed (§4.1, §13 risk 3 — separate `Px.vp` channel, empirically recorded, not a runtime probe; the probe *form* of the fix is declined for the reason in pragmatism #2). 11 fixed (§12.1 — vendor not excluded from SketchUp cops + stage grep gate). 12 fixed (§7 — Float inches everywhere). 13 fixed (§4.13 — one non-empty `Extents`). 14 fixed (§5.7 — commit on suspend). 15 fixed (§7 — `unsupported.rb` deleted, on-disk messagebox kept). 16 fixed (§7 — console path removed, log off by default, per-write handle, user data dir). 17 fixed (§7 — `require 'json'`; one favourites cap). 18 fixed (§6.3 — unconditional entities rebind + class check). 19 fixed (§4.9 — `Prims.pack`, explicitly `Array<Geom::Point3d>`). 20 fixed (governor deleted). 21 fixed (§9 #15 — `parent.definition.bounds`). 22 fixed (§5.6 — span-derived floor, second constant deleted). 23 fixed (§12.1 — `icon_small`/`icon_large`). 24 fixed (§5.2 — fallback anchor through `Px.out_xy`).

**coherence:** 1–9 all fixed (§2/§3, §4.1, §5.6, §4.8, §4.11, §8, §4.6, §5.6, §5.5). 10 fixed (12/15/19, one table). 11 fixed (flip + hysteresis owned by `Layout`; fallback draws text only). 12 fixed (live echo deleted). 13 fixed. 14 fixed (audit test; `accent_set` deleted; offsets read from `Metrics`, exposed toggles from `Settings`). 15 fixed (`Units.format` sole owner; `units_override` deleted). 16 fixed (singular). 17 fixed (one lazy `ReferenceDims`, published to the renderer). 18 fixed (file store, one cap, CSV rejects locale decimals). 19 fixed (governor deleted; nothing removes interactive elements). 20 fixed (`session.invalidate` → `Repaint`). 21 fixed (`target.to_world` = `edit_transform * transformation`, `TC_Nested_Target`). 22 fixed (breaker outermost, `guard` never wraps `draw`, `degrade!` reports through `note_degraded`). 23 fixed (`Actions.registry` is the single source of buttons, tooltips and commands; dwell on `Session`). 24 fixed (fit/fill + axis subset implemented; `Snapping` sole owner of ticks and application).

**pragmatism:** 1–8 fixed as above. **9 partially rejected** — the feature deferral is rejected (user requires all 18); the ordering is adopted verbatim as M1–M8. 10–25 all fixed: throttle + 6 LP deadband; T2 cache deleted; explicit invalidate in `update_gesture`; governor deleted; `Mat4` deleted; no `camera.eye`; one observer owner; `tool_state` not a heartbeat; ~40 tuning keys moved to `Metrics`; screen-space gain; fallback direction + relaxation; build steps inverted; #12 trimmed to siblings; one bucket function + plain Hash; `Settings`/`Log` type stability and recursion fixed; RuboCop split into blocking + advisory with a 2.7 syntax-only CI leg.

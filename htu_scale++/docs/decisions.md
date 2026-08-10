# Decision log

Every non-obvious choice, with the reason and what breaks if it is reversed. Read this
before changing anything that looks arbitrary — most of it is not.

`docs/PLAN.md` is the authoritative *design*. This file is the authoritative *why*.

---

## Project shape

**D1 — Independent reimplementation, not a fork.**
There is nothing to fork: all 27 Ruby files of the reference extension are RubyEncoder
blobs, and a strings scan of the decoded payloads recovers zero identifiers, labels or
URLs. Runtime introspection (`../curic_scale++/api_probe.rb`) yields API shape, never
source.
*Reversing it:* impossible, not merely unwise.

**D2 — Functionality and interaction patterns are reimplemented; three specific things are not reused.**
Displaced handles, axis-coloured dimensions, halo strokes and pill toolbars are ideas.
The red/green/blue axis convention belongs to SketchUp. But their **icon artwork**, their
**`ui/` HTML/CSS/JS**, and their **SF Pro Rounded font** are protected expression — the
last one doubly so, since Apple's licence (embedded verbatim in their own font JSON)
states *"You may not embed the Apple Font in any software programs or other products."*
The reference bundle violates that; we do not inherit it.
*Reversing it:* real legal exposure, and it would arrive at distribution time, not now.

**D3 — Root at a sibling directory, never nested inside the reference bundle.**
Nesting your project inside a third party's shipped artifact invites accidental coupling
and makes the `.rbz` build ambiguous about what belongs to whom.
*Note:* the two folders cross-link with `../`, so **keep them siblings** when moving.

**D4 — SketchUp floor is 2023, not 2021.**
An early reading of the reference's `rgloader` set suggested 2021+ because Ruby 2.7
covers SU2021–2023. That was wrong. The author's own posts confirm the extension uses
the **Overlay API**, which only exists from SU2023 — and the loader set matches exactly
(`rgloader27` serves SU2023, `rgloader32` serves SU2024–2026).
*Reversing it:* dropping to 2021 means no Overlay, so no passive display when the tool is
inactive — which is the thing that makes the reference feel the way it does.

---

## Language and toolchain

**D5 — Ruby *syntax* floor is 2.7; the *development* Ruby is 3.2.**
Two different things. Shipped code must parse under 2.7 because SU2023 runs it. The dev
machine should run 3.2 because SU2024/2025/2026 do, so Tier 1 exercises the same runtime
as three of the four hosts. One Ruby is enough — see D6.
*Reversing it:* writing 3.x-only syntax means a `SyntaxError` on SU2023. The file simply
fails to load, and the user sees an extension that does nothing.

**D6 — Endless `def` is banned, guarded three ways.**
`def foo = expr` is a `SyntaxError` on Ruby 2.7. Three independent gates: a grep in
`rake verify`, `Style/EndlessMethod: disallow`, and `TargetRubyVersion: 2.7`.
*Disputed:* `docs/PLAN.md` §12.1 claims `TargetRubyVersion` "cannot catch" this because a
SyntaxError is not a lint offence. That looks overstated — RuboCop parses with the
`parser` gem at the *target* grammar, not with the host Ruby, and unparseable source
surfaces as `Lint/Syntax`, which fails the run. **Unverified** (no Ruby on the machine
where this was written). The 30-second check is in `README.md`; if RuboCop does not flag
it, add a Ruby 2.7 CI leg rather than installing 2.7 locally.

**D7 — RuboCop floor is 1.72, not 1.60.**
`.rubocop.yml` uses the `plugins:` key, introduced in RuboCop 1.72 (the Plugin API
release) and required by rubocop-sketchup 2.0. On anything older the key is *silently
ignored*, the SketchUp cops never load, and `rake lint` passes while checking nothing.
*Reversing it:* the worst failure mode available — a green gate that inspects nothing,
on the gate that decides Extension Warehouse acceptance.

**D8 — `vendor/` is excluded from Style/Layout/Metrics/Naming, but NOT from the SketchUp cops.**
A `require_relative` inside the vendored `sketchup-bridge` works perfectly in development
and breaks only in the released `.rbz`, because `require_relative` cannot load the `.rbe`
the Warehouse produces. Symptom: dialogs never open, with no Ruby-side signal.
*Reversing it:* that bug becomes invisible until a user reports it.

**D9 — Two RuboCop invocations, not one.**
Blocking: `SketchupRequirements,SketchupDeprecations,SketchupBugs` at `--fail-level
convention` — this is the acceptance gate. Advisory: everything else at
`--fail-level error`, so style noise cannot block a release.

---

## Font and glyph pipeline

**D10 — Nunito Bold, SIL OFL 1.1.**
Chosen over Quicksand/Comfortaa/Baloo 2 on legibility: dimension labels render at 10–14 px
in the viewport, and Nunito's numerals hold up at that size. Quicksand's stay thin even at
Bold. All four are OFL 1.1 and all four permit embedding a subsetted derivative in
commercial software, so the choice was purely visual.

**D11 — The TTF is committed to the repo, but must never reach the `.rbz`.**
Two different rules, often confused. **Repo:** committed, because `rake glyphs:verify`
regenerates the asset and byte-compares it, which is meaningless unless the input is
pinned. Verified reproducible — a fresh build is byte-identical
(`3167e223…`). **Archive:** `rake rbz:verify` fails on any `.ttf`/`.otf`, because the OFL
covers shipping an outline *derivative*, not the font binary.

**D12 — Emit opentype.js `Path.commands` directly; do NOT use the three.js/typeface.js packed schema.**
That legacy format puts the **destination point first and the control point second** in
its `q` command — the opposite of SVG and canvas. It is a genuine trap (and the reason the
reference's own font files are easy to misparse). We control producer and consumer, so
there is no reason to inherit it.

**D13 — Degenerate segments are stripped at build time, not at runtime.**
opentype.js emits zero-length segments — Nunito's `0` begins `M 300,-8` immediately
followed by `L 300,-8`. Each one is a duplicate vertex the tessellator would have to detect
and discard **on every frame**. Stripping once at build removed 779 of 3363 commands (−17%)
and took the asset from 59.8 KB to 49.5 KB.

**D14 — The build refuses any font that is not a Bold weight.**
Discovered the hard way: `google/fonts/.../static/Nunito-Bold.ttf` is now a 404, and the
variable `Nunito[wght].ttf` parses as its default instance and reports itself *"Nunito
ExtraLight"* (`usWeightClass` 200). Shipping that produces hairline dimension text that is
unreadable over a model, and **nothing downstream would ever tell you**. The guard is
negative-tested: feeding it the variable font exits 1.
*Reversing it:* silently ships unreadable text.

**D15 — TrueType is quadratic-only, so the flattener needs `Q`; the `C` branch is insurance.**
Measured across all 86 glyphs: `M 120 · Q 1860 · L 484 · Z 120 · C 0`. The cubic branch
exists only so an OTF/CFF font could be substituted later.

---

## Architecture

**D16 — `Sketchup::Overlay` is draw + hover only. All interaction lives in a `Sketchup::Tool`.**
Its entire surface is `draw`, `getExtents`, `onMouseEnter/Move/Leave`, `start`, `stop`,
`enabled=/?`, `valid?`, `overlay_id`, `name`, `description`, `source`. There are no button
or keyboard callbacks, and **mutating the model from an Overlay callback raises
`RuntimeError`**. The Overlay is passive visualisation; the Tool owns every click, drag,
key and geometry change.

**D17 — One canonical 2D unit: LP (logical pixel), Float. `Px` is the only converter.**
SketchUp 2025.0 switched `x`/`y` from Integer physical pixels to Float logical pixels
across `draw2d`, `screen_coords`, `pick_helper`, `PickHelper#do_pick/#init`,
`InputPoint#pick` and every `Tool`/`Overlay` mouse callback. LP is also the right internal
unit for UI work: a 14 LP button is the same physical size on Retina and on 96 DPI.
*Reversing it:* the bug is invisible on the newest SketchUp and reproduces only on the two
oldest — the worst possible failure distribution.

**D18 — `Px.scale` is deliberately not memoised.**
The user can drag the window to a monitor with a different scale factor mid-session and
SketchUp does not notify us.

**D19 — Scale in DEF space and right-multiply: `entity.transformation = t0 * S`.**
`instance.transformation` maps definition coordinates into the **containing context**, not
the world. Build the oriented box from `definition.bounds`, so its axes, corners, fixed
point and factors are all DEF-space quantities, so `S` is a DEF-space operator, so
composition is right-multiplication. **No world→parent inversion is needed anywhere,
because no world-space operator is ever built.**
*Reversing it:* left-multiplying puts `S` in the parent's frame. It passes the first smoke
test on an axis-aligned box and is wrong on every rotated group — which is exactly why two
independent design passes asserted opposite answers, each calling the other the #1 bug.

**D20 — Never use `instance.bounds`; use `definition.bounds` plus an oriented box.**
`instance.bounds` is axis-aligned to the *parent* frame, so it over-reports for anything
rotated. `rake verify` greps for it.

**D21 — Drag gain comes from screen travel, not model span.**
`f = 1 + du_model/span_model` yields factors in the hundreds per pixel on a 0.01″ panel —
the exact geometry that the displaced-handle feature exists to serve. So the feature
designed *for* thin objects would be unusable *on* them. The formula is
`f_i = 1 + (Δcursor_lp · d_i) / g_i` with `g_i` floored at 24 LP.

**D22 — Clamp on `|f|`, never on `f`; clamp rather than raise.**
Negative scale is intentional mirroring and is API-equivalent to the native Flip tool.
And during a drag the user *will* sweep through zero — raising every frame is not a user
experience. The floor is derived from the target's own extent so it is expressed in model
units on every axis.
*Context:* SU2026 raises `ArgumentError` on a non-invertible transformation; SU2023–2025
silently flatten the instance unrecoverably.

**D23 — `HtuScalePlusPlus::Geom` is forbidden. Use `HtuScalePlusPlus::Geo`.**
`HtuScalePlusPlus::Geom` shadows `::Geom` inside the module, so every `Geom::Point3d` in the
extension breaks.

**D24 — Recompute the transform from the cached pre-drag matrix each mouse-move.**
Never accumulate deltas onto the live transformation — float drift compounds across a
gesture.

**D25 — `Model::Applier` is the only module that calls `start_operation`/`commit_operation`/`abort_operation`.**
One pair per user gesture or command. Operations cannot nest — starting one implicitly
commits the open one — so a second manager produces silently merged or lost undo entries.

---

## UI

**D26 — Original palette; the brand accent is violet, not blue.**
A blue accent collides with the Z-axis colour, so an active toolbar button and a Z
dimension would read as the same semantic. Violet (`#6D4AFF`) is unambiguous against all
three axis hues and against the amber selection highlight. Axis colours follow SketchUp's
red/green/blue convention because that is the *host's* language, but the specific values
are chosen for legibility on both light and dark viewports — pure `#FF0000`/`#00FF00`/
`#0000FF` are not.

**D27 — Vanilla HTML/CSS/JS (ES2017) plus vendored `sketchup-bridge`. Not Vue 2 / Element UI.**
The reference ships Vue 2.5.21 + Element UI 2.11.1 — roughly 850 KB of vendored libraries,
both EOL (Vue 2 since December 2023) — for what is one table with CSV import/export. Their
exact theme tokens are recorded in `../curic_scale++/UI-UX-SPEC.md` if the visual reference
is ever wanted; the stack itself is not worth inheriting.

**D28 — The two-pass halo stroke: white thick pass, then the coloured pass thinner on top.**
This is what makes viewport graphics legible over any background. Ratios measured from the
reference's own plaintext `icon.svg`: white 14 under colour 8, white 12 under dark 4 — so
roughly 1.9× for structural strokes and 3× for hairlines.

**D29 — Handle displacement is measured in pixels, not model units.**
That is the entire point of the feature: a very thin object's handles stay separable at any
zoom. Radial offset alone is **not** sufficient — coincident projections share a radial
direction, and a zero radial vector produces NaN, which kills all drawing.

**D30 — The version-mismatch message is deferred off the load path.**
`UI.messagebox` called inline during extension loading blocks SketchUp startup behind a
window that may not even have focus. It goes through `UI.start_timer(0)`. And it never
raises — a raise during the load pass can take unrelated extensions down with it.

---

## Sequencing

**D31 — The glyph tessellator is built *after* scaling already works, behind a `draw_text` fallback.**
Two reasons. It keeps the riskiest subsystem off the critical path to a shippable product.
And the fallback build becomes the known-good reference to visually diff the tessellator
against — the only practical way to catch hole-bridging regressions, where a dropped
counter just looks like a bolder letter.

**D32 — Features 12 (Referenced Dimensions) and 13 (Favorite Dimensions) are built last, but are in v1.**
A review pass proposed deferring both to v1.1. **Rejected** — all 18 features were
explicitly chosen for the first version. Its *ordering* advice was accepted in full.

---

## Decided during M1/M2 implementation

**D33 — A uniform drag is driven by the axis with the LARGEST gain, not by the first axis.**
`docs/PLAN.md` §5.6 writes `i = grip[:axes].first || 0` for the uniform branch. That is
wrong whenever axis 0 happens to be edge-on: its gain sits at the 24 LP floor, and the
whole object then resizes hypersensitively along a direction the user can barely see —
on a corner grab, which is the common case. Picking `axes.max_by { |i| gain[i] }` tracks
the cursor along whichever axis is most legible on screen and degrades to exactly the
plan's behaviour when the gains are equal. Same formula, same one-line arithmetic, no
per-mode branch; only the choice of `i` differs.
*Reversing it:* uniform corner drags become unusable in Top/Front/Side views, which is
where users live.

**D34 — The endless-`def` gate needs two patterns, and the plan's single one is a trap.**
`/def\s+[\w=]+\s*(\(...\))?\s*=/` — the regex in both `docs/PLAN.md` §12.1 and the
original `Rakefile` — also matches `def data_dir=(path)` (an ordinary setter) and
`def f(a = 1)` (an ordinary default argument). It fired on the first two real files
written. An endless def is distinguishable by whitespace before the `=` after a bare
name, or a closing paren immediately before it; a setter has neither. Both
`rake verify` and `tc_syntax_27` now use the pair, and `tc_syntax_27` carries the nine
cases that separate them.
*Reversing it:* the gate cries wolf on every setter, and gets disabled.

**D35 — The settings audit ships with a shrink-only PENDING list.**
`tc_settings_audit` requires every declared key to have a consumer. At M2 only four of
twenty do — the other sixteen are consumed by code that does not exist yet. Deleting the
test until M7 would mean it never catches anything during the milestones where keys are
actually being wired. Instead, `PENDING` names each unwired key AND the milestone that
will wire it, and a third assertion **fails if a pending key acquires a consumer** — so
the list cannot quietly become permanent, it can only shrink to empty.

**D36 — Comments are stripped before the audit scans for consumers.**
Settings' own documentation cites `Settings.axis_lock` and `Settings.snap_increment` as
examples. Counting those made two keys look wired when nothing read them — the exact
illusion the audit exists to prevent, produced by the audit itself.

**D37 — `Geom::Transformation` in the Tier 1 harness is real matrix arithmetic.**
Including SketchUp's habit of parking a uniform scale in element 15 rather than on the
diagonal (`Transformation.scaling(2).to_a[15] == 0.5`). A recording stub would have let
risk #1 pass every test in the suite, and `Target#axis_len` would have reported half the
true length for every uniformly scaled instance with nothing to catch it.

---

## Decided during M3 implementation

**D38 — `HitRegions#find_hit` in the plan never compares z. Fixed.**
`docs/PLAN.md` §5.3 is marked "copy literally" and contains
`return e if best.nil? || e.z >= best.z` inside a backwards walk. The first
match always satisfies `best.nil?`, so it returns immediately and the z
comparison is unreachable — the registry silently degrades to "last inserted
wins". Two tests caught it on the first run. The fix walks the whole list and
uses strict `>`, which keeps the documented tie-break (later insertion wins)
while making z actually decide.
*Reversing it:* a tooltip drawn over a handle swallows the handle's clicks, or
does not, depending only on the order Layout happened to register them in.

**D39 — the Tier 1 recording happens at the VIEW boundary, not behind a canvas double.**
`docs/PLAN.md` §11 sketches `test/support/recording_canvas.rb` recording
`[:lines, flat, color, width, stipple]` tuples. Recording one level lower — a
`FakeView` that captures `draw2d`, `drawing_color=`, `line_width=` and
`line_stipple=` — proves three things a canvas double cannot: that the batching
law holds (one call per batch, and only GL_LINES/GL_TRIANGLES/GL_QUADS), that
`Canvas` really does memoise pen state, and that coordinates went through the
`Px` conversion for the host being simulated. `recording_canvas.rb` was
therefore not created; `fake_view.rb` does the job.

**D40 — the shorthand-hash gate is anchored to a brace.**
`[{,]\s*\w+:\s*[,}]` cannot tell `{x:, y:}` (Ruby 3.1) from
`def circle(kind:, id:, z:)` (required keyword arguments, Ruby 2.1, legal
everywhere we ship). It flagged three real signatures the first time it ran.
`\{[^{}]*\b[a-z_]\w*:\s*[,}]` requires an opening brace on the same line, which
separates the two cleanly — verified against nine cases.

**D41 — `Extents` pads a degenerate axis by half an inch either side.**
A zero-thickness panel is a first-class target — it is the geometry the
displaced-handle feature exists for — and its world box is flat on one axis.
Whether SketchUp's `BoundingBox#empty?` counts a zero-VOLUME box as empty is
genuinely ambiguous across the documentation and community reports. Rather than
depend on the answer, every degenerate axis gets ±0.5″, far below anything
visible in the frustum calculation.
*Reversing it:* possibly nothing, possibly the user's model clips whenever a
flat panel is selected — and the second one is only discoverable on hardware.

**D42 — `activate` and `resume` do not force a repaint.**
Both call `refresh_target!`, which invalidates with `:selection` — a discrete
reason, which `Repaint` never throttles. The extra `Repaint.force` the first
draft had issued a second full 3D re-render of the user's entire model per
activation. `tc_scale_tool` asserts exactly one.

**D43 — Feature #7, the cursor-following pet toolbar, is REMOVED. Product owner's decision, 2026-08-04.**
What it was: a pill drawn inside the viewport with `draw2d`, 34 LP tall with 26 LP round
buttons, following the cursor at an offset of `[18, −46]` LP with a 6 LP deadband against
jitter, carrying the tool's mode switches so the user never travelled to the screen edge
mid-drag. It is the interaction signature of the reference product.

*Nothing became unreachable.* `Actions.registry` was already designed as the single source
feeding both the pill and `UI::Command`, so the native toolbar, the Extensions menu and
the right-click context menu — all three already in M5 — still carry axis lock, origin
mode, reset, favourites and scale-to-parent. What is lost is the no-mouse-travel
ergonomics, which is a genuine regression against the reference and is the honest cost of
this decision.

*What it bought.* Risk #7 — the highest-ranked performance risk, and the one thing the
plan said could make HtuScalePlusPlus feel *worse* than native Scale — is largely retired. The
pill was the only thing on screen that tracked the raw pointer, so `Session#cursor_lp=`
now records without invalidating, and `view.invalidate` (which re-renders the user's
entire 3D scene, there being no HUD-only path) is no longer issued per mouse-move. What
remains is hover, which repaints only when the hovered ID *changes*.

*Removed:* `Parts::PetToolbar` (never written), `UI2D::Widget` and its two tests (the pill
was its only consumer, so it was dead the moment the pill was), `Metrics::{PILL_H,
PILL_BTN_D, PILL_GAP, PILL_OFFSET, FOLLOW_DEADBAND}`, `Palette::{pill_fill, pill_edge,
pill_shadow, icon_idle, icon_active}` and `ALPHA[:pill_shadow]`, settings
`pet_toolbar_visible` and `pet_toolbar_follow` (20 keys → 18), `Layout::Input`'s
`pill_anchor_lp` and `pet_toolbar_visible`, and `Layout#widgets`.

*Kept:* the tooltip (layer 90) and `tooltips_visible`, because a tooltip is not a toolbar
— though its only planned surface WAS the pill's buttons, so M5 has to re-decide whether a
tooltip that can appear only over a handle earns its dwell timer. Also kept: z-layer 80,
as a deliberate gap. The numbers are shared with the hit registry, and renumbering a
published z-order to close a hole is how two lists quietly stop agreeing.

*Reversing it:* contained. Re-add one part file, one Widget class, two settings and five
metrics; nothing else in the architecture assumed the pill exists.

**Erratum — `silhouette_segments` is 48 Floats, not 24.**
`docs/PLAN.md` §4.8 documents it as "flat LP pairs, 24 values". A box has 12
edges, and GL_LINES needs both endpoints of each: 12 × 2 points × 2 coordinates
= 48. `tc_layout` asserts 48.

**Erratum — the schema has 20 keys, not 18.**
`docs/PLAN.md` §7 says "18 keys" and then lists twenty `define` lines. The twenty are
correct and all are implemented; the count in the prose is wrong. `tc_settings` asserts
the key set by name rather than by count, so this cannot drift again.

---

## Decided during M4 implementation

**D44 — `render/text/{font,renderer}` come forward from M6 to M4.**
The plan puts all six text files in M6 and has M4 draw labels "via
`Canvas#text_fallback`". Taken literally that means `Parts::Dimensions` grows its
own measurement and its own draw call, and M6 rips both out. Instead the two
files that carry no risk arrive now:

* `Font` is a JSON parse. The shipped asset already carries a real `adv` per
  glyph, so the label box and hit quad are the size of the text M6 will draw
  rather than an average-advance estimate.
* `Renderer` is the *interface*: `measure` is already final, `draw` has one
  branch and it is the fallback. M6 fills in the tessellated branch and **no
  call site changes** — which is what the plan wanted from the interface in the
  first place.

What did NOT come forward is the risk. Flattening, ear clipping with hole
bridging and the glyph cache — risk #4 — are still M6, still behind a fallback
that is now known to work.

**D45 — dimension labels are not clickable until M5.**
`Parts::Dimensions` computes `hit_quad_lp` (it is geometry, and it belongs with
the rest of the placement) but `Layout` registers no `:dim_label` region. The
VCB that gives a click meaning is feature #5, which is M5. Registering now would
ship an affordance with nothing behind it: the label would box itself, the
status line would say nothing useful, and Enter would do nothing.
`Machine` already handles `:dim_label` and is tested directly, so M5 is one line
in `Layout` plus the VCB.

**D46 — `Machine#on_move` updates a drag on EVERY move.**
`docs/PLAN.md` §5.7 opens the method with
`return [] if @state == :dragging && id == @hover`. During a drag the cursor is
normally over the same handle — or over nothing — from one move to the next, so
the hover id does not change, so the guard fires and **the drag never updates**.
The object would move only when the pointer happened to cross a widget boundary.
The hover comparison belongs to the not-dragging path only. `tc_machine` asserts
three consecutive moves over the same handle each yield `drag_update`.

**D47 — the layering test resolves constant PATHS, not bare names.**
`docs/PLAN.md` §3 claims namespace granularity suffices because "nothing in the
design has two layers inside one top-level namespace". That is false of
`Render`: `render/text/{length_format,flatten,tess,font,cache}` are L1 and
`render/text/renderer` is L2, while the rest of `render/` is L4. With a flat
table, `Units` (L2) naming `Render::Text::LengthFormat` (L1) — which §3 itself
specifies — reads as a jump to L4 and fails. The walker now flattens
`const_path_ref` to `A::B::C` and the table is matched longest-prefix-first.

**D48 — the settings audit scans the bare `get(:key)` form only inside `settings*.rb`.**
`(?:get|set)\(:(\w+)` matches any Ruby method call of that shape.
`Interact::Cursors#reset` calling `set(:default)` had the audit reporting a
setting named `default` that no schema could declare. `Settings` is the only
module that reads its own keys through the internal form, so that is the only
place to look for it. The `Settings.name` form is still scanned everywhere,
which is the form that matters.

**D49 — `Target` grows a second family of length readers.**
`#axis_len` / `#length` read `to_world0`, the PRE-GESTURE matrix, so the solver's
sensitivity does not drift as the object it is scaling changes shape (D24).
The dimension label needs the opposite: what the object measures right now.
Rather than let one of the two silently win, `#live_axis_len` / `#live_length`
read `to_world`, and both are tested against a mid-drag matrix. Feeding either
one the other's matrix is a bug that presents as the tool lagging by one frame.

**D50 — `:repaint` is a backstop, not a command.**
Most effects invalidate as a side effect of the state they write:
`dragging_handle_id=` and `hover_id=` both go through `Session#invalidate`. If
the machine's `:repaint` then invalidated unconditionally, every mouse-down and
every hover change would re-render the user's entire 3D scene twice —
`view.invalidate` has no HUD-only path. `ScaleTool#run` records the epoch before
running a batch and `:repaint` fires only if nothing else in that batch already
asked. `tc_gesture` asserts one event, one repaint.

**D51 — a zero-thickness panel gets two dimensions, not three.**
Both endpoints of every Z edge project to the same pixel, so there is no
direction, no arrowhead orientation and no baseline. Drawing a zero-length shaft
with two arrowheads on top of each other is noise, and a `dir` of `[0, 0]` is
one normalisation away from the NaN that trips the breaker. The Z FACE HANDLES
are still there, so the user can still give the panel a thickness.

**D52 — modifier keys override the settings for one drag and never write them.**
Shift → `axis_lock 'xyz'`, Ctrl → `origin_mode 'center'`, Alt → `axis_lock
'free'`, following SketchUp's own Scale tool so a user who knows the native one
does not have to learn ours. `Interact::Gesture` reads `Settings` directly and
applies the override on top; `Layout::Input` deliberately does **not** carry
`axis_lock` or `origin_mode`, because nothing the layout draws depends on them
and a copied-but-unread field is exactly the illusion `tc_settings_audit` exists
to prevent. Alt beats Shift when both are held: 'free' plus a corner handle
already scales uniformly, so the pair is redundant rather than contradictory,
and resolving toward the more specific instruction is the least surprising rule.

**D53 — `Interact::Cursors` ships almost empty, on purpose.**
SketchUp's built-in cursor ids are not in the API documentation; the list
circulates as community lore and the numbers differ between versions. An
unrecognised id is not an error — `set_cursor` simply returns and you get
whatever was there before — so shipping guessed numbers means a cursor that is
right on the developer's machine and wrong on someone else's, with no signal
either way. Every role resolves to `DEFAULT` until an id is confirmed on
hardware; `Cursors.ids=` is the Tier 3 seam. What the module DOES do today is
the part that matters: put the cursor back on `deactivate`, so the user is not
left with our cursor over the native Select tool.

---

## Decided during M5 implementation

**D54 — the tooltip survives the pet toolbar's removal, scoped to ONE surface.**
`docs/PLAN.md` §10 flagged this for re-decision at M5: the pill's buttons were
the tooltip's only planned surface, and a tooltip that can only appear over a
handle may not earn its dwell timer. It does not — but a tooltip over a
DIMENSION LABEL does, and for a specific reason: that a label can be clicked and
typed into is the tool's headline feature and it is completely invisible. The
label looks like an annotation, not a field. One hint, where the user is already
looking, is the entire discoverability mechanism for feature #5.

A handle gets nothing. A handle at the corner of a box, that highlights on hover
and resizes when dragged, does not need a caption saying so — and a plate that
covers the geometry every time the pointer crosses a corner is worse than no
plate at all. `Parts::Tooltip.build` returns nil for anything that is not a
`:dim_label`, so there is no `kind` branch to grow.

**D55 — the typed factor REPLACES a drag rather than compounding with it.**
Typing "2" mid-drag means twice the size the object was when the drag STARTED,
not twice what the mouse had already made it. The drag was the user looking; the
number is the user deciding. So `Vcb.lengths_from_factor` measures against
`Target#length` (the frozen pre-gesture matrix) rather than `#live_length`, and
`ScaleTool#apply_drag_text` ABORTS the open gesture before applying — which also
means the whole thing is one undo entry instead of "roughly this" followed by
"no, exactly that".

**D56 — no `public_send` anywhere near a setting.**
`Actions#toggle` originally took a key symbol and flipped it with
`Settings.public_send("#{key}=", ...)`. That is four fewer lines and it makes
`tc_settings_audit` report a setting named `public_send` while quietly failing
to see the three keys it was toggling. The audit proves every declared key has a
real consumer by grepping for `Settings.<name>`; one dynamic accessor makes the
whole audit a lie. Every toggle now names its setting literally, in a reader and
a writer lambda.

**D57 — the toolbar artwork is CODE.**
`UI::Command` wants four files per button — 24 px and 32 px rasters plus a
platform vector, SVG on Windows and PDF on Mac — and `rake verify` fails without
them. That is forty files for ten commands, the reference product's artwork is
protected expression we do not reuse (D2), and forty hand-drawn files that must
stay in step is not a thing anyone does twice.

So `tools/build_icons.rb` holds ten shape definitions, one flattening pass and
three emitters, and `rake icons:verify` rebuilds and byte-compares — the same
arrangement the glyph pipeline already uses, for the same reason. Two choices
inside it are load-bearing:

* **Everything is flattened to polygons before emission**, including circles and
  arcs. A Bézier in the SVG and a polygon in the PNG would drift at the third
  decimal and nobody would notice until a reviewer put them side by side.
* **No alpha anywhere.** Transparency in PDF needs an ExtGState resource, and
  one more thing that can be subtly wrong in a format nobody on the team can
  read is not worth a soft edge. The PNG's antialiasing comes from supersampled
  coverage against a transparent background, which is a different thing.

The composition rule is one line and it is what makes ten icons read as a set:
the object sits top-left, the indicator lives in the bottom-right L, and nothing
overlaps — because these are used at 24 px and anything that overlaps at 24 px
is a blob. The first draft of `axis_free` was a four-way mover and it failed
exactly that test; it is now the object with all four handles lit, which
survives the size and says the truer thing.

**D58 — `Session.for(model)` is a registry, not the global §3 killed.**
`docs/PLAN.md` §3 removes `Session.current` because a no-argument global is what
made the renderer slice's layout untestable. This is its opposite: the caller
must say which model it means, and nothing below L7 may call it at all. The
toolbar needs it because a `UI::Command` outlives any particular model — SketchUp
keeps the toolbar across File ▸ New — so a Session captured at build time would
leave every button driving a model the user closed an hour ago. `App::Commands`
therefore resolves through a lazy `resolver` at click time, and M7's
`App::ModelBinding` takes ownership of the registry.

**D59 — snapping a uniform drag snaps ONE axis.**
Snapping runs on the LENGTHS the free drag produced and the plan is rebuilt from
them, rather than rounding the factors: a factor rounded to a nice number does
not give a nice length unless the object started at one, which is exactly the
case the user is trying to fix. For a uniform drag only the driving axis is
snapped — the same one `Solver.uniform_driver` chose to track the cursor with —
because snapping all three independently would break the uniformity the user
asked for. `uniform_driver` became public for this; it was already the right
answer and there is no second way to compute it that stays in step.

**D60 — `snap_to_reference` stays PENDING through M5.**
`Model::Snapping` could name it today and the audit would go green. But the
reference dimensions it filters do not exist until M7, so the consumer would be
textual and the key would look wired up while doing nothing — the exact illusion
`tc_settings_audit` exists to prevent. It waits for its data.

---

## Decided during M6 implementation

**D61 — the closed-polyline-to-GL_LINES helper lives at L1, not in `Prims`.**
The glyph cache has to turn a contour into line pairs for the halo pass, and it
is L1; `Render::Prims` is L4, so it cannot name it. Copying a dozen lines of
index arithmetic into the cache would have broken §3's "one constant per
concept" in the least defensible way — two implementations of one behaviour,
diverging silently. So the implementation moved DOWN to
`Text::Flatten.loop_lines` and `Prims.polyline_to_lines` became a one-line
delegate that keeps the name the rest of `render/` knows. `tc_flatten` asserts
the two agree, so a future copy shows up as a failing test rather than as a
subtle difference in how one caller strokes an outline.

**D62 — ear clipping with hole bridging is REPLACED by a scanline
decomposition under the nonzero winding rule.**

`docs/PLAN.md` §5.5 said "Decision, final: ear clipping with hole bridging", and
overrode the brief's nonzero winding on the grounds that a winding rule is
unreachable — no stencil buffer, no `glEnable`, no shaders. That reasoning is
correct about the GL pipeline and does not follow for the tessellator, which can
apply the winding rule itself before a single vertex reaches GL.

The plan's own harness is what forced the change. The area-conservation
invariant, run over every glyph at every bucket, failed on `e`: ear clipping bailed
with a fifth of the letter missing. The cause is that Nunito Bold's `e` is ONE
contour that traces the bowl, detours through the crossbar and comes back,
crossing itself — and ear clipping's first assumption is a simple polygon. It is
not one bad glyph either: 47 of the 86 characters in the asset self-overlap,
including every digit except `0`. Ear clipping happened to survive the rest by
emitting doubly-stacked triangles over the overlap, which is invisible only
because the fill is opaque.

The replacement cuts the glyph into horizontal bands at every vertex y and every
edge crossing — so within a band the active edge set is fixed and no two of its
edges cross — samples the winding number along the band's midline, and turns
each non-zero stretch into one trapezoid whose slanted sides are evaluated on
the exact edges that bounded it. It is not an approximation of the contour set;
it is an exact decomposition of it.

What this buys:

* **Correct on the shipped asset**, which the plan's algorithm is not.
* **No failure mode.** There is no ear test to stall, no hole to bridge and no
  unbridgeable case to drop. Risk #4 is closed by construction rather than by a
  harness watching for it.
* **~150 lines of the subtlest geometry in the project deleted** — `splice_hole`,
  `nearest_visible`, `weave`, `crosses?`, `ear?`, the coincident-vertex weld the
  bridge needed, and the iteration guard.
* **Holes for free.** A counter is a ring wound the other way; the scanline walks
  past it without being told it is a hole.

What it costs: **1.68× the fill vertices** (a trapezoid is 4 as a quad against a
triangle's 3, and some bands carry two spans). Measured, that is about 0.8 ms
per frame more on three seven-character labels — under a millisecond, against a
repaint that re-renders the user's whole 3D scene. Emitted as **`GL_QUADS`**
rather than triangles, which is what keeps the multiplier at 1.68 instead of
2.5; quads batch under the same law (§4).

**D63 — two oracles for the tessellator, because one cannot cover it.**
`docs/PLAN.md` §14 specifies the area-conservation invariant, and it is exact and
fast — but it is only *valid* for a contour set that does not self-cross, because
the shoelace sum counts an overlap twice. That is 266 of the asset's 602
glyph-by-bucket combinations. For the other 336 the harness asserts the two
things that remain true (the covered area can only be LESS than shoelace, and a
glyph is allowed to differ only if it demonstrably self-crosses) and hands the
real work to a second oracle: a point is inside iff the winding number computed
straight off the contours is non-zero. Twenty thousand interior points across
every glyph must agree with the emitted trapezoids. The second oracle is a dozen
lines, shares no code with the tessellator, and is the one that would have
caught `e` — the area identity could not, because `e` is exactly the kind of
glyph the identity does not apply to.

**D64 — the outline is taken before the fill and survives it.**
The plan promises that a glyph which tessellates to nothing is still outlined
rather than dropped, and the first cut could not deliver it: the fill and the
outline were built in one hash literal, so a raise in the tessellator lost both.
They are now separate statements with their own rescue, and `tc_glyph_cache`
holds the three fallback layers apart — a tessellator raise costs one glyph its
fill and nothing else; a fault the cache cannot contain degrades the session to
the host font, once; a missing asset was never a fault at all. A dimension that
silently loses a digit reads as a different number, which is the worst thing
this extension could do.

---

## Decided during M7 implementation

**D65 — the Aerilius bridge is NOT vendored; `ps.js` carries its own promise
layer.**

`docs/PLAN.md` §12.3 says to vendor `Aerilius/sketchup-bridge` (MIT) as one
patched file. It is not in this repository and never was, and the two ways to
comply are both wrong: shipping a file we wrote under someone else's name and
MIT notice is a licensing lie, and shipping nothing while leaving §12.3 in place
is a plan that describes a file that does not exist.

It is also unnecessary, which is what makes the choice easy. The bridge exists
to marshal arbitrary Ruby objects across the boundary and to wrap the callback
in a promise. §5.8 already restricts the wire to JSON-representable types — no
Symbol, no Length, no Point3d — so the marshalling half has nothing to do, and
the promise half is thirty lines: `PS.call` stamps a `__rid` on every request,
`Dialogs::Host#reply` echoes it back, and a resolver map turns that into a
Promise. The plan's own fallback sentence ("a bridge problem is a lost promise
layer, not a dead dialog") already conceded the layer was optional.

CORRELATING BY REQUEST ID IS A FIX, not a port. The plan's `reply` keyed on the
callback NAME, and two clicks on the same button in flight at once would be
handed each other's replies — which shows up as a favourite applied to the
wrong axis rather than as an error. `tc_dialogs` asserts the correlation.

`assets/html/js/bridge.js` is dropped along with it; `ps.js` is the whole
runtime, and `rake verify` greps it for the ES2017 ceiling.

**D66 — a third dependency inversion, and the pattern is now the rule.**
`Interact::Actions` is L5 and `Dialogs::Host` is L6, so the command registry
cannot name the dialog it opens. It names a hook instead — `Actions.dialogs =
{open:, open?:}` — injected by `App::Boot`, defaulting to a pair of lambdas that
refuse. That is the third instance of the same move, after `App::Commands#resolver=`
(a UI::Command outlives any model) and `Dialogs::Host#resolver=` (so does a
dialog). Stated once here so the fourth one does not get argued again: **when a
lower layer needs an effect that only a higher layer can perform, it declares a
hook with a refusing default and the higher layer injects.** The default matters
as much as the hook — a build that forgot to inject gets a greyed-out menu item,
not a raise inside SketchUp's menu dispatcher.

**D67 — the settings form is generated from the schema, and the schema alone.**
Eighteen keys are declared in `settings_schema.rb` and `tc_settings_audit` proves
each has a consumer a grep can find. A hand-written HTML form would be a
nineteenth place a key can be forgotten — and the one place the audit cannot
look, because it greps Ruby. So `SettingsDialog.fields` turns the schema into
render instructions (type, label, help sentence, allowed values, group) and
`settings.html` knows how to draw a bool, an enum and a text field while knowing
nothing about which settings exist. `schema_version` is the one exclusion: it is
a migration marker, not a preference, and a spinner labelled "Schema version" is
an invitation to break the store.

A refusal is REPORTED rather than silently coerced. `Settings.set` falls back to
the default for a value it cannot read, so without the comparison in
`SettingsDialog.write` the page would show the user's answer while the store held
a different one — and neither would be wrong enough to notice until a drag
behaved oddly.

**D68 — `Platform.now` is THE monotonic clock, at L0.**
`Render::Perf.now` owned it and `Model::ReferenceDims` needs it for its scan
budget; L3 may not name L4. Rather than a second `Process.clock_gettime`, the
implementation moved down to `Platform` and `Perf.now` became a delegate — the
same move D61 made for the polyline helper. Monotonic and not `Time.now`,
because every consumer measures an ELAPSED interval, and a wall clock that steps
backwards over an NTP correction gives a negative duration or a deadline that
never arrives.

**D69 — CSV is hand-rolled, and a comma decimal is refused rather than guessed.**
`require 'csv'` would be the extension's only dependency beyond `json`, in a load
chain §7 lists explicitly, to read a format three columns wide. The parser is
forty lines of RFC 4180 and the importer has to walk rows one at a time anyway,
because every rejected line is reported with its NUMBER and a CODE — an import
that silently drops the rows it did not like is how a user ends up trusting a
list that is missing a size.

A German spreadsheet writes `1200,5`, and a comma is also the field separator, so
`900,1200,5` has no unambiguous reading. Guessing wrong there does not produce a
bad import; it produces a door that is a metre out. So a comma anywhere in the
number is `bad_length`, reported on its line.

**D70 — a gate is not proven by existing; it is proven by tripping.**
The ES2017/CSS ceiling gates were added to `rake verify` and reported OK. Six of
the ten never matched anything: a text-processing accident had left a literal
control character inside six of the patterns, so `/structuredClone/` was
really `/<BS>structuredClone<BS>/`. `rake verify` passed, CI would have passed,
and the first sign of trouble would have been a blank white dialog on a user's
SU2023 with no console anyone would open.

The rule that came out of it: **when a gate is added, feed it a sample that must
trip it and confirm the build fails.** Ten samples, ten failures, then delete
them. That check takes a minute and is the only thing that distinguishes a gate
from a comment. The same applies to the gates that came before — an assertion
nobody has ever seen fail is an assertion nobody has tested.

**D71 — the store listing is code, and it is gated.**
`extension.description` in `src/htu_scale++.rb` still promised "a toolbar that
follows the cursor" — the pet toolbar that D43 deleted three milestones earlier.
It survived because it is the one string in the project nothing reads: Tier 1
deliberately never loads the root loader (running `Sketchup.register_extension`
is exactly what a unit test must not do), so no test could see it, and no grep
gate was looking for prose.

That string is not documentation. It is the Extension Warehouse page — the
sentence a buyer decides on. Shipping it would have been a false claim about the
product, and the person who found it would have been a user who bought the
extension for the feature it named.

A gate cannot check that prose is *true*. It can check that prose does not repeat
a claim already retired, so `verify` now holds a list of retired claims and fails
on any of them. Deleting a feature is therefore two edits, not one. The list also
carries `multi-select`, in advance of O1: if v1 ships single-target, the listing
must not imply otherwise.
*Reversing it:* the next removed feature quietly stays on the store page.

**D72 — Tier 2 cannot await a dialog callback, so the dialog suite is split.**
`TC_Dialog_Bridge` was first written the obvious way: `execute_script`, then
wait for the page to answer through `add_action_callback`. That test can never
pass. HtmlDialog callbacks are dispatched on the main thread, a test method IS
the main thread, and no message-pump call is exposed to Ruby — so any wait loop,
`sleep` included, blocks the dispatcher it is waiting for. The first draft would
have timed out on a perfectly healthy dialog, and the natural reading of that
failure is "the dialog is broken", which sends the next person hunting a bug
that is not there.

So the suite is split, and the split is stated in the file:

* Everything provable synchronously — asset paths on disk, open/close, `wire`
  against the real `JSON.generate`, the `busy?` guard, a raising handler — is an
  ordinary test that fails when it should.
* The three things that genuinely need the page to answer (`window.PS` parsed,
  the DOM and stylesheet loaded, request-id correlation) are **probes**: they
  arm a callback, script the page, return, and print what came back to the Ruby
  Console on a later timer.

A probe is weaker than a test and is labelled as one. `test_the_probe_anchors_
still_exist_in_the_markup` is what keeps it honest — if a page element is
renamed, the probe would report a broken page forever, so a synchronous test
reads the markup and fails first.
*Reversing it:* a suite that cannot pass, read as a product that does not work.

**D73 — NOTICE.md's inventory is generated and gated, like the icons and the glyphs.**
The third-party list is built by `rake notice` from the files that are actually
present — `tools/package.json`, the `Gemfile`, the glyph asset's own metadata
sidecar, and a filesystem check for `OFL.txt` — and `rake verify` fails if
regenerating would change it.

Two reasons it is not a hand-written document. The person who adds a dependency
is exactly the person who will not remember to edit a notice file. And a licence
notice is the one document where being out of date is not untidiness: it is a
false statement about what we distribute and under what terms, made to every
person who installs the extension.

The `OFL.txt` row is derived from disk rather than asserted, so the notice
cannot claim to ship a licence file that is not there. That the file really does
reach the archive is a separate check, in `rbz:verify` — the notice says what we
intend, the archive check proves it happened.
*Reversing it:* the notice drifts, and it drifts toward claiming compliance.

---

**D74 — The Scale button opens our tool. We are not a second scale tool.**
Choosing SketchUp's own Scale — the toolbar button, the **S** key, Tools ▸ Scale —
activates `Interact::ScaleTool` instead. A new `Observers::Tools` watches
`model.tools`; `ModelBinding#native_scale_activated` schedules the swap and
`#take_over_native_scale` performs it. Default on, `Settings.replace_native_scale_tool`,
switchable from the Extensions menu as well as the settings dialog.

The product owner asked for one tool rather than two, and they were right for a
reason worth writing down: two scale tools that look alike and behave differently
is a choice the user has to make correctly every single time, and getting it wrong
is our fault, not theirs. Our own `:activate` command stays — it is what the
toolbar button runs — but it is no longer the only door.

**We do not always take it, and that rule is the design.** The native tool can
scale things we refuse: loose faces and edges, several objects at once, geometry
in a locked or empty group. Hijacking the button for those would REMOVE a
capability the user already had, which is worse than not offering ours. So the
takeover asks `Model::TargetResolver.from_selection` the same question the tool
would, and steps aside when the answer is no. It also answers O1 in the meantime:
select two objects, press Scale, get SketchUp's tool.

**Two things this is deliberately NOT.** It is not `Behavior#no_scale_mask`, the
route the reference extension took — that writes into every `ComponentDefinition`
in the document, so it is saved in the `.skp`, it dirties a file the user only
opened to look at, and switching it off writes `0` over a mask somebody else set.
The same product intent — six handles, one axis each — is now
`Settings.handle_set = 'faces'`, a render-time filter that touches nothing. And it
is not a hook into the native tool's drag: there is no such API. `Sketchup::Overlay`
draws and cannot take input, so riding along with the native tool would have cost
features #1, #5, #6, #8, #9 and #14 — the whole product.

The swap is deferred to a zero-delay timer, never done in the callback. `select_tool`
from inside a `ToolsObserver` re-enters the tool stack while SketchUp is halfway
through changing it — the same class of mistake as editing the model from an
observer, and the reason every other observer here already defers.

`Observers::Tools::NATIVE_SCALE` is the string `'ScaleTool'`, and **it is the one
thing in this decision that Tier 1 cannot check**: the tests assert against the
same constant the code matches on, so a wrong value passes forever. Every tool
change is therefore logged at debug level, and `TC_Tool_Lifecycle` carries a probe
that presses Scale for real and prints what SketchUp actually called it.
*Reversing it:* the extension becomes a tool users must find, next to a tool that
looks like it already does the job.

---

**D75 — Nearby sizes appear while you are aiming, and not before.**
`Render::Layout` builds `@ghosts` only when `dragging_handle_id` or `active_dim`
is set, and `Parts::ReferenceGhosts` drops any mark closer than `MIN_GAP` = 6 LP
to the one before it.

Found by looking at a screenshot from the first real install, not by a test.
An idle dimension shaft was wearing fifteen graduations and nine numbers, drawn
over the measurement they were annotating — and the product owner's reaction was
the correct one: *does this have to be shown?*

**The code already disagreed with itself.** `Parts::ReferenceGhosts` opens with
"the sizes of nearby objects, marked on the dimension shaft **you are dragging**",
and `Layout` built them on every frame. So this is a defect against a documented
contract, not a change of mind. The rule the header implies is the right one: a
nearby object's size is actionable in exactly two moments — mid-drag, where it is
a snap candidate, and with a dimension armed, where it is a number about to be
typed. Outside those two, a mark you cannot act on is not information.

`MIN_GAP` closes the second half. `ReferenceDims` caps its scan at 200 rows and
nothing between that cap and the screen enforced the header's own "tens of these,
not hundreds". Label thinning did not help — it thins the *text* and leaves every
tick, so a crowded shaft became a grey smear with a few legible numbers on it.
Same rule, and the same reason, as `SnapTicks::MIN_TICK_SPACING_PX`.

Both were invisible to Tier 1 because **nothing tested when ghosts are built** —
the whole suite stayed green through the change that stopped drawing them. That
is the more useful finding: a feature with tests for *what* it draws and none for
*when* is a feature that can be switched off by accident.
*Reversing it:* the extension annotates a measurement nobody asked it to annotate,
and the first thing a new user does is look for the switch.

---

**D76 — The handle is a green disc with a cross, all 26 are shown, and the
dimension line was moved outside them.**
`Prims.cube_glyph` is deleted and replaced by `disc_glyph`; `handle_set`
defaults to `'all'`; `Metrics::DIM_OFFSET` is now derived from `HANDLE_REACH`;
`Handles.separate!` iterates to convergence instead of running one pass.

The product owner supplied a drawing. Everything below follows from it, and
**two of the four changes are defects the drawing exposed rather than taste.**

*The glyph.* The cube was three rhombi in three shades of near-white, chosen so
an idle handle "must not compete with the amber silhouette". That was the wrong
goal: a handle is the only part of the HUD you can take hold of, and the result
was a grab target the eye slid off. At 9 LP the three shades are also three
greys nobody can distinguish, so the craft went nowhere. A disc has one
silhouette from every angle and the cross gives it a centre to aim at. It costs
less too — one fill call per state instead of three, 4 draw calls for 26 handles
where the cube needed 6. The green is `#35D06A`, deliberately NOT `axis_y`
(`#2F9E44`): a handle and a Y dimension in one hue would be the same mistake
this palette already refused when it rejected a blue accent for colliding with
axis Z. Hover and drag stay violet.

*The dimension line was inside the handles, and that made feature #5
unreachable.* `DIM_OFFSET` was 26 LP. Handles are displaced `HANDLE_OFFSET` = 34
and their hit circle reaches **41.5**. So the shaft, and the label 10 LP beyond
it, sat *inside* the ring — and a handle is z 60 against a label's z 50, so the
handle wins, correctly. Clicking the number to type into it grabbed a handle and
resized the object. This was true before the drawing; fourteen handles merely hid
it, because the twelve edge-midpoint handles are exactly the ones that land on a
dimension shaft. `DIM_OFFSET` is now `HANDLE_REACH + DIM_CLEARANCE` = 53.5, so
the relationship cannot be broken by tuning one number in isolation.

*One relaxation pass does not separate 26 handles.* §5.4 specified "1 relaxation
pass". Measured on a plain 10×4×2 box with the full set: closest pair 6.88 LP
against a target of 11, and **eight of twenty-six handles whose own centre,
clicked, grabs a different handle**. Pushing A off B moves A into C and a single
sweep never revisits A. Iterating to convergence costs microseconds and fixes it
exactly; `MAX_PASSES` = 8 is an oscillation guard, not an expected limit.

Both defects were invisible to Tier 1 for the same reason: **every existing test
used a handle set that did not provoke them.** Changing a default is a legitimate
way to find bugs.
*Reversing it:* the number a user is meant to click cannot be clicked, and eight
handles resize the wrong axis.

---

**D77 — The dimension goes on the edge nearest the camera.**
`Parts::Dimensions.best_edge` scores the four parallel edges by distance from
`view.camera.eye` (new `Projector#camera_depth`) and takes the nearest; the old
"farthest projected midpoint from the centroid" survives only as a tie-break.

The old rule is a pure screen measure with no opinion about depth, so it
cheerfully put the dimension round the BACK of the object and the user read a
measurement floating behind the thing it measures. Reading `camera.eye` is fine
here — what `Render::Extents` refuses is ADDING it to a bounding box, which
drags the near plane onto the camera and clips the model.

**Two things were tried and deleted, and both are worth recording.**

First, "never let the outward normal point downward", applied as a correction
after the fact. It put the shaft and its label straight across the object being
measured, and `tc_dimensions`' existing
`test_the_shaft_sits_further_from_the_centroid_than_the_edge` caught it on the
first run. Away-from-the-centroid is not negotiable; a preference that fights it
is a bug.

Second, the same preference expressed properly — as a tie-break among edges of
equal depth, where it costs nothing. That one passed every test, and was deleted
anyway after measuring what it actually did: on an 800×400×100 slab the four
X-parallel edges sit at depths 111.2 / 112.9 / 125.6 / 127.1, so even the two
edges of the NEAR FACE are 1.5% apart and `DEPTH_TIE` (0.1%) admits exactly one
candidate. The preference could never fire. A rule that cannot fire is worse than
no rule: it reads, to the next person, as an explanation of behaviour it has
nothing to do with. `test_nearest_names_one_edge_and_not_a_group` now pins the
measurement so the tie window cannot be widened back without a deliberate choice.

The lesson is the one D70 keeps teaching in a different costume: the second
attempt was green, and green was not evidence.
*Reversing it:* dimensions drift behind the object as the user orbits.

---

**D78 — Two dimensions lie on the ground, one stands up.**
`best_edge` now ranks the four parallel edges: **lowest in world Z**, then
nearest the camera (D77), then screen spread. `Projector#world_point` supplies
the height.

This is what the product owner drew, and it is what every plan drawing does.
What shipped instead had all three dimensions bunched around whichever corner
happened to be farthest from the centroid on screen — a measurement floating in
the air beside the object rather than lying against it.

**One rule produces all three answers, and that is why it is this rule.** For an
X- or Y-parallel axis the four edges sit at two heights, so "lowest" keeps the
bottom pair and the dimension lands on the ground. For the Z-parallel axis all
four midpoints are at the SAME height, "lowest" cannot separate them, and the
choice falls straight through to nearest-the-camera — which is exactly right for
a vertical dimension. No `if axis == 2` anywhere, so there is no third case to
get wrong later.

World Z rather than the box's own third axis: "on the ground" is a fact about
the world, and a group rotated onto its side still has a bottom.

D77's earlier attempts at the same complaint — forbidding a downward normal,
then preferring upward edges — were both aimed at the wrong target. The user
never wanted the label pushed upward; they wanted it *on the ground plane*. Two
deleted attempts, and the fix was smaller than either.
*Reversing it:* three dimensions crowd one corner and none of them lies against
the thing it measures.

---

**D79 — Three dimensions, three slots: height left, width front, depth right.**
`Dimensions.assign_slots` runs once per frame and hands each axis a slot;
`best_edge` then picks within it — leftmost upright edge for `:left`, frontmost
ground edge for `:front`, rightmost ground edge for `:right`.

D77 and D78 both answered "which edge" with *nearest the camera*, applied to
each axis independently. That is the same question asked three times, so it got
the same answer three times: height and depth landed on the SAME corner, their
labels stacked, and the drawing the product owner sent back had the blue
dimension crowded against the green one. Nearest-the-camera is a good rule for
one dimension and a bad rule for three, because three dimensions have to be
placed *with respect to each other* — which no per-axis function can do.

Hence a pre-pass. The most upright axis on screen takes `:left`; of the other
two, the one whose ground edges sit lower on screen is nearer the viewer and
takes `:front`; the last takes `:right`.

**Assigned by projection, never by index.** `if axis == 2 then left` is right
in one view and wrong the moment the user orbits, or opens a group whose axes
are not the world's. `tc_dimensions` proves this the hard way: FakeView's
`axonometric!` sends the Y axis straight up the screen, so under it Y correctly
takes `:left` — and the first draft of the test, which asserted on axis 2, was
testing the projection rather than the rule. It now finds each axis BY SLOT, and
a separate test pins the case that actually ships (world Z up the screen → blue
on the left).

Measured on a 981×975×1365 mm plant under an iso camera: the three labels are
now at (390, 254), (947, 585) and (1000, 739), the closest pair 163 LP apart.
*Reversing it:* two of the three measurements are written on top of each other.

---

**D80 — Main viewport dimensions always show the model's current unit.**
`Units.format_dimension(inches, model)` keeps SketchUp responsible for conversion,
precision, decimal marks and architectural/fractional notation, then restores only
the current unit suffix when the model's **Suppress units display** option removed it.
`Parts::Dimensions` uses this path; dialogs, snap descriptions and stored values keep
using `Units.format`, so this is a viewport presentation rule rather than a global
format override.

The product reference labels the three axes `981 mm`, `975 mm`, `1365 mm`; the
current drawing showed only `800`, `400`, `100`. A screenshot has no Model Info
panel beside it, so a bare number is ambiguous even though its magnitude is right.
The regression probe was first run against the old formatter and failed with exactly
`["981", "975", "1365"]`, then passed after the dedicated path was connected.
*Reversing it:* a dimension screenshot no longer states whether `981` means
millimetres, centimetres, inches or another model unit.

---

**D81 — The two ground dimensions offset inside world XY, not perpendicular to the screen.**
The `:front` and `:right` shafts still start from the selected bottom edges, but
their 53.5 LP offset is now derived by taking the measured edge in world space,
building its horizontal perpendicular `[-dy, dx, 0]`, and projecting that vector
back to the screen. The sign is chosen away from the box centroid. `:left` keeps
the screen perpendicular because it is the standing dimension.

The previous shaft was parallel to the correct bottom edge, but its offset was a
2D screen perpendicular. Under an iso camera that vector does not generally
represent any horizontal world vector, so the red and green dimensions appeared
to dive below the red/green ground plane into negative Z. The regression probe
measured a normalized cross error of **0.6701** before the change and zero after.
The text box keeps a true screen perpendicular independently, so its hit quad
remains rectangular even though the ground extension leaders are oblique.
*Reversing it:* the two dimensions selected from ground edges visually leave the
ground plane as soon as the camera is not orthographic to a box face.

---

**D82 — The two ground shafts are drawn IN the bottom plane, not along the edge
they measure.**
`Dimensions.ground_bases` takes the chosen edge's two world endpoints, replaces
their Z with `Projector#world_bottom_z` — the lowest corner of the bounding box
— and projects those instead. `extension` then runs each witness line from the
true bounding-box extreme down to the shaft, so the dimension stays attached to
the point it is measuring.

D78 chose a ground edge; D81 made the offset horizontal. Both answered "put the
shaft where the lowest edge is", and that answer only coincides with what the
product owner asked for — *red and green in the same horizontal plane as the
bottom face* — while the target happens to be upright. **A tilted group has no
horizontal bottom edge at all.** Measured on a 981×975×1365 mm box tilted 20°
about X, under an elevation camera at 13 LP per inch: the width shaft sat
**17.79 LP (1.37 in) above the bottom plane and sloped**. After the change the
deviation is 0.0000 LP at 0°, 20° and at 35°+30° compound rotation.

The two new gates were proved by tripping — `ground_bases` forced to `nil`
reproduces exactly the 17.79 LP error in both. The second gate is the one worth
keeping honest: it asserts the witness lines still land on real box corners AND
that at least one of them spans a height difference, because on an upright
fixture every witness line is a zero-length stub and the test would pass while
proving nothing.

Known limit, not worked around: `ground_normal` still evaluates its perpendicular
at the *edge's* midpoint rather than the dropped one. Under an affine projection
these are the same vector; under a real perspective camera they differ by a
fraction of a degree. Left alone because the measured error is zero for every
projection the suite can express, and inventing a correction I cannot measure is
how D77 produced two dead branches.
*Reversing it:* a rotated plant measures its width along a line hanging in the
air above the pot, tilted to match the pot.

---

**D83 — The ground dimensions are constructed in world space and projected last,
and Tier 1 grew a perspective camera to prove it.**
`Dimensions.ground_layout` now moves the two base points sideways along a
world-horizontal perpendicular by a world distance, then projects. `ground_reach`
picks that distance from whichever end buys the fewest pixels, so DIM_OFFSET
stays a clickability guarantee at both ends (D76). `ground_normal` is deleted.

D81 and D82 both computed a screen-space offset vector and added it to both
endpoints. Two things were wrong with that, and only a perspective camera can
show either:

1. **The direction was garbage.** `ground_normal` subtracted `candidate[:mid]`
   — the AVERAGE OF THE TWO PROJECTED CORNERS — from the projection of the true
   world midpoint plus one inch. Under perspective those are different points.
   Measured on the product owner's 800x400x100 mm slab: baseline error
   **6.774 px** against a probe vector of **4.603 px**. Signal-to-noise below
   one, and the resulting offset was **69.5 degrees** away from the world
   horizontal. The depth dimension, whose probe happened to be 11.2 px, was off
   by 6.3 degrees — same bug, quieter.
2. **Even with the right direction it is the wrong construction.** One fixed
   screen vector added to both ends makes the shaft parallel to the edge ON
   SCREEN, and a screen-parallel line is not a world-parallel line. Isolated by
   tripping: **1.60 degrees** out of plane.

**781 tests were green through all of this.** Under an affine projection the
average of two projected points IS the projection of their average, so the
identity D81 leaned on holds exactly, and every Tier 1 fixture was affine. The
gate did not exist; the suite was not weak, it was blind. `test/unit/
tc_dimensions.rb` now carries a `Pinhole` class — a real perspective projection
AND its inverse onto a horizontal plane — and asserts the invariant where the
camera cannot flatter it: unproject both shaft ends onto the bottom plane and
the segment must be parallel to the measured edge, at a constant stand-off, with
zero slide along the edge. Both halves proved by tripping (screen-space
construction: 1.60 deg; a 20 deg skew of the outward direction: 2.56 in of
slide).

The lesson is not "add a perspective test". It is that **a fixture can be an
assumption**. Every affine projection in this suite quietly asserted that
projection commutes with averaging, and eight decisions were made on top of it.
*Reversing it:* the width and depth dimensions are square to nothing in
particular, and the error grows with how much perspective the camera has.

---

**D84 — Renamed to HTU Scale++. Three different spellings, because the `++` is
only legal in one of the three places.**

| Where | Value | Why not `htu_scale++` |
|---|---|---|
| Display name (`PLUGIN_NAME`) | `HTU Scale++` | free-form string; this is what the user reads |
| Ruby module | `HtuScalePlusPlus` | `+` is not a constant character — `module HtuScale++` is a SyntaxError |
| Folder / `PLUGIN_ID` / `.rbz` | `htu_scale++` | the product owner chose the literal spelling |

The product owner was offered `htu_scale_plus` and `htu_scale_pp` and chose the
literal `++`, having been told the `+` in a path is a risk this machine cannot
fully clear: Tier 2 and Tier 3 have never run, so nothing here can prove the
Extension Warehouse's `.rbe` encryption or a real install survives it. What IS
proven: 123 zip entries round-trip through `rake rbz`/`rbz:verify` with the
`++` intact, `rake verify` resolves the loader and the glyph assets, and 783
tests pass. There is also a sibling folder on this machine, `curic_scale++`, so
the character is at least not novel for a SketchUp extension.

**Not a `s/Phuc/Htu/` sweep.** The author is *Trinh Van Phuc* and his name is in
`PLUGIN_AUTHOR`, the copyright line, `NOTICE.md` and `README.md`. The rename
script replaces five specific tokens and aborts on any file where the count of
`Trinh Van Phuc` changes. Renaming the product must not rename the person.

Five brand strings did not spell the name the way the module or the folder does
and had to be swept separately, after a case-insensitive search for `phuc` over
the whole tree:

- `net.luvina.phucscale.scale_overlay` — **live.** Registered with SketchUp and
  compared against every overlay in the model.
- `phucscale.glyphs/1` — a wire tag for the glyph asset, and a **dead constant**:
  nothing reads `Font::FORMAT` and the committed JSON has no `format` field.
  `docs/PLAN.md` specifies it; it was never wired up. Renamed, not deleted, but
  the gap is now recorded.
- `PHUC_HARNESS_ONLY`, `PHUC_HOST_VERSION` — environment switches.
- `PHUC_MANUAL_SAVE_RELOAD`, `PHUC_MANUAL_FILE_NEW` — Tier 3 branch names.
- `PhucFakeLength`, `PHUC_LOADED_FILES`, `phuc-scale-tools`, four `mktmpdir`
  prefixes — test-harness and tooling identifiers.

Four tests broke, all of them asserting the display name as a literal. They now
build the expectation from `PLUGIN_NAME` and `PLUGIN_VERSION`, so the next
rename cannot leave a diagnostics banner claiming the old brand.

*Reversing it:* nothing breaks — but the two names in the tree would disagree
about which product this is, which is how a stale `phucscale` overlay id
survives into a shipped build and silently fails to match.

---

**D85 — The two HtmlDialogs are WITHDRAWN, not deleted.**
`Actions::WITHDRAWN = %i[favorites settings]`. `registry` rejects them, `live`
strips them from TOOLBAR and MENU and tidies the separators they leave behind.
Emptying that one array restores both features.

Filtered out of the **registry**, not merely off the menus. An id dropped from a
surface but left in the registry is still reachable — `Actions.invoke(:settings,
session)` from the Ruby console, from a shortcut, from any surface added later.
Withdrawn has to mean withdrawn, and `tc_boot` now asserts it four ways: absent
from the registry, `invoke` returns false, absent from all three surfaces, and
`App::Commands.command` returns nil.

**What this buys.** Risk #8 and risk #12 are the only two the automated tiers
cannot see at all: #8 is a dialog that works when installed from source and
fails ONLY inside the encrypted `.rbz`, #12 is CEF's behaviour on SU2023. Tier 1
and Tier 2 both run from source. Withdrawing the two entry points takes both off
the reachable surface without waiting for hardware neither tier can substitute
for.

**What it costs, measured rather than assumed.** Ten of the nineteen settings
keys had the Settings dialog as their ONLY user interface: `uniform_from_corner`,
`dim_text_size`, `handle_set`, `snap_increment`, `snap_to_reference`,
`parent_fit_mode`, `parent_fit_axes`, `overlay_enabled_default`, `log_level`,
`log_to_file`. They keep their defaults and stay settable from the Ruby console;
they are no longer settable by a user. The other nine are on the toolbar, the
menu or the right-click menu and are unaffected. Two of the ten — `dim_text_size`
and `handle_set` — are ordinary preferences a user will want, and promoting them
to the menu is a small job whenever the product owner wants it.

**The artwork stays and is still audited.** `icon_bases` reads
`defined_actions`, which keeps the withdrawn entries, so `rake icons:verify`
still accounts for `favorites.*` and `settings.*` instead of reporting artwork
nobody asked for. Deleting the icons would have made the restore a bigger job
than the removal.

`tc_boot` also gained `test_the_withdrawn_dialogs_are_still_built_and_still_shipped`:
the dialog classes, their entries in `FILES` and both HTML pages must remain. A
later "cleanup" that deletes them has to be a decision, not a side effect.

Separator tidying is in `live` rather than left to the install loops, which
already collapse stray separators. The loops keep the UI right; `live` keeps the
CONSTANT right, so `TOOLBAR` cannot end `..., :reset, nil]` and imply a trailing
divider that never renders. Proved by tripping — removing the trailing-nil pop
turns `test_no_surface_carries_a_stray_separator` red on the toolbar.

Toolbar 11 → **10** items, menu 20 → **18**, context menu unchanged at 12.
*Reversing it:* the two dialogs come back, and with them the only two risks in
the register that no automated test on any machine can reach.

---

**D86 — Four UI changes from a side-by-side with the reference product.**
The product owner put a screenshot of Curic Scale++ next to one of ours and
asked for the difference to be closed. Four things differed; two were confirmed
with him because they contradicted earlier instructions, two were unambiguous.

| | was | now |
|---|---|---|
| Bounding box | amber `#FFB020` | yellow `#FFE800` |
| Handle | 16-segment disc **with a crosshair** | solid **hexagon**, no crosshair |
| Dimension shaft | 1.5 LP colour inside a 4.5 LP halo | 2.5 LP inside 4.25 (`DIM_HALO_RATIO` 1.7) |
| Dimension label | `805 mm` | `805` |

**The shaft was never actually white.** It was `Palette.axis` all along, drawn
1.5 LP wide under `Palette.halo_width` — which is `3.0 ×` for hairlines, so
two thirds of the drawn width was near-white casing and the eye read the
average. The arrowheads, which are `canvas.tris` and have no halo at all, were
the only part that looked right, and that asymmetry is what identified the
cause. `halo_lines` gained a `ratio:` override rather than a second global
constant: a caller whose stroke is the subject, not the outline, may narrow its
own casing and nothing else's.

**The unit suffix had to be STRIPPED, not merely stopped.** Measured before
touching it: `Units.format(31.5)` on a millimetre model already returns
`"800 mm"`, because SketchUp's own formatter appends the unit unless the model
has ticked *Suppress units display*. So D80 — which appended a suffix only when
one was missing — was a **no-op on every default model**, and reverting it alone
would have changed nothing at all on screen. The `mm` came from SketchUp.

Imperial marks are exempt: `2' 6"` without them is `2 6`, a false label rather
than a short one. Driven by the model's declared unit, so a unit `UNIT_SUFFIX`
does not know keeps its suffix instead of being silently mangled.

**A gate that gated nothing.** The first draft of the imperial test used a
feet-and-inches label — and `2' 6"` ends in `"` while the declared unit is `'`,
so the strip regex misses it whether the guard is there or not. It passed with
the guard deleted. Replaced with decimal inches (`31.5"`), where the trailing
mark and the declared unit are the same character; that one goes red on the trip
with `31.5`. The feet-and-inches case is kept, for the different reason.

Handle paint dropped from 4 draw calls to **3** — six with the cube glyph (three
fills for three shades, D76), four with the disc and its crosshair, three now.
Six segments instead of sixteen also costs 10 fewer triangles and 10 fewer line
segments per handle, across up to 26 handles a frame.

*Reversing it:* the tool stops matching the drawing the product owner is working
from, and the dimension lines go back to reading as white.

**Recorded because it is a product risk, not a technical one:** the target of
this comparison is a commercial extension by another author, and the changes
move our appearance toward it while the name already shares its `Scale++`
suffix. Raised with the product owner, who decided to proceed. See also the
naming note in D84.

---

**D87 — Three more from the same side-by-side: label inside, label on a plate,
no dark casing on the box.**

| | was | now |
|---|---|---|
| Number | `DIM_LABEL_GAP` **outward** of the shaft | **inward**, between shaft and object |
| Behind the number | nothing | opaque white plate, `Palette :label_plate` |
| Bounding box | yellow over a dark halo | **bare yellow**, one draw call |

**Moving the label inward re-created D76's defect on the first run.** The label
is the thing feature #5 asks the user to click; putting it on the inner side of
the shaft put its inner edge at 31.5 LP, back inside a handle ring that reaches
41.5, and handles sit at z 60 against a label's z 50. `test_every_dimension_is_
clickable_at_its_own_label` returned `:handle`. The gate D76 left behind did its
job eleven decisions later.

The fix is the same shape as D76's and one level more honest: the term that has
to clear the ring was never the shaft, it is the **label plate**.

    DIM_OFFSET = HANDLE_REACH + DIM_LABEL_GAP + DIM_LABEL_HALF + DIM_CLEARANCE
               = 41.5         + 10.0          + 16.0           + 12.0        = 79.5

Written as the sum it really is — largest text size included — so changing the
text scale or the plate padding cannot quietly break feature #5 a third time.
The shaft moves out from 53.5 to 79.5 LP; the label's inner edge lands at 53.5,
which is where the shaft used to be.

**`box_quad_lp` was being computed for every dimension and painted by nobody.**
It is now the plate. Opaque, not a tint: the label sits over the object, and a
translucent plate over a dark face is a grey smear with a number somewhere in it.
`tc_dimensions` gates that the plate covers every glyph it sits under and that
its alpha is 255.

**The dark casing on the silhouette is gone**, which removes the one place in
the extension where the two-pass halo technique had to invert. The cost is
recorded rather than hidden: bare yellow on a white or pale-yellow face has very
little contrast, and the silhouette is what says WHICH object is selected. If
that bites on real models the fix is a casing again, not a different yellow —
no yellow is legible on yellow. Silhouette painting dropped from 2 draw calls
to 1.

`test_the_silhouette_is_bare_yellow_with_no_dark_casing` asserts an ABSENCE,
because what would come back is a second `GL_LINES` call in a different colour
and no other test in the suite counts colours.

**And one test that measured the wrong pass.** `test_the_drawn_glyphs_fit_the_
measured_box` reads every coordinate `paint_text` draws — which now includes the
plate, deliberately `ACTIVE_BOX_PAD` wider than the text on each side. It
reported the label as 7 LP wider than it had been measured to be: a true
statement about the wrong pass. It now skips the first draw call, and the plate
gets its own gate instead.

*Reversing it:* the numbers drift outward into empty viewport, sit unreadable on
top of whatever texture is behind them, and the selection box grows an outline
the reference does not have.

---

**D88 — Smaller number, plate tight to the ink, and the label now hangs from
the shaft by its own measured height.**

| | was | now |
|---|---|---|
| `dim_text_size` default | `medium` (15 LP) | **`small` (12 LP)** |
| Plate padding | `ACTIVE_BOX_PAD` 4.0 | **`LABEL_PLATE_PAD` 1.5** |
| Label offset from shaft | fixed `DIM_LABEL_GAP` 10.0 | **derived from the measured label** |

The plate and the hit target used to share `ACTIVE_BOX_PAD` and wanted opposite
things from it — a plate wants to be tight to the ink, a click target wants to
be generous. They are separate constants now; the hit quad is unchanged.

**The fixed gap could not survive the smaller text.** At 10 LP it parks a small
label in mid-air, and at TEXT_SIZE `large` — still reachable from the console —
the plate climbs 4.5 LP OVER the shaft, and an opaque plate on top of the line
it labels erases the dimension. The offset is now
`half the measured label + LABEL_PLATE_PAD + DIM_LABEL_CLEAR`, so the plate
hangs just inside the shaft at any size.

**Two numbers I had guessed, corrected by measuring.**

`Text::Renderer.measure("1365", …)` gives 16.37 / 20.46 / 25.92 LP tall for
small / medium / large. D87's hand-picked `DIM_LABEL_HALF = 16.0` was therefore
**1 LP short** of `large`'s real half-height plus padding — a `large` label
would have grazed the handle ring, which is the D76/D87 defect a third time.
Replaced by `DIM_LABEL_SPAN = 31.0`, the full inward reach, measured. Sized for
`large` even though `small` ships: a shaft that only clears the ring at the
default size is a trap, not a clearance. `DIM_CLEARANCE` came down 12 → 8 so
the net move is 79.5 → **80.5 LP**.

**Two gates that gated nothing, both found by tripping.**

`test_the_plate_covers_every_glyph_it_sits_under` measured at `medium` while the
layout built at the shipping default, and reported a glyph 0.057 LP outside its
plate — a real symptom of a mismatch that existed only inside the test. It now
pins the size and sweeps all three. Production cannot have that gap: `Hud`
passes `layout.text_size`, the same value the layout measured with.

`test_the_plate_never_covers_the_shaft_it_hangs_from` measured distance from
each plate corner to the shaft MIDPOINT — an amount dominated by half the
label's width, about 15 LP, which can never reach a 2 LP threshold. It passed
with the fix reverted. Rewritten as the perpendicular distance to the shaft
LINE, it reports 0.316 LP on the trip and 2.0+ when correct.

*Reversing it:* the numbers get bigger than the reference, the plate grows a
4 LP white margin on every side, and at any size but the default it either
floats away from its line or sits on top of it.

---

**D89 — Witness lines in the axis colour, no arrowheads, a tick where the two
cross.**

| | was | now |
|---|---|---|
| Witness lines | grey `:leader`, one batched pass, haloed | **axis colour**, per dimension, bare |
| Shaft ends | an 8 LP arrowhead each | **overshoot 4 LP** past the witness line |
| `Prims.arrow_tris` | — | **deleted** |

Two arrowheads 8 LP long on a shaft whose whole label is now 12 LP tall were
competing with the number for the reader's attention. A tick crossing is what a
CAD dimension uses at this size, and it comes free: the witness line already
overshoots the shaft by 6 LP, so the shaft only had to overshoot the witness
line to turn a T into a cross.

**`a_lp` and `b_lp` do not move with it.** They are where the object ends and
the whole measurement is read off them; the overshoot is applied in
`shaft_stroke` at paint time and exists only as a stroke.

Layer 40 went from **11 draw calls to 9**. The witness lines lost their shared
batch — three colours cannot be one call — but they also lost their halo, which
was two calls for a 1 LP line and is not what the reference draws. The trade is
recorded: on a dark model a bare thin red line on a dark red face will be hard
to see. The shaft, which carries the measurement, keeps its casing.

`arrow_tris` is DELETED, not left for a rainy day, along with its three tests —
same rule that removed `cube_glyph` at D76. An unused geometry helper with
passing tests reads as coverage.

**A gate that agreed with itself.** The first version of
`test_the_shaft_stroke_overshoots_but_the_measured_endpoints_do_not` asserted
only `span == measured + 2 * DIM_TICK_OVER`. Set the constant to zero and both
sides collapse to `measured`: the tick stops existing and the test stays green.
The trip proved it — one failure where two were expected. It now asserts
constant-FREE first (`span > measured`, `DIM_TICK_OVER > 0`) and only then
checks the exact amount.

*Reversing it:* arrowheads crowd a label two thirds their height, and the
witness lines read as grey whiskers on a coloured bar rather than as part of the
same object.

---

**D90 — Handles sit on the box. The fan is a cure, not a default.**

Reported as *"các điểm để kéo thành hình hộp chứ không phải lục giác"* — the drag
points should form the box, not a hexagon — with two arrows pointing at handles
floating in the middle of a face, attached to nothing, at the centre of a dotted
star.

| | was | now |
|---|---|---|
| Placement | **every** handle displaced 34 LP radially from the centroid | drawn **on** its anchor |
| Displacement | radial offset **plus** relaxation | relaxation **only** |
| Fan limit | none — relaxation could walk a handle anywhere | `HANDLE_FAN_MAX` = 34, enforced after every pass |
| Leaders | 26, from a common centre, always | only for a handle that had to move — **zero** on a fat box |
| Glyph | hexagon (6 tris, 6 segments) | **square** (2 tris, 4 segments) |
| `Metrics::HANDLE_OFFSET`, `HANDLE_SEGS`, `Handles::FALLBACK_ANGLE`, `Handles.radial` | — | **deleted** |

**The reason for the old behaviour was real and is still real.** A 0.01" panel
projects its eight corners into a cluster a few pixels across at any useful zoom,
and eight overlapping grab targets are one grab target. What was wrong was
applying the cure to every object: on an ordinary box it produced twenty-six dots
in a rosette around the centroid, none of them on the thing being scaled.

`separate!` was already the whole cure. It moves a handle exactly when a handle is
too close to another one, which is the condition the fan exists for — so the
displacement is now entirely its output, and the radial term is gone. The handles
draw the box because on a box they are the box.

**The leash is new, and it strengthens D76 rather than relaxing it.** `HANDLE_REACH`
— which `DIM_OFFSET` is derived from, which is what keeps a dimension label
clickable — was `HANDLE_OFFSET + size/2 + slop`. But relaxation could push a
handle past that and nothing stopped it: the bound was an assumption, not a bound.
`leash!` now clamps every handle to `HANDLE_FAN_MAX` of its anchor after each
pass, so `HANDLE_REACH` means what it says and `DIM_OFFSET` does not move.

`draw_lp` is a **copy** of the anchor, not the same array. `separate!` mutates it
in place, and sharing it would drag the anchor along — the leader would join a
point to itself, the leash would measure zero, and a handle would claim to mean
wherever the relaxation left it. Tripped: 3 failures and 1 error.

**The glyph.** A square is the cheapest of the four it has been — 2 triangles and
4 segments against the hexagon's 6 and 6 — and the only one whose edges run
parallel to the dimension lines it sits among. The hexagon of D86 was chosen
against a disc it was indistinguishable from at 9 LP. Asserted on geometry (four
corners, every side axis-aligned) rather than on a segment count, so no constant
can be turned to make a rounder glyph pass.

`Handles.build` no longer takes the projected centroid, so a box whose centroid
fails to project keeps its handles instead of losing all of them.

Four trips, all real: no leash → 1 failure; shared anchor array → 3 failures and
1 error; hexagon restored → 3 failures; unconditional displacement restored → 3
failures.

*Reversing it:* handles return to a fixed radial fan, which reads correctly on a
thin panel and as confetti on everything else — and `HANDLE_REACH` goes back to
being a number nothing enforces.

---

**D91 — The shaft offset is a function of what is actually on screen, not a
constant sized for the worst case.**

Asked for the witness lines at **a third** of their length. They were 80.5 LP;
a third is 26.8.

**A third is not reachable, and the arithmetic says exactly why.** The number
sits between the edge and the line (D87), so the offset must contain it: at the
shipping text size the label spans 21.4 LP, a handle occupies 7.5, and the two
touching already comes to 28.9. 26.8 would put the number under a handle, which
is D76 — a handle is at z 60 and a label at z 50, so clicking the number to type
into it grabs a handle and resizes the object.

What was reachable was **32.9 LP — 41%, a 2.4× shortening** — by noticing that
every term of the old constant was a worst case, and that none of them was true
at the same time as the others:

| term | was | now |
|---|---|---|
| handles | `HANDLE_REACH` 41.5 — where a handle CAN be | `fan + HANDLE_FOOTPRINT` — where the handles ARE this frame; **0 + 7.5** on a box with room |
| label | `DIM_LABEL_SPAN` 31.0, pinned to `'large'` | the **measured ink** of this dimension's own number, 21.4 at the shipping size |
| air | `DIM_CLEARANCE` 8.0 | 4.0 |
| total | **80.5, always** | **32.9** roomy · 66.9 on a sliver · 42.4 at `'large'` |

`Metrics::DIM_OFFSET` and `DIM_LABEL_SPAN` are **deleted**; `Metrics.dim_offset(ink_h, fan_lp)`
replaces them, and the offset is computed per dimension inside `place`, which now
measures the label BEFORE laying out rather than after.

**This is only affordable because of D90.** While every handle was displaced 34 LP
unconditionally, `fan` was 34 always and the first term could not shrink. Handles
on the box are what let the dimensions come in with them.

`Layout` passes `Parts::Handles.fan_lp(@handles)` — the largest displacement any
handle actually took — into `Dimensions.build`. So on a sliver, where the handles
still have to fan out to stay separable, the shaft moves out with them and
feature #5 survives; and when handles are hidden entirely the fan is 0.

**A coupling with no gate.** Trip: replacing that argument with a literal `0.0` —
severing the link entirely — left all 794 tests green. Every existing test used a
fixture whose handles never fan, so the term was never exercised. Added
`test_a_fanned_out_handle_set_pushes_the_shaft_out_with_it` in `tc_layout`, which
builds a real HUD on a 40×30×0.02 sliver and on a 40×30×20 box and asserts the
shaft is at the bare floor on one and pushed past it on the other. Now the trip
gives 1 failure, and so does reporting the fan as a constant.

Trips: clearance to -1 → 1 failure; offset ignoring the measured label → 2; fan
severed → 1; fan pinned at maximum → 1.

*Reversing it:* 80.5 LP of white space around every object, sized for a text size
nobody is using against a handle position nobody's box produces.

**Still open, and the user's call:** the last 6 LP down to a true third exists
only if the number stops sitting between the edge and the line — on the line, as
most CAD dimensions draw it, the label costs nothing and the offset floor becomes
about 12 LP.

---

**D92 — The target's own axis triad, at layer 15; the leaders step back.**

Reported as *"thiếu trục toạ độ trong vật thể"* — the coordinate axes inside the
object are missing. Nothing in the extension said which way the object was
facing: the dimension colours name an axis, but a colour is not a direction, and
on a rotated group the red dimension can run in any screen direction at all.
`docs/PLAN.md` has no such feature — this is new surface, not a correction.

New part `Render::Parts::Axes`, **L4**, **z 15** — after the silhouette, before
every leader, label and handle.

**From the box centre, not from the group's origin.** Offered both; the box
centre was chosen. A Group's real origin is wherever whoever built it left it —
it can sit metres from the geometry or off screen, and a triad the user cannot
see is worse than none. *"Trong vật thể"* was the request, and the box centre is
the only point guaranteed to satisfy it.

**Each axis ends at `face_center_a(axis, 1)`** — exactly half the box, and
exactly the anchor of that axis's positive face handle. So the axis points at
the control that drives it, and the triad grows and shrinks with the object
during a drag instead of floating at a fixed screen size. That is also why the
triad is **tied to `handles_visible`**: with the handles off it points at nothing.

Faint (alpha 130), thin (1.0 LP), dashed, no halo, three calls for three
colours. A triad in one colour would say the orientation without saying which
axis is which; a solid one at a dimension's weight would compete with the lines
that carry the measurement.

**And the leaders stepped back with it** — alpha 175 → **90**, dots 200 → **110**.
On a sliver a dozen fanned handles converge into a dotted star that read as the
loudest thing on screen while saying the least. They stay, because a displaced
handle with no tether claims to mean wherever the relaxation left it and the
user grabs the wrong axis.

The hierarchy is now asserted as an **ordering** rather than as three magic
numbers: `leader 90 < axis_hint 130 < dim_inactive 200`. A leader explains a
handle, the triad hints at orientation, a dimension carries the measurement.

**The layering gate did its job unprompted.** The new file failed `tc_layering`
three ways before a single behaviour test ran — undeclared layer, load order,
harness/main divergence.

Seven trips, all real: triad over the leaders → 1 failure; one colour → 1; solid
at full weight → 2; tip at a corner instead of the face handle → 3; drawn with
the handles hidden → 4; leaders back at full strength → **0 at first**, which is
what added `test_a_leader_is_fainter_than_the_triad_and_the_dimensions`, and 1
after.

*Reversing it:* a rotated group is again a yellow box with three coloured lines
whose colours mean nothing the user can see.

---

**D93 — Each axis runs to BOTH face handles, and ends where the handle is drawn.**

Reported with six handles boxed in red: *"trục phải kéo đến điểm point trong
hình"* — the axis must reach the marked points. Six points, three axes.

| | D92 | now |
|---|---|---|
| Rays | 3 — the positive half only | **6** — three full lines through the centre |
| Tip | `face_center_a(axis, side)`, the point the handle MEANS | the point the handle is **drawn** at, falling back to the face centre |
| Draw calls | 3 | **3** — both halves of an axis share a colour, so they share a call |

The second row is the one that matters. On a fat box the two are identical. On a
sliver the face handles have to fan out to stay separable (D90), and an axis
stopping at the anchor pointed at empty space while the handle it was about sat
somewhere else with its own dotted leader — two lines saying the same thing and
disagreeing about it. Now the axis arrives at the control, and the leader it
duplicates is the one it replaces.

Keyed by `index - 8`, the face handle's own offset in the enumeration `Handles`
publishes and `Solver.grip` shares, rather than by parsing the id — so there is
still exactly one place that decides what handle 11 is.

**Another coupling with no gate, the second in three decisions.** Trip: dropping
`@handles` from the `Axes.build` call in `Layout` — severing the whole feature —
left all 812 tests green. `tc_axes` passes handles explicitly and `tc_layout`
never looked at the tips, so the one line that connects them was invisible to
both. Added `test_the_triad_follows_the_handles_it_points_at`, which builds a
real layout on a 40x30x0.02 sliver and asserts every displaced face handle's
drawn position appears among the axis tips. Trip now gives 1 failure.

Trips: positive half only → 8 failures; tip at the anchor → 1; handles not
passed → 0 at first, 1 after the gate existed.

*Reversing it:* a triad that points at three of the six controls it is about,
and points past them the moment the object is thin.

---

**D94 — An axis lock collapses the handle set to the two handles that mean it.**

Reported as *"tôi chuyển sang X only vẫn nhiều điểm point"* — switched to X only,
still lots of points. Twenty-six of them.

**They were all the same handle.** Under `axis_lock` = 'x' every handle scales X
about the reflection of itself, and for X that reflection has the same x for
every handle on the same side. The four corners with ix=1, the four edges beside
them and the face between them are ONE result reached nine ways. The screen was
offering twenty-six choices and the tool had two.

So a lock now yields exactly `f{axis}0` and `f{axis}1`.

**An override, not an intersection.** `handle_set` = 'corners' contains no face
handle at all, and intersecting would leave an object with a lock and no way to
drag it. The lock replaces the set outright.

**'xyz' is deliberately untouched.** Under uniform scaling the fixed point
differs in all three coordinates, so all twenty-six really are twenty-six
distinct results. The rule is *show a handle when it does something no other
handle does*, and only x/y/z fail it — the exemption falls out of the rule
rather than being carved out for it.

`axis_lock` is now copied into `Layout::Input`, reversing the note that said it
never would be: the reason given there — that nothing the layout DRAWS depends
on it — stopped being true. The persisted value only. `Interact::Modifiers`
overrides it for the duration of one drag, and a handle set that reshuffled
while the user held Shift mid-gesture would move the grip out from under the
cursor. It is also part of the frame key, so a lock change rebuilds on its own
rather than relying on `ModelBinding` to have marked the session dirty.

Trips: lock intersecting instead of overriding → 4 failures; `axis_lock` not
copied into the input → 4; 'xyz' collapsed too → 1; lock left out of the frame
key → **0 at first**, because the test invalidated the layout by hand and so
proved nothing about the key. Rewritten to change the setting and call `ensure!`
directly — a cache that only happens to be correct is not a cache — and the trip
now gives 1.

*Reversing it:* twenty-six grab targets for two behaviours, and the user reading
the difference between them off nothing.

---

**D95 — A lock hides the axes it forbids, and one module decides what a lock is.**

Reported as *"ví dụ Ox thì chỉ Ox được nhìn thấy"* — with Ox, only Ox should be
visible. D94 collapsed the handles and stopped there; the other two dimensions
and the other two thirds of the triad were still on screen.

They are not merely unused under a lock. They are **unreachable**: no handle
drives them, and feature #5's route — click the number and type — would have to
either ignore the lock or refuse. A number you cannot change, drawn in the
colour of an axis you cannot reach, is an offer the tool will not honour.

| under `axis_lock` = 'x' | before | now |
|---|---|---|
| Handles | 2 (D94) | 2 |
| Dimensions | 3 | **1** |
| Triad axes | 3 | **1** |

**Slots are still assigned for all three.** Which side of the box the surviving
dimension sits on depends on where the other two would have gone (D79), and a
lock that also moved the remaining line would read as two changes at once.

**New `Render::AxisLock`, L4.** Three parts read the lock, and each was one
`case` away from its own opinion about which tokens count and what an unknown
one means. A HUD where the handles agree the lock is on and the dimensions do
not is worse than either behaviour alone. `Parts::Handles::LOCK_AXIS` moved into
it rather than being copied.

Unrecognised tokens — nil, '', a token from a future version's settings — read
as NO lock, showing more rather than less: a typo in a saved preference must not
be able to hide the tool. Trip: making an unknown token mean axis 0 gave **22
failures and 6 errors**, which is what a wrong default here costs.

A Symbol is not unrecognised; everything goes through `to_s`, so `:x` and `'x'`
are the same lock. My first test asserted otherwise and was wrong — the code was
right, the assertion was too broad, and it now says the normalisation is
deliberate.

Trips: dimensions ignoring the lock → 1 failure; triad ignoring it → 1; lock not
passed from `Layout` to the triad → 1; 'xyz' counted as a lock → 4; unknown
token treated as a lock → 22 failures and 6 errors.

*Reversing it:* two numbers and two axes drawn in full strength that nothing on
screen can change.

---

**D96 — Favourite sizes come back as a right-click on the number itself.**

The screenshot was **Curic Scale++**, not ours: our context menu is built from
`Actions::CONTEXT` and has no `275 (x0.5)`, no `Show Manager`, no `Text size`.
Said so before building anything. The ask that came back was for HTU's own
version: show the favourite sizes, Add to save, Del to remove, Text size as
small/medium/large, and all of it surviving a SketchUp restart.

**Feature #13 was never dead — it had no door.** D85 withdrew the favourites
dialog and the settings dialog together, which left a working store, a working
applier, a 500-row cap and a CSV importer with nothing able to reach them.
`Model::Favorites` needed **no changes at all**: it is a `JsonStore` file, so
"lưu qua mỗi lần SU bật tắt" was already true.

And the right-click is a better home than the dialog was. A favourite is applied
TO a dimension, and this is the only surface where the dimension is already
chosen — which is why **applying writes to the axis that was right-clicked, not
the axis the row was saved on**. A saved 550 is a length; the gesture picks
where it goes.

| item | when it appears |
|---|---|
| the favourite sizes | always, titled by the row's derived label |
| `Add <label>` | only when that exact length is NOT already saved |
| `Delete favourite` ▸ | when there is at least one |
| `Text size` ▸ Small/Medium/Large | always, live radio |

`Add` hides itself once the length is saved, because then the row is in the list
directly above: the state is visible either way and there is no item that
silently does nothing.

**MENU_INLINE = 12 is a shape, not a cap.** With the dialog withdrawn this menu
is the store's only surface, so a row that did not fit would be a row the user
could never see or delete again. Up to twelve are inline; past that all of them
move into a submenu. Every row is always reachable.

`dim_text_size` also lost its only surface at D85, and it is the one setting
whose whole effect is on the thing being right-clicked. It came back here.

**A leak the new tests exposed.** `HtuTest.reset!` called `Favorites.forget!`,
which drops the memo — but the store is a file in the shared sandbox and
outlived it. Favourites accumulated across cases, and three of the new tests
passed or failed by minitest's random seed. `reset!` now deletes the store file
too. Every favourites test in the suite has been running against whatever the
previous case left behind.

**And the fourth ungated wire.** Trip: dropping the cursor position from
`ScaleTool#getMenu` — so the section could never appear in SketchUp — left all
832 green, because `tc_actions` calls `ContextMenu.build` directly. Gated in
`tc_scale_tool` with device-pixel coordinates through the real entry point;
trip now gives 2. Same hole as D91, D93 and D95.

Trips: menu ignoring where the click landed → 1 failure; favourite applied to
its saved axis → 1; overflow rows dropped instead of moved → 1; `Add` offered
for a length already saved → 1; cursor never reaching the builder → 0, then 2.

*Reversing it:* a store with 500 rows, a CSV importer, an applier that shares
the undo path with every other size change, and no way to reach any of it.

---

**D97 — A right-click on a number shows that number's menu, and only it.**

*"khi click vào chữ thì tôi chỉ muốn hiện về properties chữ thôi."* D96 put the
dimension section on TOP of the ordinary menu; it should have replaced it.

The change is a single early return, and the reason it is right is a rule rather
than a preference: **a context menu answers "what is under the cursor".** The
axis lock, the origin mode, snap and reset are about the OBJECT, and the object
is one click away in any direction — there is no gesture the user loses. A menu
that carried the label's properties and the object's actions at once answered
neither question first, and the thing they had actually aimed at was the shorter
half of it.

So: on a label — favourite sizes, `Add`, `Delete favourite`, `Text size`. Off a
label — exactly the menu that shipped before D96, unchanged.

The separator moved with it: it now sits between what APPLIES a size and what
MANAGES the list, which is the real seam in this menu. Before, it separated the
label's items from the object's, and the object's items are gone.

Trips: appending instead of replacing → 1 failure. Gated from both sides — a
click on a number must not carry `axis_x`, and a click off one must not carry
`Text size`.

*Reversing it:* fifteen items where the user aimed at four.

---

**D98 — `Add...` and `Del...` are dialogs, and both take several sizes at once.**

```
  45 mm
  200 mm
  400 mm
  ─────────────
  Add...
  Del...
  ─────────────
  Text size    >
```

D96's `Add 550` saved exactly the number under the cursor and hid itself once
that number was saved. It could not add anything else, which made the store's
own 500-row cap a joke: at one favourite per trip through a context menu, nobody
was ever going to reach it. The ellipsis in the requested names is the whole
point — these open something.

**`UI.inputbox`, not an HtmlDialog.** The favourites HtmlDialog is exactly what
D85 withdrew, and this is a prompt rather than a manager: no HTML, no CSS, no
dialog host, native on both platforms, and it cannot be left open to go stale
against a model that changed underneath it.

**Add...** — one field, prefilled with the number that was right-clicked, so the
common case is *Add, Enter*. Everything past it is typed, separated by commas,
semicolons or newlines. The newline is there for a column pasted out of a
spreadsheet. Each entry goes through `Units.parse`, which is `to_l` — so `45mm`,
`45 mm`, `1' 6"` and `450` all read, in whatever the model's units are.

A rejected entry comes back **in the user's own words**: *"added 2. Could not
read: 4OO"*. `1 of 3 failed` is not actionable; the string they typed is. A size
already in the list is skipped rather than duplicated and is NOT reported as a
failure — they asked for it to be there, and it is there.

**Del...** — one row per favourite, each a Keep/Delete dropdown, so several go in
one trip. It defaults to Keep everywhere: pressing OK without touching anything
must be a no-op, not a massacre. Gated, because that default is one word away
from being the other one.

`DEL_FIELDS = 20`, and the cap is **in the title**: *"Delete favourite sizes
(first 20 of 25)"*. A 500-row inputbox is not a dialog, and deleting what is
shown reveals the next batch — nothing is unreachable. Trip: dropping the count
from the title → 1 failure.

Trips: one size per dialog → 2 failures; cancel treated as OK → 1; Del
defaulting to Delete → 2; overflow truncated silently → 1; unreadable entries
swallowed → 1.

A note on the tooling, not the code: two of these trips came back green the
first time because the `perl -0pi` patch never matched and I read 0 failures as
"the gate is missing". A trip that does not change the file proves nothing about
the test. Both were redone with an asserting patcher, and both then failed as
they should.

*Reversing it:* a favourites list that can only ever grow one row at a time,
from whatever number happened to be under the cursor.

---

**D99 — `Add...` is a window with an Add button, and the list grows under it.**

*"thêm nút add thay nút ok, mỗi lần bấm add thì thêm vào list hiển thị luôn,
còn bấm ok ở dưới để kết thúc."* `UI.inputbox` cannot do that: its buttons are
OK and Cancel, it shows nothing until it closes, and it has no list.

So D98's inputbox is **replaced**, one release old, and the difference is not
cosmetic. An inputbox tells you nothing until it is gone: a typo in the fourth
of six sizes is discovered afterwards, in a messagebox, with the other five
already saved and no way to see which. One at a time, every entry is confirmed
or refused **while the field still has the text in it** — and a refusal leaves
the text there, selected, so the fix is to type over it rather than to remember
what was wrong with it.

**Enter is Add, not OK.** Typing a size and pressing Enter must never be the
gesture that closes the window with the size unsaved.

**THE PAGE HOLDS NO MODEL OF ITS OWN.** Every callback returns the whole list
and the page re-renders from it, including on a refusal. Appending locally and
trusting the reply would show the user a size they do not have at exactly the
moment something went wrong — in the window built so that adding is confirmed.
Trip: returning a bare error instead of the list → 1 error.

A duplicate is `ok: true, duplicate: true` — **not** an error. The user asked
for it to be in the list and it is in the list; it is reported only so the page
can say so instead of looking like it did nothing. Trip: calling it an error →
1 failure.

**This is not the manager D85 withdrew.** It adds. It does not reorder, import,
export or rename, and `Del...` is still its own thing on the menu. A window that
does one job can be closed without wondering what it left half done.

**A context now travels with a dialog open.** L5 knows which dimension was
right-clicked and may not name L6, so `Actions.dialogs[:open]` — the hook
`App::Boot` injects — grew a second argument, and `Host.open(kind, context)`
hands it to the dialog. The axis is bookkeeping, since D96 applies a favourite
to whichever axis was right-clicked, but it must still be the axis the gesture
named. Anything unrecognised falls back to X rather than raising.

**A gate that only knew two of three kinds.** `test_every_callback_the_pages_call_is_registered`
was written as `callbacks(:favorites) | callbacks(:settings)`, so the new page's
callbacks were compared against a list that could not contain them. It now
folds over `Host::KINDS` — the fourth thing in this session that was enumerated
by hand where the enumeration already existed.

Trips: reply as a delta → 1 error; duplicate as an error → 1 failure; nonsense
context taken seriously → 1; the menu saving instead of opening → 1.

*Reversing it:* one line of comma-separated sizes, judged in a messagebox after
the fact.

---

**D100 — A handle an axis has no room to separate is not a second handle.**

Two screenshots, one question: why does ours look worse. Measured on the object
in them — a 848 x 1074 x 17 mm slab — before answering:

```
handles drawn        : 26      axis extents on screen : X 334  Y 423  Z 6.3 LP
displaced            : 26      nearest neighbour      : 3.2 LP, for all 26
leaders drawn        : 26      two handles need       : 11 LP
```

**That is the whole difference.** Not colour, not font, not stroke weight. The
top and bottom of a 17 mm slab are 6 LP apart on screen and two handles need 11
to read as two — so `separate!` shoved all twenty-six apart and every one of
them acquired a leader. Twenty-six controls poured into nine places, and the
space to fit them taken out of the drawing.

The rule is D94's, applied to what the CAMERA allows rather than to what the
geometry means: *show a handle when it does something no other handle does.* A
handle whose place on screen is already taken is not a choice, it is a stack.

**Flatness is measured, per frame**, as the distance between an axis's two
projected face centres — the object's thickness in the pixels the user has —
against `HANDLE_MIN_GAP`, the same constant the relaxation pushes to. The
threshold is not a taste; it is the width of a handle. Measured either side of
it: 17 mm slab → Z spans 6.3 LP → **9 handles, nothing fanned, no leaders**. The
same slab at 100 mm → Z spans 37 LP → **26 handles, nothing fanned**.

Handles that differ only along a flat axis collapse to one, and the survivor is
the most capable — corner over edge over face, ties on lowest index, so the
choice is stable frame to frame. On a flat slab that is 4 corners, 4 edge
midpoints and 1 centre: exactly the nine places the screen has.

**What it costs, stated rather than discovered:** on a flat slab you can no
longer choose WHICH end stays fixed while dragging the thickness. The centre
keeps a face handle — the one control that drives the flat axis — so nothing
becomes impossible; the anchor is simply always the far side. Gated, because
losing that handle would make a thin object permanently thin.

**`separate!` is NOT dead.** There is a band just above the threshold — a 1.2"
slab projects Z to 11.3 LP — where the collapse keeps all twenty-six and a face
centre still lands inside the corner beside it. Twenty-four handles fan there.
Every test in the suite about fanning, leaders, the leash and D91's adaptive
shaft offset moved onto that fixture, because the 0.02" sliver they used no
longer fans at all — it collapses.

**Two things the tests learned about themselves.** `tc_handles` was built on the
plain `FakeView`, whose projection drops Z entirely — a perfectly legitimate
camera, and one where the correct answer is now nine handles rather than
twenty-six. It is axonometric by default now, and a test that wants the flat
camera asks for it. And `test_the_baseline_is_captured_before_the_first_drag`
grabbed `c7` after a drag that leaves the box 22 x 9 x 4 pixels — at which size
two axes are flat and `c7` correctly no longer exists. Its fixture is bigger
now; the tool was right and the test was reaching for something that should not
be there.

Trips: no collapse → 4 failures; threshold dropped to 1 LP → 3; keeping the
least capable handle of a place → 3; an unprojectable axis counted as flat → 1.

*Reversing it:* nine places, twenty-six squares, and the twenty-six leaders it
takes to explain where they really are.

---

**D101 — The toolbar is deleted.**

Ten buttons, and every one of them was somewhere else already:

| button | still reachable from |
|---|---|
| Scale | the menu, the right-click menu on a selection, and the native Scale button itself (D74) |
| Free / X / Y / Z / Uniform | the menu and the right-click menu |
| Snap, Show dimensions | the menu and the right-click menu |
| Scale to parent, Reset | the menu and the right-click menu |

A surface that is the only route to something is a feature. A surface that
duplicates two others is a row of pictures the user has to learn, floating over
their model, and SketchUp gives us no way to make it appear only when it is
relevant.

**Deleted, not emptied.** `app/toolbar.rb` is gone, `Actions::TOOLBAR` is gone,
and `surfaces` now has two entries. An empty `TOOLBAR = live([])` left behind
would have been a surface the code still believed in — and `test_every_surface_names_only_real_actions`
would have gone on cheerfully validating a list nobody draws.

`App::Commands` still builds `UI::Command` objects with icons, because the menu
is built from commands, so the icon artwork and `rake icons:verify` stay exactly
as they were. `test_every_toolbar_action_has_an_icon` was rewritten to sweep the
whole registry rather than the ten ids that used to be on the bar — a wider net
than it had before.

Asserted as an ABSENCE, at the level that matters. Not "the file is gone", which
a `defined?` would say while a reinstated call site sat right beside it, but two
gates: nothing in the extension can build a toolbar surface, and the toolbars
that existed AT BOOT contain none of ours — checked against the boot-time
snapshot, because that is the moment the button would have appeared and no later
state can tell you whether it did.

Trips: the `TOOLBAR` surface reinstated → 1 failure; `Boot` building a toolbar
directly, bypassing the deleted module entirely → 1 failure.

*Reversing it:* `git show` the file, put `app/toolbar` back in three lists and
one `guard` call.

---

**D102 — The snap ruler is deleted. Snapping is not.**

*"xóa các vạch scale này đi, xóa hoàn toàn."* The comb of ticks along every
dimension line, gone — and gone all the way back, not hidden behind a flag:

| deleted | kept |
|---|---|
| `Render::Parts::SnapTicks` (the file) | `Model::Snapping.snap` / `.apply` |
| `Model::Snapping.ticks`, `.tick_table` | `.increment`, `.enabled?`, `.describe` |
| `Session#snap_ticks` and its epoch memo | the *Snap to increments* toggle |
| `Layout::Input#snap_ticks`, `Layout#snap_segments` | the drag that lands on the grid |
| `Metrics::SNAP_TICK_W / _MINOR / _MAJOR` | |
| `MIN_TICK_SPACING_PX`, `TICK_CAP` | |
| HUD layer 70 | |

**The ruler and the snapping were one module on purpose** — a tick drawn at
1200 mm that the drag then snapped to 1199.9 mm would be worse than no tick at
all, so one owner held both. That reason retires with the ruler: the two halves
cannot disagree when there is one half left.

Layer 70 joins 80 as a deliberate gap. The z numbers are shared with the hit
registry, and renumbering a published order to close a hole is how two lists
quietly stop agreeing (D43).

Asserted as an absence at the level that matters — not "the file is gone", but
that no part of the extension can produce a tick position, a segment to draw one
with, or a constant to size one by. Plus the user-visible claim, painted:
**turning snapping on changes nothing on screen**, compared draw call for draw
call with it off.

**A gate that caught the wrong thing.** My first painted-frame gate assumed "a
big GL_LINES batch is a ruler" and failed on 234 points — which turned out to be
the dimension text's own halo pass, glyph outlines, nothing to do with snapping.
A shape heuristic guesses; a difference cannot. The gate compares two frames
instead, and what the batches contain stopped mattering.

Trips: a ruler reinstated in the HUD → 4 failures, from four different tests
that were each counting something else.

*Reversing it:* a grey comb under every measurement, drawn at a granularity the
user did not ask to see and cannot read at any zoom that fits the object.

---

**D103 — Reload in place, without restarting SketchUp.**

`HtuScalePlusPlus.reload!`, and *Extensions ▸ HTU Scale++ ▸ Reload (developer)*.
It pops the tool, runs `shutdown`, `load`s all 60-odd files, drops every memo,
rewires the injected hooks and rebinds the active model.

**`load`, not `Sketchup.require`** — require remembers what it has seen and a
second call is a no-op, which is the exact opposite of the point. Gated by
replacing a method in memory and proving it is gone again afterwards: a count of
files reloaded would have been the same either way, and the trip that swapped
`load` for `require` produced 4 failures.

**The menu is defended twice, and the trip found out which one matters.**
Forcing `install_ui` to run again during a reload changed **nothing** — because
`App::Menus.install` and `ContextMenu.install` are each idempotent on their own
memo. So the rule is not "do not call install_ui"; it is that `forget_memos`
must never clear THOSE two memos. They do not record a cache, they record that
something was installed which SketchUp cannot uninstall. The gate now asserts
that directly, and clearing them gives 1 failure.

**`Actions.forget!` drops the dialog hook along with the registry**, and the
default hook returns `false` rather than raising — so a reload that did not
rewire would leave `Add...` opening nothing at all, silently. `wire_hooks` was
split out of `install_ui` for exactly that, because a reload must redo the seams
and must not redo the menu.

Menu items keep working across a reload because every one of them calls through
a CONSTANT — `Actions.invoke(id, session)` — resolved at click time. A block
holding a captured Action object would go on running the code you just replaced.

**It prints "already initialized constant", once per frozen constant, and that
is not silenced.** The only switch is `$VERBOSE`, and both `rake verify` and
`tc_syntax_27` reject a global variable anywhere in `src/` because a Warehouse
reviewer greps for exactly that. A developer convenience is not worth a rule
that exists to keep the extension shippable.

**Before any Warehouse submission**, `:reload` goes in `WITHDRAWN` — one line,
the same mechanism D85 used. Recorded here rather than in a release checklist
nobody reads.

Trips: `require` instead of `load` → 4 failures; hooks not rewired → 1; memos
kept → 1; the install memos cleared → 1.

*Reversing it:* restart SketchUp, reopen the model, reselect the object and
re-enter the state that showed the bug, once per edit.

---

**D104 - The other ruler: the reference ghosts go too.**

D102 deleted the snap ruler and reported the scale marks as gone. They were not.
The user dragged a handle and the graduations were still there, because there
were TWO rulers on the dimension shaft and I had only counted one: the snap
ticks, and the reference ghosts of feature #12 - a tick at every nearby object's
size, with a label on the ones that had room.

D75 had already made the ghosts appear only while the user was dragging or had a
dimension armed. That decision is why the defect survived a deletion aimed at
exactly this: the marks were invisible on every idle frame and on every
screenshot of one, and they came back at the only moment anyone was looking.

So `render/parts/reference_ghosts.rb` is deleted, with `Layout#ghosts`,
`Layout::Input#reference_values`, `Layout#aiming?`, the z-30 paint call, and
`Palette::HEX[:snap_tick]` - which had outlived the ruler it coloured by two
decisions, because a colour nothing asks for costs nothing and so nothing
notices it.

**`Model::ReferenceDims` STAYS, and so does the setting.** It has two consumers
left: the snap candidates, and the favourites dialog's Referenced list. The
measurement survives the marks. A drag still stops on a neighbour's size - the
feature is now felt rather than seen, which is the same shape D102 left snapping
in. `reference_dims_enabled`'s help text said "mark their sizes on the dimension
lines" and now says what it actually does.

`Layout::Input` lost a field, and that is the point rather than tidiness: the
comment at the top of that Struct says a field copied there before anything
reads it makes its Setting look consumed when it is not. Nothing read
`reference_values` any more. `Snapping` never did - it asks Session directly,
which is why deleting the renderer could not break the snap.

Trips. The painted gate: a drag-only extra batch put back into `Hud.paint`
-> 1 failure, and the diff is one `[1, 2]` appearing between an idle frame and a
dragging one, which is the defect's exact shape. The absence gate, tripped
twice because a single assertion firing first would have left the other
unproven: re-declaring `Parts::ReferenceGhosts` -> 1 failure, and putting
`:reference_values` back on `Input` -> 1 failure.

The painted gate compares an idle frame with a dragging frame as a LIST OF
BATCH SHAPES, not as a picture. Looking for "a batch of short parallel strokes"
is the heuristic that caught the dimension text's halo pass during D102 and
proved nothing. Its fixture builds a context with three siblings and asserts
`session.reference_values` is non-empty first - without that the gate would pass
on an extension that still drew every mark.

*Reversing it:* fifteen grey graduations and nine numbers along the shaft, at
the one moment the user is trying to read the number the shaft carries.

---

**D105 - Hovering a number says so.**

Reported against a video of the reference tool: hover a dimension and the number
gets a box around it while the grips step back. Ours did **nothing** - the
pointer crossed a label and not one pixel changed. `active` (armed for typing)
raised the LINE's alpha from 200 to 255 and left the number alone; hover was not
read by `Parts::Dimensions` at all. The only feedback was the dwell tooltip,
0.45 s later, near the cursor rather than on the thing being pointed at.

Two changes, and they are the two halves of one sentence - *this is what you are
pointing at*:

**The box.** A rectangle in the axis colour at 1.5 LP, drawn between the label
plate and the glyphs so it frames the number rather than crossing it. **It is
the hit quad, corner for corner**, not a frame sized to the ink. The target has
a floor (`DIM_HIT_MIN_W/H` = 30x18) so that a label reading `2'` stays clickable
at four pixels wide, and a box drawn around the ink would be smaller than the
region that answers - teaching the user to aim at a rectangle that is not the
one that works. One rectangle, one meaning. Tripping it against `box_quad_lp`
gives the ink box at 836..863 against a hit quad starting at 831.

**The number does not move.** No size change, no colour change, no plate
change - a label that redraws itself as you reach for it is a label you cannot
read while aiming at it, and any of those would also mean the hit region moved
under the cursor. Gated as three fields that must be identical hovered and not.

**And the handles mute.** New `:muted` state, grey fill `#C2C8D0`, same dark
outline. The pointer is on a number, so it is on none of the twenty-six squares,
and a green set claiming to be the target while the user reads a measurement is
the whole reason the reference's UI looked calmer in that clip.

MUTED IS EMPHASIS, NOT A MODE: every handle keeps its hit region, so going from
reading a number to grabbing a corner does not pass through a frame where
nothing responds. A DRAG BEATS IT - a handle being dragged does not go grey
because the pointer wandered over a label.

`Handles` decides this by reading `input.hover_id` and asking whether it starts
with `dim`, rather than being handed a flag from Layout. The ids are Layout's
own - `:dim0`, `:dim1`, `:dim2` against `c0`, `f01`, `e000` - and a flag would be
a second thing to keep in step with the registry, in the one place that already
decides what a handle looks like.

THE WIRE, again: `hover_id` is a registry id and `hovered` is a field on a
placement, joined by a single line in `Dimensions.build`. That is the fifth
time this shape has appeared (D91, D93, D95, D96, D99) and it is gated on its
own, because neither side's unit test can see it. Trip: assigning `false` there
-> 2 failures.

Trips: the wire -> 2; the box drawn on the ink -> 1; muting removed -> 2.

*Reversing it:* a number that can be clicked and typed into, with nothing on
screen that says so until a tooltip appears half a second later somewhere else.

---

**D106 - Click-move-click, not just press-drag.**

Reported from using the reference tool: there you *click* a handle, RELEASE, then
just move the mouse and the object scales; a second click sets it. Ours demanded
the button be **held** the whole time - press, drag, release. Both are legitimate,
and the reference's is the one SketchUp's own Scale tool uses, so it is the one
muscle memory already knows. The gap is not cosmetic: a user who clicks a handle
the native way, lets go, and sees nothing move concludes the tool is broken.

Why the reference behaves that way at all: it rides on top of the **native** Scale
tool (overlay + observers + pushed tools), so it inherits SketchUp's own
click-release-move-click-release loop. We *replace* the tool (D74), so we own the
loop and had defined only the press-drag half of it.

**We now support BOTH, exactly as the native tool does.** A press that travels
past `CLICK_SLOP_LP` (4 LP) while the button is held is a drag and commits on
release; a press that does not travel is a click that ARMS the scale - the
operation stays open, the object follows the cursor with the button up, and the
next click commits. One open operation, one undo entry, either way.

WHERE THE DECISION LIVES. `Machine` stays coordinate-free: it cannot measure
travel, so it does not try. `on_up` commits only when handed `ctx[:moved]`;
`on_down` while `:dragging` is the confirming click and commits. The Tool - which
has the pixels - owns the measurement in `note_travel`, and the signal is LATCHED
travel, not net displacement: a drag that wanders out and returns to the start
point is still a drag (`test_returning_the_cursor_returns_the_size` releases at
the down point and must still commit), so comparing down-point to up-point would
have mistaken it for a click.

`:dragging` no longer means "the button is held" - it means "a scale is live",
reached either way. The state does not record which; only how it ends differs.

Trips: `on_up` committing without `:moved` -> the click-move-click test never
commits; `on_down` not committing while `:dragging` -> the second click grabs a
new handle instead of setting the scale; net-displacement instead of latched
travel -> `test_returning_the_cursor_returns_the_size` fails to commit.

*Reversing it:* back to hold-to-drag only, and every user who reaches for the
native click-move-click gesture watches a handle they clicked do nothing.

---

## Open

**O1 — Single target, or multi-selection?**
`docs/PLAN.md` §1 restricts v1 to exactly one Group or ComponentInstance; multi-selection
is refused with a status hint. The reference *does* support multi-select — its dialog
disables Apply above one object and shows *"No common dimensions"*, implying it computes a
shared size set.

The plan trims it because multi-target scaling needs a common world frame while the targets
may sit under different parents — precisely the frame-error class that D19 eliminates.

**Not decided** — but **no longer urgent since D74.** A multi-selection now falls
through to SketchUp's own Scale tool rather than being refused with a status line,
so the user is not stuck: they get the native behaviour they would have had
without us. The question is still whether to widen the solver, not whether the
case is handled.

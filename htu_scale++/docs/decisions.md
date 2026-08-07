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

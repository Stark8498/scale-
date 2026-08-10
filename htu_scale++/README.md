# HtuScalePlusPlus

An enhanced Scale tool for SketchUp 2023+. Dimensions drawn in the viewport that you can
click and type into, and control handles that stay separable on thin objects.

- **Module** `HtuScalePlusPlus` · **Folder** `htu_scale++` · **Version** 0.1.0 (pre-alpha — runnable, never yet run inside SketchUp)
- **Hosts** SketchUp 2023–2026, Windows + macOS
| Document | Read it for |
|---|---|
| [`docs/PLAN.md`](docs/PLAN.md) | The authoritative **design** — 14 sections, every interface contract, the load-bearing code, build order, verification tiers, ranked risk register |
| [`docs/decisions.md`](docs/decisions.md) | The **why** — 53 decisions with rationale and what breaks if reversed, plus the one open question |
| [`TRANSFER.md`](TRANSFER.md) | Moving both projects to another machine: manifest with checksums, setup, and the verification sequence (two steps are *supposed* to fail) |

When this README and `docs/PLAN.md` disagree, the plan wins on design and `decisions.md`
wins on rationale.

---

## Relationship to Curic Scale++, and the line we do not cross

HtuScalePlusPlus reimplements the *capabilities* and *interaction design* of Curic Scale++, a
commercial extension whose Ruby source is RubyEncoder-encrypted and therefore unavailable.
The analysis that informed this project lives in the sibling folder:
[`../curic_scale++/HANDOFF.md`](../curic_scale++/HANDOFF.md) and
[`../curic_scale++/UI-UX-SPEC.md`](../curic_scale++/UI-UX-SPEC.md).

Functionality and interaction patterns are reimplemented freely — displaced handles,
axis-coloured dimensions, halo strokes and pill toolbars are ideas, and the red/green/blue
axis convention belongs to SketchUp, not to any extension. Three things are **not** reused:

| Not reused | Why |
|---|---|
| Their icon artwork | Protected expression. All artwork here is original. |
| Their `ui/` HTML/CSS/JS | Protected expression. Written fresh, and on a different stack — vanilla ES2017, not their EOL Vue 2.5.21 + Element UI 2.11.1. |
| Their bundled `SF Pro Rounded` font | Apple's licence, embedded verbatim in their own font JSON, states: *"You may not embed the Apple Font in any software programs or other products."* HtuScalePlusPlus uses **Nunito** (SIL OFL 1.1), which explicitly permits embedding a subsetted derivative in commercial software. |

`rake rbz:verify` enforces the third one mechanically: it fails the build if any `.ttf`
or `.otf` reaches the archive, because the OFL covers shipping an outline *derivative*,
not the font binary.

---

## Requirements

| Tool | Version | Needed for | Present on this machine? |
|---|---|---|---|
| **Ruby** | **3.2.x** preferred | `rake`, `rubocop`, all Tier 1 tests | ⚠️ **2.7.6 installed** — see below |
| **SketchUp** | 2023+ | running the extension at all; Tier 2 tests | ❌ **not installed** |
| Node.js | 18+ | build-time glyph pipeline only, never shipped | ✅ installed |
| git | any | CI | ✅ binary present, **repo not initialised** |

### What the installed Ruby 2.7 can and cannot do

It runs **everything Tier 1 needs**: `rake verify` and `rake test` use only stdlib
(minitest ships with Ruby), so no bundler and no network are involved. And because 2.7 is
the *syntax floor*, `tc_syntax_27` compiling every file here is a stronger proof than the
same test on 3.2 — it is the real SU2023 parser.

It cannot run **RuboCop**: `bundle install` fails building the native `json` gem, because
this is the plain RubyInstaller2 package with no DevKit. That is not worth fixing locally —
`rake lint` runs in CI on 3.2, where `json` is a default gem. Install Ruby 3.2 alongside if
you want the Warehouse acceptance gate on your own machine before pushing.

### Why Ruby 3.2 specifically

SketchUp 2023 ships Ruby 2.7; SketchUp 2024/2025/2026 ship Ruby 3.2. Installing 3.2 means
Tier 1 runs on the exact runtime of three of the four target hosts.

Do **not** install 2.7 as your primary Ruby — it has been EOL since March 2023 and modern
gems increasingly drop it. Do not install 3.3/3.4 either: they are newer than anything
SketchUp ships, so you would be testing on a runtime no user has.

**One Ruby is enough.** Compatibility with 2.7 is proven without installing 2.7, because
RuboCop parses with the `parser` gem configured to `TargetRubyVersion: 2.7` rather than
with the host Ruby. Source that will not parse under 2.7 — an endless `def` being the
dangerous case — surfaces as a `Lint/Syntax` offence and fails the run.

> `docs/PLAN.md` §12.1 overstates this, claiming `TargetRubyVersion` "cannot catch" it
> because a SyntaxError is not a lint offence. Verify for yourself in 30 seconds after
> setup; if RuboCop does *not* flag it, add a Ruby 2.7 leg to CI (free via
> `ruby/setup-ruby`) rather than installing 2.7 locally:
>
> ```bash
> printf 'def f = 1\n' > src/htu_scale++/_probe.rb
> bundle exec rubocop src/htu_scale++/_probe.rb   # expect an offence
> rake verify                                     # expect the grep gate to fire too
> rm src/htu_scale++/_probe.rb
> ```

RubyInstaller2's plain **Ruby 3.2.x-x64** (~20 MB download, ~110 MB installed) is
sufficient — every gem here is pure Ruby. The Ruby+Devkit variant (~1.3 GB installed,
bundles MSYS2) is only worth it if you later add a gem needing native compilation.

---

## Setup

```bash
# Ruby 3.2 x64 — tick "Add Ruby executables to your PATH" during install
gem install bundler

cd htu_scale++
rake verify      # no gems needed
rake test        # no gems needed — Tier 1, 23 suites
bundle install   # only for `rake lint` and `rake rbz`
```

Both `verify` and `test` should be clean. `bundle install` is a separate, later step:
nothing about Tier 1 depends on it.

The glyph asset is already committed, so a clean checkout can be packaged without Node.
To regenerate it (see `tools/build_glyphs.js` for the three font-acquisition traps):

```bash
rake glyphs
```

---

## Current status

**M1 through M7 are complete and green. M8 is written but not run.** 764 tests /
32,107 assertions run on plain MRI in ~3.0 s, with no SketchUp and no gems. Every
feature in the brief is built, the 10 Tier 2 suites and the Tier 3 matrix are authored,
and `NOTICE.md` exists with a generated, gated inventory.

**M9 (D74) makes the Scale button ours.** Choosing SketchUp's own Scale tool — the
button, the **S** key, Tools ▸ Scale — activates this extension instead, so there are
not two scale tools that look alike and behave differently. It steps aside when the
selection is one the native tool can scale and we cannot: loose geometry, several
objects, a locked or empty group. Turning it off is one item on the Extensions menu.

What is left cannot be done from a desk: **run** the Tier 2 suites inside SketchUp,
**walk** the 20-cell Tier 3 matrix on real hardware, install one genuinely encrypted
build, and choose a `LICENSE` — there is none, and `NOTICE.md` says do not submit
without one.

**It scales things, and you can reach it.** Select a group, press **S**, and
you get the amber silhouette, 26 pixel-displaced handles with dotted leaders, and three
live dimension lines. Click a handle, move, and click again to set it — or hold and drag,
whichever your hand reaches for; both are the native Scale tool's own model (D106). The
object resizes about the right fixed point, in one undo entry, with Shift for uniform,
Ctrl for centre-origin and Alt to release the axis lock. Or click a dimension and type the length you want — one value, or
three separated by `;`. Escape aborts. An orbit mid-drag commits on our terms rather than
another extension's.

M5 added the way in: a native toolbar, an Extensions submenu and a right-click menu, all
built from one action registry, plus length snapping, scale-to-parent and reset. The ten
toolbar icons are generated by `tools/build_icons.rb` and byte-verified on every CI run.

M6 made the text real. Dimension labels are Nunito Bold, tessellated from the committed
glyph asset and rotated along their own shaft, at two draw calls per label however long
the string. The plan's algorithm did not survive contact with the font — see D62 — and
the harness that caught it is the most load-bearing test in the project.

M7 connected it to the model and gave it two panels. Seven observers per model keep the
selection, the units, the active context and the style in step; a passive overlay keeps
the silhouette up while the tool is not active, so the HUD survives the orbit you use to
judge the scale you just applied. Nearby objects are measured and their sizes marked on
the dimension shafts — and snapped to, when one is nearer than the grid. Favourite
dimensions persist to a file, import and export as CSV, and apply through the same
Solver → Applier path a typed size takes, so Reset can undo them. The settings dialog's
form is generated from the schema, which is why the audit's pending list is now **empty**:
all nineteen keys have a consumer.

Still **not run inside SketchUp** — there is none on this machine — so everything below
is Tier 1 evidence, which is the majority of the correctness risk but none of the visual
risk. Installing it and judging how the drag FEELS (risk #6) is the next thing that needs
a real machine, alongside the screen-ruler check for risk #2. The glyph pipeline has been
rendered to PNG through its own output and read back, so the letterforms, the advances and
the rotation are confirmed; what a real machine still owes is how they look composited
over a model at 12 LP.

### Proven working

| Item | Evidence |
|---|---|
| **The multiplication side (risk #1)** | `tc_solver` asserts `t0 * S` reproduces hand-computed world corners for a rotated instance, that `S * t0` does not, and that the fixed point stays fixed under all three origin modes — rotated, mirrored and nested-under-scaled-parent fixtures |
| **The batching law** | `tc_layout` records at the view boundary: all 12 silhouette edges cost exactly 2 `draw2d` calls, both `GL_LINES`, halo pass first and thicker |
| **No NaN reaches `draw2d`** | `tc_layout` + `tc_prims`: edge-on views, zero-thickness panels, unprojectable corners, zero-length arrow directions — every drawn coordinate asserted finite |
| **Hit testing** | `tc_hit_regions`: topmost-z wins, ties break toward later insertion, disabled entries excluded from `hit` but visible to `hit_any`, quads winding-agnostic |
| **`getExtents` is never empty** | `tc_extents`: no target, empty model, deleted target, raising session, nil view, flat panel — and `camera.eye` is asserted absent |
| **Repaint throttling** | `tc_repaint`: discrete reasons never delayed, cursor moves coalesced inside 16 ms and flushed after |
| **A whole drag works (feature #1)** | `tc_gesture` drives the real Tool through the real Machine, Solver and Applier: press, move, release resizes the object in ONE undo entry; returning the cursor returns the size element-for-element; Escape aborts; an external undo does not try to abort twice; suspend commits on our own terms |
| **Handles stay separable (risk #5)** | `tc_handles`: every corner projecting onto one pixel still fans out, an edge-on view still separates, coincident pairs push apart deterministically instead of vibrating, and an unprojectable handle registers no hit region rather than one at the origin |
| **What is drawn is what is clickable** | `tc_handles`: the hit registry is filled from the same structs the painter reads, after relaxation, and every handle is hit at its drawn position |
| **Thin objects stay draggable (D21)** | `tc_gesture`: a 24 px drag on a 0.01" panel changes it by less than 3×, where the model-space formula would give 2400× |
| **A drag updates on every move (D46)** | `tc_machine`: three consecutive moves over the same handle each yield `drag_update` — the plan's own state machine returned early and would have moved the object only when the cursor crossed a widget boundary |
| **One event, one repaint (D50)** | `tc_gesture`: hover change, drag begin and drag update each cost exactly one `view.invalidate`, because `view.invalidate` has no HUD-only path |
| **Modifiers never persist (D52)** | `tc_gesture`: a whole drag with Shift and Ctrl held leaves `axis_lock` and `origin_mode` at their stored values |
| **A label is always drawable** | `tc_units`: typographic marks translit to ASCII, the approximate prefix is stripped, and anything the 86-glyph subset cannot draw becomes a VISIBLE marker — never a silent drop, because `150 mm` shown as `150 m` is wrong data presented as correct |
| **The tessellator draws what the contours say (risk #4)** | `tc_tess`, two oracles that share no code with it: exact area over the 266 of 602 glyph-by-bucket combinations whose contours do not self-cross, and 20k interior points against a winding-number test for all of them. Every counter in the subset is checked by name |
| **Ear clipping would not have worked** | The same harness is what proved it. Nunito Bold's `e` is one self-crossing contour and ear clipping bailed with a fifth of the letter missing; 47 of the 86 characters self-overlap. The scanline replacement (D62) has no failure mode to harness against |
| **A label costs two draw calls** | `tc_glyph_cache`: one batched halo stroke and one batched fill, whether the string is `1` or 25 characters. Rotating it costs no extra geometry at all — the cache is in em space and a triangulation is affine-invariant |
| **Text degrades in three independent stages** | `tc_glyph_cache`: a tessellator raise costs ONE glyph its fill and it is outlined instead; a fault the cache cannot contain drops the session to the host font, once, not sixty times a second; a missing asset was never a fault |
| **A burst of observer events is ONE refresh** | `tc_observers`: the native Select tool fires bulk-change plus added plus removed for a single click; all of it coalesces into one zero-delay timer, and no callback does the work itself |
| **Our own drag is never interrupted** | `tc_observers`: a transaction commit mid-gesture does not re-resolve the target — and because `Applier` clears its marker BEFORE `commit_operation`, the post-commit snapshot still lands |
| **The observer follows the user into a group** | `tc_observers`: `model.entities` goes deaf the moment a group is opened, so the Entities observer is rebound to `active_entities` on every `onActivePathChanged` — unconditionally, because a reattach that early-returned would leave us silently dead after File ▸ New on Windows |
| **The Overlays checkbox belongs to the user** | `tc_overlay`: a fresh add is seeded from our stored default and an existing overlay is NEVER re-enabled; there is no callback for that checkbox, so we sample it at the moments we are guaranteed to run |
| **Exactly one drawer per frame** | `tc_overlay`: the overlay stands down while the tool is active, keeps drawing through a suspend, and paints the silhouette only — handles you cannot grab are furniture |
| **Only JSON crosses to the dialogs** | `tc_dialogs`: Symbols become Strings, Structs become Hashes, a non-finite Float becomes null rather than making `JSON.generate` raise inside a callback and hanging the page forever |
| **A reply cannot reach the wrong caller** | `tc_dialogs`: every call carries a request id and Ruby echoes it back. Correlating by callback name — which is what the plan specified — hands two clicks on one button each other's replies |
| **The reference scan cannot run away** | `tc_reference_dims`: 200 rows AND a 100 ms budget, both enforced, because a cap on the output cannot protect a context with five thousand siblings |
| **A favourite is undoable** | `tc_favorites`: applying one goes through Solver and Applier like a typed size, so it leaves the same baseline behind and Reset puts it back |
| **A corrupt favourites file is repaired, not fatal** | `tc_favorites`: duplicate ids are renumbered on read (otherwise delete-by-id removes two rows), and unreadable entries are dropped while the good ones load |
| **A comma decimal is refused, not guessed** | `tc_favorites`: `900,1200,5` has no unambiguous reading, and guessing wrong produces a door that is a metre out — so it is `bad_length`, reported with its line number |
| **The settings form cannot forget a key** | `tc_dialogs`: it is generated from `Settings.defs`, and the test asserts every visible key is offered. A hand-written form is the one place the audit cannot look |
| **The glyph asset is reproducible** | `rake glyphs:verify` rebuilds it from the pinned TTF and compares SHA-256: `3167e22301e6…` |
| **Typed entry means the right thing** | `tc_vcb`: a length with a dimension armed, a FACTOR mid-drag; the factor is measured against the pre-drag size and ABORTS the drag, so the user gets one undo entry rather than "roughly this" then "no, exactly that" |
| **Every command surface agrees** | `tc_actions`: one registry feeds the toolbar, the Extensions menu and the right-click menu; radio groups have exactly one member checked; a raising predicate greys out instead of escaping into SketchUp's menu code |
| **A command outlives its model** | `tc_actions`: the session is resolved at CLICK time, not build time — SketchUp keeps the toolbar across File ▸ New |
| **Nothing installs twice** | `tc_boot`: one submenu, one toolbar with exactly one `restore`, one context-menu handler — none of which SketchUp lets you remove afterwards |
| **The snap grid is one owner** | `tc_snapping`: the `0.0` sentinel resolves from the model's units; ticks are the same numbers the drag snaps to; a grid closer than 4 LP is dropped rather than drawn as a smear |
| **Scale-to-parent never reads `instance.bounds`** | `tc_snapping`: `stretch`/`fit`/`fill` × 5 axis subsets against the parent's definition bounds, with the child's existing scale divided out; top-level objects refused with a sentence |
| **The icons are reproducible** | `rake icons:verify` + `tc_icons`: 40 files rebuilt and byte-compared, PNG headers and PDF media boxes checked, and the generator's list held equal to the action registry's |
| **Baseline capture point (risk #10)** | `tc_applier`: scale twice, Reset once, transformation is element-wise the pre-first-drag matrix |
| One undo entry per gesture | `tc_applier`: one committed operation per gesture, `in_gesture?` already false when `commit_operation` fires |
| Pixel units on both hypotheses | `tc_px`: all eight conversions × SU2023/24/25/26 × scale 1.0/1.25/1.5/2.0; `device` ≠ `out_len` on SU2025+@2× |
| Settings type stability | `tc_settings`: every key returns the same type cold, warm and after a cache drop; only wire-safe types reach `write_default` |
| Acyclic dependency graph | `tc_layering` parses every file with Ripper and fails on a load-time reference to an equal-or-higher layer |
| Ruby 2.7 compatibility | `tc_syntax_27` compiles every file **on Ruby 2.7 itself** (this machine runs 2.7.6) plus pattern gates for 3.x-only syntax |
| Schema ↔ consumer coupling | `tc_settings_audit`: 19 keys, every one wired — the pending list is empty and shrink-only |
| Glyph pipeline, end to end | Nunito **Bold** → 86 glyphs, 2584 commands, 49.5 KB |
| Wrong-weight guard | Negative-tested: the variable font is refused with `usWeightClass=200`, exit 1 |
| Degenerate-segment stripping | 3363 → 2584 commands (−17%), so the runtime tessellator never sees zero-length segments |
| TrueType is quadratic-only | `C: 0` across all 86 glyphs — the Ruby flattener only needs `Q` |

### Shipped so far

**M1** `errors` · `platform` · `px` (extended) · `metrics` · `palette` (extended) ·
`signal` · `log` · `guard` · `json_store` · `settings` + `settings_schema` · `main`
**M2** `geo/vec2` · `geo/oriented_box` · `model/{baseline,target,target_resolver,solver,applier}`
**M3** `ui2d/hit_regions` · `render/{prims,canvas,projector,perf,repaint,extents,layout,hud}` ·
`render/parts/silhouette` · `interact/scale_tool` · `app/session`
**M4** `units` · `render/text/{length_format,font,renderer}` ·
`render/parts/{handles,dimensions}` · `interact/{modifiers,cursors,machine,gesture}` ·
full `interact/scale_tool`
**M5** `model/{snapping,parent_fit}` · `render/icons` ·
`render/parts/{snap_ticks,tooltip}` · `interact/{vcb,actions,context_menu}` ·
`app/{commands,toolbar,menus}` · `tools/build_icons.rb` + 40 generated files
(`snap_ticks` deleted D102, `toolbar` D101 — this list is what each milestone
built, not what ships)
**M6** `render/text/{flatten,tess,cache}` · the tessellated branch of `render/text/renderer`
**M7** `model/{reference_dims,favorites,favorites_csv}` ·
`render/parts/reference_ghosts` (deleted D104) ·
`interact/{overlay_installer,scale_overlay}` · `dialogs/{host,settings_dialog,favorites_dialog}` ·
`app/{observers,model_binding,boot}` · `assets/html/*`
**Tier 1** `test/support/{su_stub,fake_view}` + 35 suites
**Build** `rake test`, `rake icons`, `rake icons:verify`, `rake docs:settings`, and CI

### Written, not run

**M8 — release.** Authored: the 10 Tier 2 suites in `test/testup/`, the 20-cell Tier 3
matrix in `docs/qa/manual-checklist.md`, `NOTICE.md` (inventory generated by
`rake notice`, staleness caught by `rake verify`), and the `notice` / `dev:install` /
`version:set` tasks §12.1 called for.

Not done, and not doable here: **running** any of it. Plus one install of an actually
encrypted build, a `LICENSE` decision, and the Warehouse submission. See `docs/PLAN.md`
§10 and §11.

```bash
rake verify    # gates: syntax, endless def, globals, pick egress, instance.bounds
rake test      # Tier 1, ~0.50 s, needs no gems
```

---

## What each tier can and cannot prove

This is the part worth internalising before writing more code. The constraint is not
"can it be built" — all 18 features are designed and buildable. The constraint is
**where each part can be verified.**

| Tier | Runs on | Covers | Blocked by |
|---|---|---|---|
| **1** | plain MRI, no SketchUp | solver (3 origin modes × 4 axis locks × rotated/mirrored/nested), oriented box, zero-scale clamp, snapping, parent fit, length formatting, Bezier flattening + tessellation, hit regions, layout via a recording canvas, gesture state machine, CSV, settings coercion, `Px` | ✅ **running** — 35 suites, 764 tests, 32,107 assertions |
| **2** | TestUp-2, inside real SketchUp | **what SketchUp calls its own Scale tool** (D74 — Tier 1 cannot check it), pixel units at 200 %, tool lifecycle, overlay install across File ▸ New, one undo entry per gesture, nested targets, draw smoke on degenerate geometry, `Length#to_s` across 4 units × 4 formats × 6 precisions, settings on the real registry/plist, dialog bridge | ✍️ **10 suites written, 0 runs** — no SketchUp installed |
| **3** | a human, on real hardware | whether anything *looks* right — handle offsets against a screen ruler, text blur, halo legibility, cursor-follow stutter, drag feel on a 0.01″ panel versus a 1000″ box, mixed-DPI dragging | needs Windows **and macOS** × 100/125/150/200 % scaling |

Tier 1 is roughly **65 % of the code** and contains the heaviest correctness risk — the
plan's risk #1 (wrong multiplication side / wrong fixed point) is ~40 lines of test and
needs no SketchUp at all. It is also currently the cheapest thing to unblock.

Tier 2 cannot read pixels, measure a drawn offset, judge blur, verify a halo is legible,
test HiDPI physical size, exercise a real mouse drag, or open a second monitor. There is
no headless or mocked SketchUp test framework in existence, so full automated coverage is
not achievable at any budget — Tier 3 is irreducible.

### Five unknowns only hardware can settle

| Unknown | Cost of guessing wrong |
|---|---|
| Does `line_width` follow the SU2025 unit change? | Strokes render half-width on Retina. Flagged `VERIFY ON HARDWARE` in `px.rb`; exactly one method changes. |
| Is `view.vpwidth`/`vpheight` in LP or physical px? | Pet toolbar clamps to a quarter of the window; tooltips land off-screen. |
| `draw2d` z-order alongside other vendors' overlays | Doubled haloes, doubled alpha, popping while orbiting. |
| CEF/Chromium capability on SU2023 | A JS syntax error is a blank dialog with **no Ruby-side signal at all**. |
| Overlay enabled-state across File ▸ New on Windows | The passive HUD silently stops, or the entities observer goes deaf. |

---

## Unblocking order

| # | Action | Cost | Unlocks |
|---|---|---|---|
| 1 | `git init` + push a remote | 2 min | CI — the workflow in `.github/workflows/ci.yml` is written but has never run |
| 2 | Install Ruby 3.2 alongside 2.7 | ~10 min | `rubocop`, i.e. the Warehouse acceptance gate, locally instead of only in CI |
| 3 | Install one SketchUp 2023+ | ~30 min | first real run, then Tier 2 |
| 4 | Windows + macOS × 4 DPI levels | irreducible | Tier 3 and the five unknowns above |

Tier 1 is no longer blocked by any of these — it runs today on the installed Ruby 2.7.
Writing code is blocked by none of them either.

---

## Open decision

`docs/PLAN.md` §1 restricts v1 to **exactly one** Group or ComponentInstance at a time;
multi-selection is refused with a status hint. The reference extension does support
multi-select — its dialog disables Apply above one object and shows *"No common
dimensions"*, implying it computes a shared size set.

The plan trims this because multi-target scaling needs a common world frame while the
targets may sit under different parents — which is precisely the blocker that DEF-space
right-multiplication (`t0 * S`) eliminates. Keeping to a single target is what makes the
whole frame-error class disappear.

**Not yet decided.** Ship single-target for v1 and widen later, or redesign the solver for
multi-select up front.

---

## Licence

The extension is © 2026 Trinh Van Phuc. Bundled third-party material and its licences are
listed in `NOTICE.md` (generated by `rake notice`): the Nunito subset under SIL OFL 1.1
(`src/htu_scale++/assets/glyphs/OFL.txt`) and the vendored `sketchup-bridge` under MIT.

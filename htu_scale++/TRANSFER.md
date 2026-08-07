# Moving both projects to another machine

Covers `htu_scale++` (this project) and its sibling `curic_scale++` (the reference bundle
plus the analysis that informed this design). Written 2026-08-04.

Total payload: **~7.7 MB** before excluding `node_modules`, ~3.8 MB after. This moves on a
USB stick, an email attachment, or a git push — nothing here is large or machine-bound.

---

## 1. What to copy

```
<destination>/
├─ curic_scale++/          3.4 MB, 160 files   — reference bundle + analysis
└─ htu_scale++/             ~400 KB             — this project
```

**Keep them as siblings under the same parent.** They cross-reference with relative `../`
links, which is the one structural dependency between them. The drive letter and the parent
folder do not matter — no code contains an absolute path (everything resolves via `__dir__`
/ `__FILE__` / `__dirname`). Absolute paths appear only in prose and usage examples inside
the Markdown, which are cosmetic.

### Do not copy

| Path | Why | How to restore |
|---|---|---|
| `htu_scale++/tools/node_modules/` | 3.9 MB, 75 files, regenerable | `cd tools && npm install` (pinned by `package-lock.json`) |
| `htu_scale++/build/` | Build output, does not exist yet | `rake rbz` |

There are **zero native binaries** in `node_modules` (`.node` count is 0), so copying it
would in fact work cross-platform — but regenerating from the lockfile is cleaner.

### Do copy, even though it looks like a build input

`htu_scale++/tools/fonts/Nunito-Bold.ttf` (125,440 bytes) is **committed on purpose**. It is
the pinned input that makes `rake glyphs:verify` meaningful: that task regenerates the glyph
asset and byte-compares it against the committed JSON, which proves nothing unless the input
font is byte-identical too. Reproducibility is verified — a fresh build produces
`3167e223…`, identical to the committed asset.

If it does go missing, `tools/fetch_font.ps1` (or `.sh`) re-acquires it and checks the
SHA-256. Do not download it by hand; see D14 in `docs/decisions.md` for the three traps.

---

## 2. Verify the copy arrived intact

Checksums live in **`SHA256SUMS.txt`** in standard `sha256sum` format, not in a table here —
a hand-maintained table in prose goes stale the moment any document is edited, which it
already did once while this file was being written.

On the destination machine:

```bash
cd htu_scale++
sha256sum -c SHA256SUMS.txt          # every line must say "OK"
```

On Windows without `sha256sum` (Git Bash provides it; plain PowerShell does not):

```powershell
Get-Content SHA256SUMS.txt | ForEach-Object {
    $h, $p = $_ -split '\s+\*?', 2
    $a = (Get-FileHash $p -Algorithm SHA256).Hash.ToLower()
    if ($a -eq $h) { "OK   $p" } else { "FAIL $p" }
}
```

To regenerate after editing anything: `rake transfer:sums`.

Two anchor values worth knowing by heart, because they are the ones that make the glyph
build reproducible rather than merely present:

| File | Bytes | SHA-256 |
|---|---|---|
| `tools/fonts/Nunito-Bold.ttf` | 125,440 | `c4ee3c72ba7b147e5386f71fe18f7c076016c947b8956a7affcd338101f9ddcd` |
| `src/htu_scale++/assets/glyphs/nunito-bold.json` | 50,657 | `3167e22301e6a8a22de7d92cd977afe492796e37c6635636fad4957d5d2e87e8` |

Both are also recorded in `src/htu_scale++/assets/glyphs/nunito-bold.meta.json`, which is
what `rake font:verify` and `rake glyphs:verify` read.

The `curic_scale++` folder holds 160 files; only three were authored by us
(`HANDOFF.md`, `UI-UX-SPEC.md`, `api_probe.rb`) and they are covered by the same
`SHA256SUMS.txt`. The other 157 are the untouched vendor bundle — do not edit any of them,
since every change invalidates its `.susig` signature.

---

## 3. Set up the new machine

Full reasoning for each version is in `README.md`; this is the short form.

```bash
# 1. Ruby 3.2.x x64 — the PLAIN RubyInstaller2 package is enough (~110 MB installed).
#    Tick "Add Ruby executables to your PATH". Skip `ridk install`.
#    Do NOT install 2.7 (EOL) or 3.3/3.4 (newer than any SketchUp ships).
ruby -v                      # expect 3.2.x
gem install bundler

# 2. Node 18+ — build-time only, for the glyph pipeline
node -v

# 3. Project gems
cd htu_scale++
bundle install

# 4. Node deps (only needed if you will regenerate the glyph asset)
cd tools && npm install && cd ..
```

Optional but recommended, and it unblocks CI — which is where the Ruby 2.7 syntax gate
lives:

```bash
cd htu_scale++ && git init && git add -A && git commit -m "Initial import"
```

`.gitignore` is already correct: it excludes `node_modules/` and `build/` while keeping the
pinned TTF and the generated glyph asset.

---

## 4. Verification sequence — run in this order

Expected outcomes matter as much as the commands. **Two of these are supposed to fail.**

| # | Command | Expected |
|---|---|---|
| 1 | `rake font:verify` | **PASS.** `OK (c4ee3c72ba7b…)` |
| 2 | `rake glyphs:verify` | **PASS.** Regenerates to a temp dir and byte-compares; needs `npm install` first |
| 3 | `rake manifest` | **PASS.** Lists 15 files that would enter the `.rbz` |
| 4 | `rake verify` | **FAILS — correctly.** Reports the missing `main.rb` and other M1 files. This is the gate working, not a broken checkout |
| 5 | `bundle exec rubocop --version` | ≥ 1.72, or `plugins:` in `.rubocop.yml` is silently ignored and lint checks nothing (D7) |
| 6 | `rake lint` | Probably clean on 4 Ruby files; the point is confirming the SketchUp cops actually loaded |
| 7 | The endless-`def` probe in `README.md` | Confirms or refutes D6, the one disputed claim in the design |
| 8 | `rake rbz` | **FAILS** until M1 exists, because it depends on `verify` |

Nothing here needs SketchUp. Steps 1–3 do not even need Ruby if you check them by hand.

---

## 5. Where work stopped, and what is next

### Done and proven

The glyph pipeline, end to end and reproducibly: Nunito Bold → 86 glyphs, 2584 commands,
49.5 KB, byte-identical on rebuild. Plus a negative-tested guard that refuses any font that
is not a Bold weight, and build-time stripping of opentype.js's degenerate segments (−17%
of commands).

**M1 through M7**, all green — every feature in the brief is built. **M8 is authored but
unrun**: the 10 Tier 2 suites, the Tier 3 matrix, `NOTICE.md`, and the three release
tasks. **M9 (D74)** then made SketchUp's Scale button open our tool instead of being a
second tool beside it. Ruby 2.7.6 turned up on the destination machine, which is the
SU2023 syntax floor, so Tier 1 runs — 35 suites, 764 tests, 32,107 assertions, ~3.0 s,
no gems and no network:

```bash
rake verify && rake test
```

The two risks that had to die before any pixel was drawn are dead:

* **Risk #1, the multiplication side.** `tc_solver` asserts `t0 * S` reproduces
  hand-computed world corners on a rotated instance, that `S * t0` does not, that the
  grabbed handle's opposite corner does not move in `opposite` mode and the centre does
  not move in `center` mode, and that all of it still holds mirrored and nested under a
  scaled parent.
* **Risk #10, the baseline capture point.** `tc_applier` scales twice, resets once, and
  asserts element-wise equality with the pre-first-drag matrix.

M3 added the render stack: the tool resolves a target from the selection and paints its
amber silhouette in exactly two batched `draw2d` calls, with the halo pass first.
`tc_layout` records at the view boundary, so the batching law, the pen memoisation and
the `Px` conversion are all asserted on the way out.

**M4 made it scale things.** Press a handle, move, release: one undo entry, the object
resized about the right fixed point. `tc_gesture` drives the real Tool through the real
Machine, Solver and Applier and asserts the whole loop — including that Escape aborts,
that an external undo does not try to abort a second time, that an orbit mid-drag commits
on our terms rather than another extension's, and that a drag returning to its start
point returns the object to its start size element-for-element.

Also M4: 26 pixel-displaced handles with dotted leaders that stay separable in Top view
and produce no NaN when a corner projects onto the centroid (risk #5); three axis
dimension lines with live labels; Shift/Ctrl/Alt overriding the axis lock and origin for
one drag without ever writing to the settings; and `Units.format` with the translit and
TOFU rules that make a length string safe to draw with an 86-glyph font.

**M5 gave it a way in.** A native toolbar, an Extensions submenu and a right-click menu,
all built from ONE action registry — which since D43 removed the pet toolbar are the only
route to axis lock, origin mode, reset and scale-to-parent. Plus feature #5 (click a
dimension, type a length, or type a factor mid-drag), #14 (snapping, with the `0.0`
sentinel resolving from the model's own units), #15 (scale to parent) and #16 (reset).

The ten toolbar icons are GENERATED: `tools/build_icons.rb` holds ten shape definitions
and emits SVG, PDF and 24/32 px PNG from one geometry pipeline — a scanline rasteriser
and a PNG encoder in pure stdlib, because forty hand-drawn files that must stay in step
is not a thing anyone does twice. `rake icons:verify` byte-compares a fresh build, the
same way `glyphs:verify` does for the font.

**M6 made the text real**, and it is the milestone where the plan was wrong. Dimension
labels are now Nunito Bold, tessellated from the committed asset and rotated along their
own shaft, at two batched draw calls per label however long the string.

The plan specified ear clipping with hole bridging (§5.5, "Decision, final"). It does not
work on this font. The area-conservation harness the plan itself mandated ran over every
glyph at every bucket and failed on `e`: Nunito Bold draws it as ONE contour that traces
the bowl, detours through the crossbar and comes back, crossing itself — and ear clipping
assumes a simple polygon. 47 of the 86 characters self-overlap. **D62** replaced the
algorithm with a scanline decomposition under the nonzero winding rule, which the plan had
ruled out for a reason that only applies to the GL pipeline, not to the tessellator. That
deleted hole bridging outright and left the subsystem with no failure mode: no ear test to
stall, no hole to bridge, no unbridgeable case to drop.

Read D61–D64 before touching `render/text/`. The short version: the harness is the point,
and it needed a second oracle (**D63**) because the area identity is only VALID for the
266 of 602 glyph-by-bucket combinations whose contours do not self-cross. For the rest, a
winding-number membership test over 20,000 interior points does the work — a dozen lines
that share no code with the tessellator, and the only oracle that could have caught `e`.

**M7 connected it to the model and gave it two panels.** `App::ModelBinding` owns six
observers per model and nothing else in the extension calls `add_observer`. No callback
does work: each appends a reason and schedules ONE zero-delay timer, because a single
click on the native Select tool fires bulk-change plus added plus removed, and observer
events raised inside a transaction are queued until commit — so we may be arbitrarily
deep inside somebody else's operation when one arrives.

Also M7: a passive `ScaleOverlay` so the silhouette survives the orbit you use to judge a
scale; `Model::ReferenceDims` measuring the siblings in the target's own context, marked
as ghost ticks on the dimension shafts and offered as snap candidates; `Model::Favorites`
with a JSON store, CSV import/export and an apply path that goes through Solver and
Applier so Reset can undo it; and two HtmlDialog pages.

**The plan was wrong about one thing here too.** §12.3 said to vendor
`Aerilius/sketchup-bridge`. That file is not in this repository and never was, and
shipping something we wrote under a third party's name and MIT notice is a licensing lie.
It is also unnecessary — §5.8 already restricts the wire to JSON, so the bridge's
marshalling half has nothing to do, and its promise half is thirty lines in `ps.js`. See
**D65**, which also records the correction that came with it: replies correlate by request
id, not by callback name, because two clicks on one button would otherwise be handed each
other's answers.

The settings form is GENERATED from `Settings.defs` (**D67**). Do not hand-write one: it
would be a nineteenth place a key can be forgotten and the one place
`tc_settings_audit` cannot look. That audit's pending list is now **empty** and should
stay that way — a new key arrives with the code that reads it, or it goes on the list
naming the milestone that will.

### Written but never executed

Everything in `src/` **inside SketchUp**. Tier 1 exercises the maths, the load chain and
the draw path against a harness (`test/support/{su_stub,fake_view}.rb`), which cannot
prove anything about how the real API behaves — that is Tier 2's job and it needs
SketchUp installed.

### Next action — and the first one that needs hardware

**Install it and use it.** With M5's toolbar and M6's real text, the first hardware
session is a session of USE, not a measurement: select a group, hit the button, grab a
handle, drag, then click a dimension and type. Three things no test can answer — risk #6,
whether a 0.01" panel, a 1" cube and a 1000" box give the same pixels-per-doubling;
whether 34 LP of handle offset reads as deliberate or as clutter; and whether a 12 LP
label stays legible composited over a model. The glyph output has been rendered to PNG
through its own vertex stream and read back, so the letterforms, advances and rotation
are confirmed — what is left is how they sit on a real viewport.

In the same session, settle **risk #2**: draw a 100 LP square and photograph it against a
screen ruler at 100 % and 200 % on SU2024 and SU2026, and print `vpwidth` next to
`UI.scale_factor`. Half a day, once, and it closes two of the five hardware unknowns —
each isolated to a single method in `px.rb`.

Then **M8** from `docs/PLAN.md` §10 and §11. It is **written**; what remains is
**running** it, and all of that needs hardware:

* **Tier 2**, ten TestUp suites in `test/testup/`, written and unrun. They are the only
  way to check what Tier 1 structurally cannot: that `Length#to_s` formats the way we
  assume across four unit modes, that `draw2d` composites where we think, that the Overlay
  really must be added before `enabled=` is legal. Note **D72** — three dialog checks are
  *probes* rather than tests, because a TestUp method holds the main thread that HtmlDialog
  callbacks need, so a "wait for the answer" test can never pass.
* **Tier 3**, the 20-cell matrix in `docs/qa/manual-checklist.md` — including both dialogs
  on SU2023 and SU2026, which is the only real test of the ES2017 ceiling. Cells marked ●
  are the minimum shippable set.
* `rake rbz` and `rbz:verify` on Windows, one install of an actually encrypted build, then
  the Warehouse submission — **not** pre-encrypted through the Signature Portal.

`NOTICE.md` now exists; its inventory is generated by `rake notice` and `rake verify`
fails if it has drifted (**D73**).

### Two decisions still open

**1. Which licence?** There is no `LICENSE` file. This is not an oversight to be filled in
with a default — the choice between permissive open source and proprietary-through-the-
Warehouse changes what `NOTICE.md` has to say, and the OFL text must travel with the glyph
asset either way. **`NOTICE.md` says: do not submit without one.**

**2. Single target, or multi-selection?** See O1 in `docs/decisions.md`. The plan restricts
v1 to one Group/ComponentInstance; the reference supports multi-select. The solver, the
gesture, the VCB, the favourites and the dialogs are all written for one target, and each
would need its own answer to "apply to which one?". `rake verify`'s retired-claims list
already carries `multi-select`, so the store listing cannot promise it by accident.

**No longer urgent since D74.** A multi-selection now falls through to SketchUp's own
Scale tool instead of being refused, so the user is not stuck — they get the behaviour
they would have had without us installed. The open question is whether to widen the
solver, not whether the case is handled.

### Five things only real hardware can settle

Listed with consequences in `README.md`: whether `line_width` follows the SU2025 unit
change (flagged `VERIFY ON HARDWARE` inside `px.rb`), the unit of `view.vpwidth/vpheight`,
`draw2d` z-order alongside other vendors' overlays, CEF capability on SU2023, and Overlay
enabled-state across File ▸ New on Windows.

---

## 6. Document map

| Document | Read it for |
|---|---|
| `htu_scale++/README.md` | **Start here.** What the project is, requirements, setup, status, what each verification tier can and cannot prove |
| `htu_scale++/docs/PLAN.md` | The authoritative design. 14 sections: file tree, an acyclic 8-layer dependency map, interface contracts at every boundary, code for the load-bearing pieces, build order M1–M8, three verification tiers, ranked risk register |
| `htu_scale++/docs/decisions.md` | **The why.** 74 decisions with rationale and what breaks if reversed, plus the one open question |
| `htu_scale++/TRANSFER.md` | This file |
| `curic_scale++/HANDOFF.md` | Analysis of the reference bundle: load chain, module map, its readable UI layer, its full feature catalogue, packaging, traps |
| `curic_scale++/UI-UX-SPEC.md` | UI/UX reconstruction spec: exact palette hexes recovered from their plaintext `icon.svg`, the two-pass halo technique, dimension overlay, control handles, pet toolbar, typography |
| `curic_scale++/api_probe.rb` | Runtime API-surface dump, to run in SketchUp's Ruby Console if the reference's internals ever need enumerating |

Precedence when documents disagree: `PLAN.md` wins on *design*, `decisions.md` wins on
*rationale*, and both override anything in `README.md` or here.

A superseded pre-synthesis draft may exist at
`~/.claude/plans/t-o-1-folder-scale-dreamy-turtle.md` on the origin machine. It is marked
SUPERSEDED and is not needed — nothing in it is absent from the four documents above.

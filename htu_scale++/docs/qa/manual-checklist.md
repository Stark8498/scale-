# Tier 3 — manual QA checklist

**Version under test:** `________`  **Build SHA:** `________`  **Date:** `________`

This is the tier that signs the release off. Tier 1 (752 tests, plain MRI) proves
the maths, the structure and the contracts. Tier 2 (10 TestUp suites) proves the
API assumptions. **Neither can see anything.** They cannot read pixels, measure a
drawn offset, judge blur, tell a legible halo from an illegible one, feel a drag,
or open a second monitor.

Everything below needs a human, and most of it needs specific hardware.

> **Do not sign off a row you did not run.** An unrun row is not a pass, and
> "it worked on my machine" is the failure distribution risk #2 describes: the
> bug is invisible on the newest version and reproduces only on the two oldest.

---

## 0. Before you start

| | Step |
|---|---|
| ☐ | `rake release` is green on the machine you built from (`verify` + `lint` + `rbz` + `rbz:verify`) |
| ☐ | Tier 2 has been run **on this host version** and its results pasted into §6 |
| ☐ | You are testing an **installed `.rbz`**, not a `dev:install` symlink — except where a row says otherwise |
| ☐ | The Ruby Console is open before SketchUp loads extensions (so load-time output is visible) |

---

## 1. The matrix

Every cell is one run of §2. **20 cells is the full matrix**; the minimum
shippable set is marked ●.

| | 100 % | 125 % | 150 % | 200 % |
|---|---|---|---|---|
| **SU2023 · Windows** | ● ☐ | ☐ | ☐ | ● ☐ |
| **SU2024 · Windows** | ☐ | ☐ | ● ☐ | ● ☐ |
| **SU2025 · Windows** | ☐ | ● ☐ | ☐ | ☐ |
| **SU2026 · Windows** | ● ☐ | ☐ | ☐ | ● ☐ |
| **SU2023 · macOS** | ● ☐ | — | — | ● ☐ (Retina) |
| **SU2026 · macOS** | ● ☐ | — | — | ● ☐ (Retina) |

**Why these:** the pixel-unit convention changes at **SU2025** (`Px::NATIVE_LOGICAL`),
so 2024 and 2025 must both be covered on a scaled display or the flip is untested.
SU2023 is the CEF floor and the Overlay floor. macOS is where a backslash in a
path and a `\r\n` in a CSV show up.

### 1b. The two-monitor drag — run once, on Windows

`Px.scale` is **deliberately not memoised** because the window can move to a
monitor with a different scale factor and SketchUp never tells us.

| | Step | Pass |
|---|---|---|
| ☐ | Set monitor A to 100 %, monitor B to 200 % | |
| ☐ | Start the tool on A, drag a handle, and **drag the SketchUp window** to B mid-gesture | |
| ☐ | Handle offsets stay ~34 LP on both screens; the drag does not jump | ☐ |
| ☐ | Release, then scale again on B — the gain feels the same as it did on A | ☐ |

---

## 2. Per-cell steps

Run all seven. Record failures with the cell name.

### 2.0 The Scale button — D74, do this first

Everything below is reached through it. If the takeover is broken, the rest of
this cell tests a tool nobody can open the normal way.

| | Check | Pass |
|---|---|---|
| ☐ | Select one group. Press **S** → **our** tool opens (dimensions and handles appear) | ☐ |
| ☐ | The native **Scale toolbar button** → same | ☐ |
| ☐ | **Tools ▸ Scale** from the menu → same | ☐ |
| ☐ | Extensions ▸ HTU Scale++ ▸ **Scale button opens HTU Scale++**, untick it, press **S** → SketchUp's own tool | ☐ |
| ☐ | Tick it back on → **S** opens ours again, and it survives a SketchUp restart | ☐ |
| ☐ | Settings ▸ Handles ▸ `handle_set` = **faces** → exactly **six** handles, one per face | ☐ |
| ☐ | Undo history after all of the above contains **no** entry the user did not cause | ☐ |

If a press of **S** does nothing at all, the tool name is wrong for this host:
Extensions ▸ HTU Scale++ ▸ **Diagnostics**, set `log_level` to `debug`, press S
again, and read the `tool activated:` line. Record it here: `______________`

### 2.1 Measurement — handle offsets and text

| | Check | Pass |
|---|---|---|
| ☐ | Handle offsets measure **~34 LP** against an on-screen ruler (34 physical px at 100 %, 68 at 200 %) | ☐ |
| ☐ | Dimension text is **not blurry, not doubled, not faceted** — look at the curve of `0`, `6`, `8` | ☐ |
| ☐ | Line weights match what the same build draws on the other host versions | ☐ |
| ☐ | Hit targets land **where they are drawn**: click the far edge of a handle and the far edge of a dimension label | ☐ |

> Faceting means the glyph tessellation bucket is wrong for this display — that
> is `Px.device`, not `Px.out_len`. Blur means the reverse.

### 2.2 Orbit mid-selection — frame ownership

| | Check | Pass |
|---|---|---|
| ☐ | With the tool active and a group selected, **orbit** (middle-mouse) | |
| ☐ | The silhouette stays **continuously visible** — no flicker, no gap, no pop at the start or end | ☐ |
| ☐ | Nothing is drawn **twice** (a doubled halo reads as a bold outline) | ☐ |
| ☐ | During the orbit only the silhouette shows — no handles, no dimensions | ☐ |
| ☐ | On release, handles and dimensions come back in one frame | ☐ |

### 2.3 Large model — extents and clipping

| | Check | Pass |
|---|---|---|
| ☐ | Open the largest model available (≥ 50 MB) and activate the tool | |
| ☐ | **No new clipping** appears — near or far — compared with the tool being off | ☐ |
| ☐ | No z-fighting on distant geometry | ☐ |

### 2.4 Drag feel — risk #6, the one no test can do

Build three boxes side by side: **0.01″**, **1″**, **1000″**.

| | Check | Pass |
|---|---|---|
| ☐ | Drag each one's corner handle the same physical distance on screen | |
| ☐ | The **pixels-per-doubling feels identical** on all three | ☐ |
| ☐ | The 0.01″ box does not jump to an enormous factor on the first pixel | ☐ |
| ☐ | No stutter while sweeping the mouse over the handles on the large model | ☐ |

> This is a judgement, not a measurement. If it feels wrong, say so and describe
> which box — `Metrics::MIN_SPAN_PX` is the knob.

### 2.5 Dialogs — risk #12

| | Check | Pass |
|---|---|---|
| ☐ | **Favorite Dimensions** opens and renders (not a blank white window) | ☐ |
| ☐ | **Settings** opens and renders | ☐ |
| ☐ | Right-click ▸ **Inspect Element** works; the console is **clean** — no errors, no warnings | ☐ |
| ☐ | Add a favourite, apply it, delete it, reorder two — each round-trips | ☐ |
| ☐ | Change a setting; it takes effect in the viewport **without reopening** the dialog | ☐ |
| ☐ | Export CSV, edit it in a spreadsheet, import it back | ☐ |
| ☐ | Start a drag with a dialog open — **every control disables** while the mouse is down | ☐ |

> A blank window on SU2023 is a JS parse error. `rake verify`'s ceiling gates
> catch the constructs we thought of; this catches the rest.

### 2.6 Dark style

| | Check | Pass |
|---|---|---|
| ☐ | Switch to a dark style; haloes still make the text readable | ☐ |
| ☐ | Switch back; nothing is stale (the `:theme` invalidation fired) | ☐ |
| ☐ | Both dialogs are legible in the OS dark theme | ☐ |

### 2.7 Cross-extension compositing — risk #11

`draw2d` z-order between extensions is **undocumented**.

| | Check | Pass |
|---|---|---|
| ☐ | Enable another vendor's overlay (any that draws 2D) | |
| ☐ | Orbit mid-selection; look for **doubled haloes** and **doubled alpha fills** | ☐ |
| ☐ | Our HUD does not leave stipple or a fat line width in their output | ☐ |
| ☐ | Their overlay does not leave state in ours | ☐ |

---

## 3. The encrypted build — run once, and it is not optional

Risk #8: **works perfectly in development, fails only in the released `.rbz`.**
Nothing in Tier 1 or Tier 2 can see this, because both run from unencrypted
source.

| | Step | Pass |
|---|---|---|
| ☐ | Build the `.rbz`, submit it to the Warehouse, and **let the Warehouse encrypt it** — do **not** pre-encrypt through the Signature Portal | |
| ☐ | Install the encrypted build on a machine that has **never** had the source on it | |
| ☐ | The extension loads; the Plugins menu item appears | ☐ |
| ☐ | The toolbar appears with **all 19 commands** and their icons | ☐ |
| ☐ | **Both dialogs open** — this is the row that fails, and the classic cause is a `require_relative` or a relative asset path inside the `.rbe` | ☐ |
| ☐ | Favourites persist across a SketchUp restart | ☐ |
| ☐ | Uninstall cleanly; no orphaned files, no orphaned observers | ☐ |

---

## 4. Fresh-install and upgrade

| | Check | Pass |
|---|---|---|
| ☐ | Install into a profile with **no** existing HtuScalePlusPlus preferences — every default is sane | ☐ |
| ☐ | Install **over** an existing version — settings survive, nothing is duplicated | ☐ |
| ☐ | Load on a host **below** the floor (SU2022) — a deferred, readable message, and **nothing else raises** | ☐ |
| ☐ | File ▸ New with the tool active; then File ▸ Open — the HUD still works on the new model | ☐ |
| ☐ | Open two models at once (macOS); each keeps its own selection and target | ☐ |

---

## 5. Refusals — what the user sees when it says no

The extension refuses in several places. Each refusal must be **visible and say
why**; a silent no-op reads as a broken button.

| | Check | Pass |
|---|---|---|
| ☐ | Select **two** objects — a status hint explains single-target (this is O1) | ☐ |
| ☐ | Select **two** objects and press **Scale** — you get **SketchUp's own** tool, not ours (D74) | ☐ |
| ☐ | Select a **locked** object | ☐ |
| ☐ | Select nothing and press a toolbar button — it is **disabled**, not silently ignored | ☐ |
| ☐ | Scale-to-parent on a **top-level** object — says it has no parent | ☐ |
| ☐ | Select **loose faces/edges** and press **Scale** — SketchUp's tool, and it still works (D74: we must not remove a capability) | ☐ |
| ☐ | Type nonsense in the VCB (`abc`, `1,5`, `10;20`) — refused, with a reason, and nothing partially applied | ☐ |
| ☐ | Import a malformed CSV — every skipped line is reported **by line number** | ☐ |
| ☐ | Drag a handle to nearly zero — the object is **not** flattened | ☐ |

---

## 6. Tier 2 results to paste in

`TC_Px_Units` prints these. They are the empirical answers to risks #2 and #3,
and they are worth more written down than re-derived.

```
host            ______________________
platform        ______________________
UI.scale_factor ______________________
Px.scale        ______________________
NATIVE_LOGICAL  ______________________
vpwidth (raw)   ______________  class: ______
Px.vp           ______________________
~ marker seen   ______________________   (TC_Glyph_Format)
immediate default read-back  ___________ (TC_Settings_Roundtrip)
TC_Dialog_Bridge probe answers:
  favorites: window.PS  ______________
  settings:  window.PS  ______________
  rid correlation       ______________
TC_Tool_Lifecycle takeover probes (D74):
  native scale reports as  ______________   <- must equal Observers::Tools::NATIVE_SCALE
  Scale opened our tool    ______________
  loose geometry kept      ______________
```

---

## 7. Sign-off

| | |
|---|---|
| Cells run | ______ / 20 (● minimum: 10) |
| Rows failed | ______ |
| Blocking failures | ______ |
| Tested by | ______________________ |
| Date | ______________________ |

**Known-unrun at sign-off** — list them. An honest gap is a decision; an
unmentioned one is a surprise for a user.

```
_____________________________________________________________
_____________________________________________________________
```

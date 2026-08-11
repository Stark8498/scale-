# Curic Scale++ 1.1.2 — recovered source tree

Faithful reconstruction built **on top of the original shipped plugin**
(`E:\D\curic_scale++\curic_scale_pp`), with the RubyEncoder-encrypted logic
files replaced by their decompiled source. Metadata (from the plaintext
`curic_scale_pp.rb`): **Curic Scale++ v1.1.2**, namespace `CURIC::ScalePlusPlus`,
author Vo Quoc Hai (support@curic.io), CURIC © 2026–2028.

## File provenance

| Kind | Count | Notes |
|------|-------|-------|
| **Decompiled** (from captured AST) | 27 | all logic files incl. loader — see below |
| **Original plaintext** (copied as-is) | 2 | `curic_scale_pp.rb` (registration), `curic_scale_pp/load_rubyencoder_helper.rb` |
| **Kept encrypted** | 1 | `curic_scale_pp/loader.rb` — the working entry (RGLoader_load blob) |
| **Assets** (copied as-is) | 28 | Resources/ icons, ui/ (html/css/js), SF Pro font JSON |
| **rgloader** binaries | 11 | the RubyEncoder loader (.so/.bundle) |

`curic_scale_pp/loader.decoded.rb` is the **decoded real loader source** (the init:
require chain + `create_menu` → `build_commands`, toolbar, Tools/Plugins menus,
License/Update items, `ScalePP2Observer`, `active_overlay`). The encrypted
`loader.rb` stays as the working entry; `loader.decoded.rb` is its readable
equivalent.

The 26 decompiled files: dims, license_ui, licensing, main, observer, overlay,
pet_toolbar, radial_menu, scale_tool, tool, utils, radial_menu/{circle_layout,
command, constants, item, label_text, layout, listbox, menu, rectangle_layout,
shape_geom, sub_menu, tooltip}, radial_menu/viewui/{item, slider, ui}.

## `loader.rb` — recovered (was mislabeled)

`loader.rb`'s source IS recovered (`loader.decoded.rb`). It looked missing only
because `MAPPING.txt` had mislabeled call #1: it tagged the loader slot with a
coincidental koi8-r encoding-table buffer (higher "idScore"), while the real
loader AST sat in the same call as `ast1_call1_freed_sz8643_id165.bin`. Decoding
that buffer yields the full loader (102 lines), `ruby -c` clean, and it runs
`create_menu` end-to-end under the API shim. `captured/ast_named/loader.rb.ast`
now points at the correct buffer.

## Decompiler correctness

All 26 decompiled files pass `ruby -c` and load without error under an API shim.
Six codegen bugs found via load-testing were fixed in
`code/src/ast/ruby_source.cpp` this round:
`__FILE__`/`__dir__` quoted → keyword; regexp backslash double-escape;
optional params dropped; `defined?(x)` → `nil` (was breaking licensing);
range receivers un-parenthesised (`1...degree.each`); splat args (ARGSCAT)
dropped. After the fixes: **0 silently-dropped nodes**, 31/31 `ruby -c`.

Inherent AST-decompilation limits remain: original comments/formatting are gone;
a few `if`/`unless` and pre/post-`while` shapes are semantically ambiguous.

## Using it

The complete **working** original is at `E:\D\curic_scale++` and is already
installed in SketchUp 2026. This `recovered/` tree is for **reading and
understanding** the source. It can also run in place of the original because it
keeps the encrypted `loader.rb` + `rgloader`; the decompiled files then load as
plaintext — but validate against the original before relying on it.

# Migration from the old flat layout

Every file used to live at the top of `code/`, and each phase kept a full copy in
`rgloader_recovered_phaseN/`. This table says where each one went. Reasoning is in
[REPO_LAYOUT_DECISION.md](REPO_LAYOUT_DECISION.md).

Unless noted, the file came from the **phase 15** snapshot — it held the newest
copy of everything except the phase test sources.

## Headers

All eighteen headers moved from the flat root into one include root, and every
`#include "foo.hpp"` in the tree became `#include "rgloader/foo.hpp"`.

| Old | New |
|---|---|
| `<phase>/ast_export.hpp` | `include/rgloader/ast_export.hpp` |
| `<phase>/ast_types.hpp` | `include/rgloader/ast_types.hpp` |
| `<phase>/base64.hpp` | `include/rgloader/base64.hpp` |
| `<phase>/blowfish.hpp` | `include/rgloader/blowfish.hpp` |
| `<phase>/checksum.hpp` | `include/rgloader/checksum.hpp` |
| `<phase>/decode.hpp` | `include/rgloader/decode.hpp` |
| `<phase>/lzss_nrv2b.hpp` | `include/rgloader/lzss_nrv2b.hpp` |
| `<phase>/mstream.hpp` | `include/rgloader/mstream.hpp` |
| `<phase>/node_decoder.hpp` | `include/rgloader/node_decoder.hpp` |
| `<phase>/node_model.hpp` | `include/rgloader/node_model.hpp` |
| `<phase>/node_schema.hpp` | `include/rgloader/node_schema.hpp` |
| `<phase>/outer_format.hpp` | `include/rgloader/outer_format.hpp` |
| `<phase>/portable_rgloader.hpp` | `include/rgloader/portable_rgloader.hpp` |
| `<phase>/ruby18_node_types.hpp` | `include/rgloader/ruby18_node_types.hpp` |
| `<phase>/ruby18_types.hpp` | `include/rgloader/ruby18_types.hpp` |
| `<phase>/ruby_source.hpp` | `include/rgloader/ruby_source.hpp` |
| `<phase>/value_decoder.hpp` | `include/rgloader/value_decoder.hpp` |
| `<phase>/value_model.hpp` | `include/rgloader/value_model.hpp` |

## Library sources

Grouped by the assembly responsibility they were recovered from; see
`ASM_TO_CPP.md` for the mapping back to the disassembly.

| Old | New |
|---|---|
| `<phase>/portable_rgloader.cpp` | `src/core/portable_rgloader.cpp` |
| `<phase>/outer_format.cpp` | `src/format/outer_format.cpp` |
| `<phase>/decode.cpp` | `src/format/decode.cpp` |
| `<phase>/base64.cpp` | `src/codec/base64.cpp` |
| `<phase>/lzss_nrv2b.cpp` | `src/codec/lzss_nrv2b.cpp` |
| `<phase>/mstream.cpp` | `src/io/mstream.cpp` |
| `<phase>/value_decoder.cpp` | `src/ast/value_decoder.cpp` |
| `<phase>/node_decoder.cpp` | `src/ast/node_decoder.cpp` |
| `<phase>/node_schema.cpp` | `src/ast/node_schema.cpp` |
| `<phase>/ast_export.cpp` | `src/ast/ast_export.cpp` |
| `<phase>/ruby_source.cpp` | `src/ast/ruby_source.cpp` |
| `<phase>/blowfish.cpp` | `src/crypto/blowfish.cpp` |
| `<phase>/blowfish_init.cpp` | `src/crypto/blowfish_init.cpp` |
| `<phase>/blowfish_decrypt.cpp` | `src/crypto/blowfish_decrypt.cpp` |
| `<phase>/checksum.cpp` | `src/crypto/checksum.cpp` |

> The stale copies at `code/*.cpp` — the top-level ones outside any snapshot —
> were **not** the newest. `code/decode.cpp` and `code/outer_format.cpp` in
> particular lagged behind phase 15. The new tree takes phase 15 throughout.

## Executables and tests

| Old | New |
|---|---|
| `<phase>/ast_dump.cpp` | `apps/ast_dump.cpp` |
| `<phase>/rgloader_inspect.cpp` | `apps/rgloader_inspect.cpp` |
| `<phase>/ruby_decompile.cpp` | `apps/ruby_decompile.cpp` |
| `<phase>/fuzz_decode.cpp` | `fuzz/fuzz_decode.cpp` |
| `<phase>/fuzz_batch.cpp` | `fuzz/fuzz_batch.cpp` |
| `<phase>/fuzz_smoke.py` | `fuzz/fuzz_smoke.py` |
| `<phase>/tests.cpp` | `tests/test_phase02_primitives.cpp` |
| `phase10/tests_phase3.cpp` | `tests/test_phase03_container.cpp` |
| `phase10/tests_phase4.cpp` | `tests/test_phase04_values.cpp` |
| `phase10/tests_phase5.cpp` | `tests/test_phase05_nodes.cpp` |
| `phase10/tests_phase6.cpp` | `tests/test_phase06_pipeline.cpp` |
| `phase10/tests_phase7.cpp` | `tests/test_phase07_source_basic.cpp` |
| `phase10/tests_phase8.cpp` | `tests/test_phase08_source_advanced.cpp` |
| `phase10/tests_phase9.cpp` | `tests/test_phase09_source_misc.cpp` |
| `phase10/tests_phase10.cpp` | `tests/test_phase10_source_cleanup.cpp` |
| `<phase>/fixtures/nil_ast.bin` | `tests/fixtures/nil_ast.bin` |
| `<phase>/phase8_syntax_sample.rb` | `tests/fixtures/phase8_syntax_sample.rb` |

The nine test sources come from **phase 10**: phases 11–15 kept the compiled
binaries but stopped carrying `tests_phase3.cpp` … `tests_phase10.cpp`. They
compile and pass against the phase 15 headers.

## Ruby, scripts, tools

| Old | New |
|---|---|
| `<phase>/ruby_portable/rgloader_portable.rb` | `ruby/rgloader_portable.rb` |
| `<phase>/ruby_portable/test_rgloader_portable.rb` | `ruby/test/test_rgloader_portable.rb` |
| `<phase>/build_and_test.sh` | `scripts/build_and_test.sh` |
| `<phase>/asm_expectations.json` | `tools/asm_expectations.json` |
| `<phase>/corpus_validate.py` | `tools/corpus_validate.py` |
| `<phase>/verify_asm_map.py` | `tools/verify_asm_map.py` |

Two of these needed an edit, because the move itself broke them:

- `test_rgloader_portable.rb` did `require_relative 'rgloader_portable'`. It now
  sits one directory deeper than the library, so that became
  `require_relative '../rgloader_portable'`.
- `build_and_test.sh` hard-coded the flat file list, compiling each phase test by
  hand with explicit `.cpp` names. It now configures and drives CMake, which
  already owns the source list, and runs the Ruby port afterwards.

## Docs

| Old | New |
|---|---|
| `code/ASM_TO_CPP.md` | `docs/ASM_TO_CPP.md` |
| `<phase>/FINAL_STATUS.md` | `docs/FINAL_STATUS.md` |
| `<phase>/HARDENING_FINDINGS_PHASE15.md` | `docs/HARDENING.md` |
| `<phase>/SECURITY.md` | `docs/SECURITY.md` |
| `<phase>/SOURCE_MAP.md` | `docs/recovery/ASM_SOURCE_MAP.md` |
| `<phase>/rgloader_flow.md` | `docs/recovery/RGLOADER_FLOW.md` |
| `<phase>/PHASE<N>_NOTES.md` | `docs/recovery/phases/phase<NN>_notes.md` |
| `<phase>/SEMANTIC_MAP_PHASE<N>.md` | `docs/recovery/phases/phase<NN>_semantics.md` |

New in this layout: `README.md`, `ARCHITECTURE.md`, `REPO_LAYOUT_DECISION.md`,
this file, and `docs/recovery/AST_SOURCE_MAP.md` (an index over the four
per-phase semantic maps).

## Removed

Nothing here is gone from the repository — it is all in Git history at the commit
before the reorganization. It is gone from the *working tree*:

| Removed | Why |
|---|---|
| `rgloader_recovered/`, `rgloader_recovered_phase{2,4..15}/` | Fifteen near-identical copies of the same tree |
| `rgloader_recovered_phase{11..15}.zip` | Archives of five of those copies |
| 56 compiled binaries (`phase*_tests`, `ast_dump`, `ruby_decompile`, `rgloader_inspect`, `ruby_portable`) | Build products; now in `.gitignore` |
| `TEST_RESULTS_PHASE*.{txt,json}`, `FUZZ_RESULTS_PHASE15.json`, `ASM_CONSISTENCY_PHASE*.txt` | Tool output, re-generable by running the tools |
| `phase{7,8,9,10}_sample_recovered.rb`, `phase8_nil.rb`, `demo.rb` | Decompiler output captured during recovery |
| `README_PHASE*.md`, `PHASES_11_15_SUMMARY.md`, `SOURCE_MAP_PHASE5.md`, `SOURCE_REFERENCES_PHASE*.md` | Per-phase READMEs superseded by `docs/recovery/phases/` |
| `run_regression.sh` | Superseded by `ctest` |
| `CODE_TREE.txt`, `APPLY.md` | The spec for this reorganization; it has been applied |

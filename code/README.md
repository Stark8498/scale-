# rgloader — recovered portable implementation

A high-level C++17 reconstruction of the `rgloader` RubyEncoder native
extension, recovered from the disassembly `rgloader32.mingw.x64.asm`, plus a
companion Ruby port of the wire format.

It reads what the loader reads — the outer Base64 container, the NRV2B-style
compressed stream, the Blowfish-encrypted payload, the Ruby 1.8 VALUE and NODE
serialization — and can print the recovered AST as JSON or as readable Ruby.

**Validation and license behaviour stay fail-closed.** Nothing here turns an
invalid licence or validation result into a valid one; see
[docs/SECURITY.md](docs/SECURITY.md).

## Layout

| Path | What lives there |
|---|---|
| `include/rgloader/` | Public headers — the only include root callers need |
| `src/core/` | `_rgloader_load` orchestration, the whole pipeline |
| `src/format/` | Outer container header, primitive decode helpers |
| `src/codec/` | Base64, NRV2B-style LZSS decompressor |
| `src/crypto/` | Blowfish core, key schedule, decrypt path, checksums |
| `src/io/` | Memory stream |
| `src/ast/` | VALUE/NODE decoders, AST export, Ruby source printer |
| `apps/` | `rgloader-inspect`, `rgloader-ast-dump`, `rgloader-ruby-decompile` |
| `fuzz/` | Deterministic malformed-input drivers and a smoke harness |
| `tests/` | One binary per recovery phase, plus `tests/fixtures/` |
| `ruby/` | Ruby port of the wire format, with its own test |
| `tools/` | Assembly-consistency and corpus-validation scripts |
| `docs/` | Architecture, security, and the phase-by-phase recovery record |

The `src/` grouping is not arbitrary: `docs/ASM_TO_CPP.md` maps each group back
to the assembly responsibility it was recovered from. Rationale for the layout
is in [docs/REPO_LAYOUT_DECISION.md](docs/REPO_LAYOUT_DECISION.md); if you are
looking for a file that used to sit at the top level, see
[docs/MIGRATION_FROM_OLD_CODE_LAYOUT.md](docs/MIGRATION_FROM_OLD_CODE_LAYOUT.md).

## Building

Needs CMake ≥ 3.16, a C++17 compiler, and OpenSSL — `src/crypto/blowfish_init.cpp`
delegates the Blowfish key schedule to `BF_set_key`, and it is the only
translation unit that needs libcrypto.

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
ctest --test-dir build --output-on-failure
```

`scripts/build_and_test.sh` does all three and then runs the Ruby port:

```bash
scripts/build_and_test.sh
RGLOADER_CMAKE_ARGS="-DRGLOADER_ENABLE_SANITIZERS=ON" scripts/build_and_test.sh
```

The Ruby port uses endless method definitions, so it needs **Ruby 3.0+**:

```bash
ruby ruby/test/test_rgloader_portable.rb
```

## Using it

```bash
build/rgloader-inspect inspect-outer container.txt
build/rgloader-ast-dump decoded_ast_payload.bin --json
build/rgloader-ruby-decompile decoded_ast_payload.bin > recovered.rb
```

`tools/verify_asm_map.py` re-checks the recovered code against the disassembly
it came from. The `.asm` listing is not part of this tree, so pass it in:

```bash
python3 tools/verify_asm_map.py /path/to/rgloader32.mingw.x64.asm
```

## Status

Phases 1–15 are complete; [docs/FINAL_STATUS.md](docs/FINAL_STATUS.md) lists what
was recovered and what is **not** recoverable from a serialized AST (comments,
whitespace, quote choices, native function-pointer names). The one hardening bug
that fuzzing found — and its fix — is in [docs/HARDENING.md](docs/HARDENING.md).

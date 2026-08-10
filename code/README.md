# RGLoader recovery - Phase 3

Phase 3 moves from standalone primitives to the serialized RGLoader container
and Ruby AST grammar.

## Added

- `Decoder::decode_id()` - portable reconstruction of `__decode_id`.
- `decode_lstring()` / `decode_lstring_view()` - explicit equivalents of
  `__decode_lstr` and `__decode_lstr_noalloc`.
- `outer_format.cpp/.hpp` - parses the generic Base64 outer envelope consumed at
  the beginning of `_rgloader_load`, stopping before license/machine validation.
- `node_schema.cpp/.hpp` - recovered descriptor grammar used by `__decode_node`.
- `rgloader_flow.md` - documented control flow and confidence notes.
- `tests_phase3.cpp` - tests ID decoding, node descriptor mapping, and outer
  envelope parsing.

Phase 1/2 sources are included so the directory remains standalone.

## Build Phase 3 tests

```bash
g++ -std=c++17 -Wall -Wextra -pedantic \
  base64.cpp decode.cpp mstream.cpp outer_format.cpp node_schema.cpp \
  tests_phase3.cpp -o phase3_tests
./phase3_tests
```

## What is not claimed yet

`__decode_value` directly recreates old Ruby runtime VALUEs and is compiled as a
large jump-table switch. The text-only 32-bit disassembly does not expose that
jump table's data section, so Phase 3 does not guess the exact tag-to-payload
mapping. The surrounding behavior is documented in `rgloader_flow.md` and will
be the natural next target.

## Safety / scope

This recovery is for format interoperability, code archaeology and defensive
analysis. It does not implement license bypass, machine-binding removal, or a
branch that turns invalid validation results into valid ones.

# RGLoader portable recovery — Phase 5

Phase 5 makes the recovered decoder capable of materializing the Ruby 1.8 AST
shape used by RGLoader without creating Ruby VM pointers.

## New files

- `ast_types.hpp` — recursive NODE reference/sentinel representation
- `ruby18_node_types.hpp` — Ruby 1.8 NODE type names
- `node_model.hpp` — portable RNode/u1/u2/u3 model
- `node_decoder.hpp/.cpp` — high-level `__decode_node`
- `tests_phase5.cpp` — AST tests
- `PHASE5_NOTES.md` — reverse-engineering notes
- `SOURCE_MAP_PHASE5.md` — native address map

## Build

```bash
./build_and_test.sh
```

Expected result:

```text
phase5 tests: OK
phase4 tests: OK
phase3 tests: OK
phase2 tests: OK
```

OpenSSL 3.x may emit a deprecation warning for the legacy Blowfish test helper
from Phase 2; that warning does not fail the test suite.

## Current portable pipeline

```text
Base64 / outer envelope
        |
MemoryStream + primitive Decoder
        |
Blowfish / NRV2B
        |
ValueDecoder <-------------------+
        |                         |
        +-- Ruby immediate/value  |
        +-- Object / ivars -------+
        +-- T_NODE                |
              |                   |
              v                   |
          NodeDecoder ------------+
              |
              +-- u1: NODE/ID/VALUE/local-table
              +-- u2: NODE/ID/VALUE/raw-long
              +-- u3: NODE/ID/VALUE/raw/global-entry-ref
```

## Boundary

This recovery is for understanding and interoperating with the serialized
format. License/machine-binding validation is intentionally not converted into
a bypass path.

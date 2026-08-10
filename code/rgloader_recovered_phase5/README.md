# RGLoader recovery — Phase 4

Phase 4 extends the previous C++ reconstruction with a portable implementation
of the high-confidence parts of `__decode_value`.

New files:

- `ruby18_types.hpp` — exact Ruby 1.8.7 `T_*` tags and immediate constants.
- `value_model.hpp` — Ruby-runtime-independent semantic VALUE model.
- `value_decoder.hpp/.cpp` — portable `__decode_value` reconstruction.
- `tests_phase4.cpp` — primitive, string, symbol, Bignum, Float, Regexp and
  recursive Object tests.
- `PHASE4_NOTES.md` — reverse-engineering notes and confidence boundaries.

The native loader is coupled to Ruby 1.8 internals. This reconstruction does not
try to manufacture raw Ruby pointers. Instead it recovers the wire semantics so
that later phases can build a portable AST or a controlled Ruby adapter.

License/machine-binding validation is intentionally not converted into bypass
logic.

## Phase 5 update

See `README_PHASE5.md`, `PHASE5_NOTES.md`, and `SOURCE_MAP_PHASE5.md` for the
portable AST decoder added after Phase 4.

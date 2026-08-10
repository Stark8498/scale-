# RGLoader recovery — Phase 5 notes

## Scope

Phase 5 replaces the Phase-4 `T_NODE` placeholder with a portable Ruby 1.8 AST model.
No Ruby VM pointers are constructed and no license-validation path is bypassed.

## Recovered `__decode_node` wire flow

1. Read `descriptor_raw` (`u32`, little-endian).
2. Special wire values:
   - `0x00000000` -> null NODE pointer
   - `0x00000001` -> immediate pointer value 1
   - `0xffffffff` -> immediate pointer value -1
3. For a normal NODE, keep `descriptor = descriptor_raw & 0x7fffffff`.
4. Read Ruby `flags` (`u32`).
5. Ruby 1.8 extraction:
   - `node_type = (flags >> 11) & 0xff`
   - 32-bit line field = `(flags >> 19) & 0x1fff`
6. Decode `u1`, `u2`, `u3` according to descriptor nibbles.

The high bit is masked by the native loader. In portable tests it is useful for
constructing a non-sentinel normal NODE whose three field nibbles are all zero;
its original semantic purpose should still be treated as unproven.

## Descriptor field grammar

### u1 (`descriptor & 0x0f`)

- `0x0`: none
- `0x1`: NODE
- `0x2`: ID
- `0x3`: VALUE
- `0x5`: local table

### u2 (`descriptor & 0xf0`)

- `0x00`: none
- `0x10`: NODE
- `0x20`: ID
- `0x30`: VALUE
- `0x40`: raw `u32`

### u3 (`descriptor & 0xf00`)

- `0x000`: none
- `0x100`: NODE
- `0x200`: ID
- `0x300`: VALUE
- `0x400`: raw `u32`
- `0x500`: `rb_global_entry(u1.id)` semantic reference; consumes no bytes
- `0x600`: raw `u32`

## Local table

The native `u1=0x5` branch reads a count, allocates a Ruby local table and writes:

- table[0] = count
- table[1] = `0x5f` (`'_'`)
- table[2] = `0x7e` (`'~'`)
- table[3..count] = decoded IDs

The two reserved IDs do not come from the stream.

## NODE_ARRAY compatibility chain

The native decoder has an extra branch when the upstream compatibility/version
word is greater than 4 and the current node type is `0x2a` (`NODE_ARRAY` in Ruby
1.8.7). After decoding the first `u3` node, it keeps decoding another NODE into
`u3` of each ARRAY child until a null or non-ARRAY node is returned.

`NodeDecoderOptions::format_version` exposes this behavior without claiming the
precise product-level meaning of that upstream word.

## Ruby 1.8 model alignment

Ruby 1.8.7 `NODE` is:

- flags
- nd_file
- u1 union: node / ID / VALUE / ID* table
- u2 union: node / ID / argc / VALUE
- u3 union: node / ID / state / global_entry* / cnt / VALUE

That layout matches the native writes to offsets +8, +12 and +16 on 32-bit.

## Tests

`tests_phase5.cpp` covers:

- NODE sentinels
- descriptor high-bit masking
- source type + source line extraction
- u1 NODE / u2 ID / u3 raw word
- local table decoding
- u3 global-entry semantic reference
- VALUE -> T_NODE -> NODE recursion
- compatibility ARRAY u3 chain

Regression suites for Phase 4, Phase 3 and Phase 2 also run from
`build_and_test.sh`.

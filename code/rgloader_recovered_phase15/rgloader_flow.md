# `_rgloader_load` recovered flow (Phase 3)

This document separates **wire-format recovery** from Ruby runtime behavior.
Names are descriptive; they are not claimed to be original source identifiers.

## 1. Outer envelope

`_rgloader_load` converts its Ruby String to C text, Base64-decodes it, then opens
an `mstream` over the decoded bytes. It consumes one-byte tags until `0xFF`.

Recovered tag behavior:

| tag | following data | recovered behavior |
|---:|---|---|
| `0x00` | LE u32 | selector; original checks `<= 5` and uses a runtime table/hash |
| `0x01` | LE u32 | stores an option value and marks the option present |
| `0x02` | none | sets a boolean option |
| `0x03` | none | sets another boolean option |
| `0x04` | LE u32 | stores a later payload byte count |
| `0x80` | LE u32 `n`, then `n` bytes | extension/skippable byte block |
| `0xFF` | none | end of outer header |

After `0xFF`, the original records the stream position and copies the payload
from that point. Later branches perform cryptographic/decompression/runtime work.
The Phase 3 parser intentionally stops at this boundary.

## 2. `__decode_id`

Wire encoding has two forms:

1. `u32 length != 0`, then `length + 1` bytes. The native code calls
   `rb_intern()` on that NUL-terminated name.
2. `u32 0`, then a second `u32`, which is returned directly as the numeric ID.

`Decoder::decode_id()` preserves this distinction without depending on Ruby.

## 3. `__decode_node`

Each normal node starts with:

```
u32 descriptor
u32 serialized_flags
... fields selected by descriptor ...
```

Special descriptor values are `0`, `1`, and `0xffffffff`.

For a normal node, the original extracts the node type as:

```
node_type = (serialized_flags >> 11) & 0xff
```

The descriptor selects how the three node slots are decoded:

### Field 1 (`descriptor & 0x0f`)

- `0x0`: none
- `0x1`: recursive node
- `0x2`: ID
- `0x3`: Ruby VALUE
- `0x5`: local table (count plus IDs)

### Field 2 (`descriptor & 0xf0`)

- `0x00`: none
- `0x10`: recursive node
- `0x20`: ID
- `0x30`: Ruby VALUE
- `0x40`: raw little-endian u32

### Field 3 (`descriptor & 0xf00`)

- `0x000`: none
- `0x100`: recursive node
- `0x200`: ID
- `0x300`: Ruby VALUE
- `0x400`: raw little-endian u32
- `0x500`: derive Ruby global-entry object from field 1 (no extra stream bytes)
- `0x600`: raw little-endian u32

The local-table case allocates a table based on a decoded count and then calls
`__decode_id` repeatedly for entries from index 3 onward. This strongly matches
old Ruby parser NODE/local-table internals rather than an application-specific
object tree.

## 4. Why `__decode_value` is deferred

`__decode_value` is a large switch over a 6-bit Ruby type code and directly
constructs Ruby runtime objects (`rb_str_new`, `rb_float_new`, `rb_reg_new`,
`rb_obj_alloc`, constants, ivars, recursive values/nodes). The 32-bit assembly
uses a jump table whose contents are outside the text-only disassembly.

Phase 3 therefore recovers the node grammar and ID encoding exactly, but does
not pretend to have an exact portable mapping for every Ruby VALUE tag. That is
the next reverse-engineering target.

## Scope boundary

The package does not implement a path that turns an invalid license into a valid
one, disables machine binding, or bypasses validation. The generic container,
AST schema, decoding, cipher, and compression primitives are kept separate from
license-validation logic.

# Phase 4 source map

This file records the important native observations used by the portable decoder.
Addresses refer to the 32-bit `rgloader.mingw.asm` image.

| Native area | Portable reconstruction | Notes |
|---|---|---|
| `__decode_value` @ `0x6cd45c24` | `ValueDecoder::decode_value()` | Reads a little-endian u32 tag, rejects tags > `0x3f`, then dispatches through a jump table. |
| symbol block around `0x6cd46264` | `decode_symbol_value()` | Non-zero length -> allocate/read `len+1`, `rb_intern`, then ID2SYM encoding; zero length uses static empty name and consumes no extra byte. |
| string block around `0x6cd46358` | `decode_string_value()` | Non-zero length -> allocate/read `len+1`, special 9-byte marker check, `rb_str_new`; zero length calls `rb_str_new(NULL,0)`. |
| regexp block around `0x6cd45dfc` | `decode_regexp_value()` | Reads flags, pattern, a further u32 that is overwritten/ignored, then derives regexp options from flag bits before `rb_reg_new`. |
| float block around `0x6cd45f1c` | `decode_float_value()` | Reads sign + three u32 words, performs x87 scaling and `ldexp`, then `rb_float_new`. Constant is in missing `.rdata`; raw components are preserved. |
| bignum block around `0x6cd45d00` | `decode_bignum_value()` | Creates Ruby Bignum, stores sign byte, limb count, then `count` little-endian u32 limbs. |
| class block around `0x6cd46034` | `decode_class_value()` | Reads flags + class name, resolves constant from Object, verifies class type, then writes flags in native implementation. |
| object block around `0x6cd46120` | `decode_object_value()` | Consumes a leading u32, reads class name, allocates object, then recursively decodes ivars and calls `rb_ivar_set`. |
| node block around `0x6cd46248` | T_NODE hook | Calls `__decode_node`; portable AST hookup is left for Phase 5. |

## Confidence labels

- **High**: byte consumption/control-flow directly visible in the assembly.
- **Inferred**: semantic meaning depends on unavailable `.rdata` or on reconstructing an external Ruby runtime convention.
- The float normalization scale is kept explicitly marked as inferred; raw serialized fields remain available to callers.

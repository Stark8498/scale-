# Phase 4 — `__decode_value` semantic reconstruction

This phase turns the central Ruby VALUE deserializer into a portable C++ model.

## Key discovery

The switch input in `__decode_value` is not an RGLoader-specific enum. It is the
Ruby 1.8.7 `T_*` builtin type table (`T_MASK == 0x3f`). This is confirmed by:

- the native switch accepting exactly `0..0x3f`;
- Ruby 1.8.7 defining `T_NIL=0x01`, `T_OBJECT=0x02`, `T_CLASS=0x03`,
  `T_FLOAT=0x06`, `T_STRING=0x07`, `T_REGEXP=0x08`, `T_FIXNUM=0x0a`,
  `T_BIGNUM=0x0d`, `T_TRUE=0x20`, `T_FALSE=0x21`, `T_SYMBOL=0x24`,
  `T_UNDEF=0x3c`, `T_NODE=0x3f`;
- Ruby 1.8.7 `ID2SYM(id)` being `(id << 8) | 0x0e`, exactly the operation seen
  in the RGLoader symbol handler;
- Ruby 1.8.7 special constants `Qfalse=0`, `Qtrue=2`, `Qnil=4`, `Qundef=6`,
  which match the immediate values returned by the native decoder.

## Implemented high-confidence handlers

- T_NIL / T_TRUE / T_FALSE / T_UNDEF
- T_FIXNUM
- T_STRING
- T_REGEXP
- T_FLOAT
- T_BIGNUM
- T_SYMBOL
- T_CLASS (portable reference; no VM mutation)
- T_OBJECT (class name + recursive ivars)
- T_NODE hook point for Phase 5

Unsupported Ruby types fail closed instead of guessing their wire lengths.

## Important runtime difference

The native loader creates or mutates Ruby VM objects directly (`rb_obj_alloc`,
`rb_ivar_set`, `rb_const_get`, direct class flags, raw NODE pointers). The
portable reconstruction deliberately stores semantic data in C++ structs. That
makes the parser testable without embedding Ruby 1.8.

## T_FLOAT

The observed handler consumes one sign byte followed by three 32-bit words.
The x87 path uses the first word as the `ldexp` exponent and the second word as
the integer mantissa input; the third consumed word is overwritten before the
calculation in this build. The multiplication constant lives in `.rdata`, which
is not dumped by this repo's `.text` disassembly. Phase 4 therefore keeps the
float reconstruction explicitly marked as an inference instead of claiming the
missing constant has been recovered byte-for-byte.

## T_REGEXP

The native handler consumes a 32-bit word after the pattern but then zeroes the
options register before `rb_reg_new`; Phase 4 preserves that word as
`reserved_word`. It then folds serialized flag bits into options. The branch
order is preserved exactly:

- `flags & 0x1000` -> OR `0x20`
- else `flags & 0x2000` -> OR `0x30`
- else `flags & 0x4000` -> OR `0x40`
- else `flags & 0x8000` -> OR `0x10`

## T_STRING special marker

The native loader compares one decoded string against a 9-byte static marker.
If equal, it substitutes the current Ruby node filename before creating the
Ruby String. Because the `.text` dump does not contain the `.rdata` bytes for
that marker, Phase 4 preserves the literal decoded string rather than inventing
a marker value.

## Zero-length strings

The native branches only allocate/read `len+1` bytes when `len != 0`. A zero
length therefore consumes only the 4-byte length and no trailing NUL. Phase 4
now mirrors that detail and has an alignment regression test.

## T_OBJECT leading word

The observed T_OBJECT path consumes one u32 before the class-name length and
does not use it in the visible control-flow. The portable model stores it as
`leading_word` instead of assigning semantics that the assembly does not prove.

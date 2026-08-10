# RGLoader recovery — Phase 10

Phase 10 extends the portable Ruby 1.8 AST decompiler from Phase 9. The goal is
higher semantic fidelity plus conservative source cleanup; it does not add any
license bypass, key discovery, or skip-validation path.

## New behavior

- Correct `NODE_ALIAS` / `NODE_UNDEF` handling using their `fitem` child nodes.
- `NODE_OPT_N` -> explicit `while gets` wrapper (Ruby `-n` / `-p` internal AST).
- Post-test `NODE_WHILE` / `NODE_UNTIL` (`nd_state == 0`) ->
  `begin ... end while/until condition`.
- Ordinary pre-test loops (`nd_state == 1`) remain block loops. Ruby 1.8 uses
  the same state for ordinary and modifier loops, so the decompiler does not
  pretend it can distinguish those cases.
- Unambiguous `unless` shape (`NODE_IF` with no true branch and a false branch)
  is emitted as `unless`.
- Nested else/IF chains are compacted to `elsif` by default.
- `NODE_CREF` is recognized as lexical constant-resolution metadata and reduced
  to its known class/module value where possible.
- `NODE_DMETHOD` / `NODE_BMETHOD` receive explicit portable markers rather than
  being silently rendered as `nil`.
- `cleanup_ruby_source()` trims trailing whitespace and collapses excessive blank
  lines without rewriting expressions.

## CLI additions

```bash
./ruby_decompile decoded_ast_payload.bin > recovered.rb

./ruby_decompile decoded_ast_payload.bin \
  --no-cleanup \
  --no-elsif \
  --no-unless
```

The input is still an already-authorized, already-decoded AST payload.

## Regression

`build_and_test.sh` runs Phase 10 and all prior regression suites down through
Phase 2, plus `ruby -c` on generated Ruby samples.

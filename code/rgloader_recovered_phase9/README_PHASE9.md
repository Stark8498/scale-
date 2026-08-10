# RGLoader recovery — Phase 9

Phase 9 extends the Ruby 1.8 AST-to-source decompiler from Phase 8. It remains a
source-reconstruction layer only: it does not discover keys, bypass validation,
or convert an invalid license state into a valid state.

## Added in Phase 9

- `NODE_NTH_REF` -> `$1`, `$2`, ...
- `NODE_BACK_REF` -> `$&`, ``$` ``, `$'`, `$+`
- `NODE_MATCH` -> explicit `regexp =~ $_` semantic form
- `NODE_MATCH2` -> `regexp =~ value`
- `NODE_MATCH3` -> `value =~ regexp`, preserving the source orientation that
  caused Ruby 1.8 to select MATCH3
- `NODE_BLOCK_PASS` -> calls with `&block`, including FCALL/CALL/SUPER forms
- `NODE_FLIP2` / `NODE_FLIP3` -> `beg..end` / `beg...end` in condition syntax
- `NODE_POSTEXE` through the Ruby 1.8 `ITER + POSTEXE` shape -> `END { ... }`
- `NODE_ATTRSET` -> a readable internal writer-body representation using
  `__rgloader_value` because the writer argument name is not stored in this node

## Build and regression

```bash
./build_and_test.sh
```

Expected key lines:

```text
phase9 tests: OK
phase8 tests: OK
phase7 tests: OK
phase6 tests: OK
phase5 tests: OK
phase4 tests: OK
phase3 tests: OK
phase2 tests: OK
```

When Ruby is installed, `ruby -c` is also run against the generated Phase 9
source file.

## CLI

The existing decompiler remains the entry point:

```bash
./ruby_decompile decoded_ast_payload.bin > recovered.rb
```

Phase 9 improves the source emitted by the same CLI through the updated
`ruby_source.cpp`.

## Example Phase 9 output

```ruby
/foo/ =~ text
text =~ /bar/
foo(1, &blk)

if start_cond..end_cond
  hit()
end

END {
  puts(9)
}
```

The output is semantic reconstruction. Original comments, exact whitespace,
quote style, and some parser-lowered syntax cannot always be recovered.

# Ruby 1.8 AST semantic map — Phase 9 additions

| Node | u1 | u2 | u3 | Phase 9 source form |
|---|---|---|---|---|
| `NTH_REF` | unused | capture number | local match slot | `$N` |
| `BACK_REF` | unused | `&`, `` ` ``, `'`, `+` | local match slot | `$&`, ``$` ``, `$'`, `$+` |
| `MATCH` | regexp VALUE | unused | unused | `regexp =~ $_` |
| `MATCH2` | regexp NODE | value NODE | unused | `regexp =~ value` |
| `MATCH3` | regexp NODE | original left NODE | unused | `left =~ regexp` |
| `BLOCK_PASS` | normal args | block expression | actual CALL/FCALL/SUPER | `call(args, &block)` |
| `FLIP2` | begin condition | end condition | hidden state slot | `begin..end` |
| `FLIP3` | begin condition | end condition | hidden state slot | `begin...end` |
| `ATTRSET` | ivar ID | unused | unused | `@ivar = __rgloader_value` |
| `POSTEXE` | unused | unused | unused | recognized under `ITER` as `END { ... }` |

## Notes

- `MATCH3` is intentionally printed in source orientation (`u2 =~ u1`). Ruby
  1.8 uses this node when the regexp appeared on the right-hand side.
- `FLIP2/FLIP3` have runtime state not expressible in ordinary source syntax;
  the range spelling is the correct source-level representation.
- `ATTRSET` is an internal method-body node. Its placeholder makes the loss of
  source parameter naming explicit.

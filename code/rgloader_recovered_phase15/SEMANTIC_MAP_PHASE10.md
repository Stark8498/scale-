# Phase 10 semantic map

| Ruby 1.8 node | Portable interpretation | Ruby output |
|---|---|---|
| `NODE_ALIAS` | `u1=fitem(new)`, `u2=fitem(old)` | `alias new old` |
| `NODE_VALIAS` | two global-variable IDs | `alias $new $old` |
| `NODE_UNDEF` | `u2=fitem` | `undef name` |
| `NODE_OPT_N` | `u2=body` | `while gets ... end` |
| `NODE_WHILE`, state 0 | condition `u1`, body `u2` | `begin ... end while cond` |
| `NODE_UNTIL`, state 0 | condition `u1`, body `u2` | `begin ... end until cond` |
| `NODE_WHILE/UNTIL`, state 1 | pre-test loop; source form ambiguous | block loop |
| `NODE_IF`, true=nil,false!=nil | unambiguous unless-shaped AST | `unless cond ... end` |
| nested `NODE_IF` in else | equivalent conditional chain | `elsif` cleanup |
| `NODE_CREF` | lexical constant-resolution metadata | known class/module value |
| `NODE_DMETHOD` | runtime method wrapper, payload in `u3` | portable marker call |
| `NODE_BMETHOD` | runtime block-method wrapper, payload in `u3` | portable marker call |

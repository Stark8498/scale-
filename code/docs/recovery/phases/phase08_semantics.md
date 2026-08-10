# Phase 8 semantic-map additions

| Ruby 1.8 node | Field interpretation used | Ruby source |
|---|---|---|
| `NODE_DSTR` | literal prefix `u1`, list tail `u3` | `"a#{x}b"` |
| `NODE_EVSTR` | expression `u2` | interpolation piece `#{...}` |
| `NODE_DXSTR` | DSTR-style payload | backtick command string |
| `NODE_DREGX/_ONCE` | DSTR-style payload, option flags `u2` | `/a#{x}/imx` |
| `NODE_OP_ASGN1` | recv `u1`, op `u2`, `ARGSCAT(rhs,indexes)` `u3` | `a[i] += x` |
| `NODE_OP_ASGN2` | recv `u1`, rhs `u2`, metadata node `u3` | `obj.x += y` |
| `NODE_OP_ASGN_OR` | reader `u1`, assignment `u2` | `x ||= y` |
| `NODE_OP_ASGN_AND` | reader `u1`, assignment `u2` | `x &&= y` |
| `NODE_MASGN` | fixed lhs `u1`, rhs `u2`, rest lhs `u3` | `a,b,*r = rhs` |
| `NODE_RESBODY` | next `u1`, exceptions `u2`, body `u3` | chained `rescue` |

Unknown or structurally ambiguous nodes continue to fall back to comments
rather than fabricated source semantics.

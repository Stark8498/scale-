# Phase 8 reverse-engineering notes

## Ruby 1.8 structural facts used

Phase 8 follows Ruby 1.8.7 `node.h` macros rather than guessing field meanings.
In particular:

- `NEW_MASGN(l,r)` creates `NODE_MASGN(l,0,r)`, while parser assignment later
  writes the RHS through `nd_value` (`u2`). Therefore `u3` remains the rest-LHS.
- `NEW_OP_ASGN1(p,id,a)` stores receiver/operator/packed arguments in `u1/u2/u3`.
  The parser constructs the packed arguments with `arg_concat(rhs,index_args)`,
  i.e. an `NODE_ARGSCAT(rhs,index_args)`.
- `NEW_OP_ASGN2(r,i,o,val)` stores receiver in the outer node, value in `u2`, and
  a second `NODE_OP_ASGN2(i,o,attrset_id)` in `u3`.
- `NEW_RESBODY(a,ex,n)` maps to `u1=next_resbody`, `u2=exceptions`, `u3=body`.
- Dynamic strings begin as `NODE_DSTR` with a literal prefix in `u1`; appended
  interpolation/literal pieces are linked through list nodes reachable from
  `u3`. `NODE_EVSTR` keeps the interpolated expression in `u2`.

## Precedence strategy

The decompiler now assigns conservative precedence to Ruby operator calls that
are represented as `NODE_CALL`. Nested binary calls are emitted without an
outer pair of parentheses when the grammar already preserves the same meaning.
Parentheses are retained when a weaker child is nested under a stronger parent.

Examples:

```ruby
a + b * c
(a + b) * c
```

This is still semantic reconstruction. The original author's exact parentheses
cannot be recovered from the AST.

## Rescue variable recovery

Ruby 1.8 lowers `rescue Error => e` by prepending an assignment of `$!` to the
rescue body. Phase 8 recognizes the common shape:

```text
LASGN/DASGN/... e
  value -> GVAR "$!"
```

and reprints it as `rescue Error => e`, then omits the synthetic first body
assignment. If that pattern is absent, no exception-variable name is invented.

## Safety boundary

Nothing in Phase 8 changes the Phase 6 fail-closed loader boundary. This phase
is source reconstruction only; it does not derive keys, suppress validation,
or convert an invalid license state into a valid one.

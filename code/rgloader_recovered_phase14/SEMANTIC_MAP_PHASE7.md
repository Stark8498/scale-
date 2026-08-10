# Phase 7 semantic map: Ruby 1.8 NODE -> source

The source printer uses the public Ruby 1.8.7 `node.h` layout rather than
inferring u1/u2/u3 names from context. The portable decoder still preserves raw
fields; this table only describes source-level interpretation.

Primary mappings implemented:

| Ruby 1.8 node | Native macro/layout | Recovered source form |
|---|---|---|
| `NODE_SCOPE` | `u1.tbl`, `u3.node` | lexical scope/body |
| `NODE_BLOCK` | `u1.node=head`, `u3.node=next` | statement sequence |
| `NODE_IF` | `u1=cond`, `u2=body`, `u3=else` | `if ... else ... end` |
| `NODE_WHILE` | `u1=cond`, `u2=body` | `while ... end` |
| `NODE_UNTIL` | `u1=cond`, `u2=body` | `until ... end` |
| `NODE_FOR` | `u1=var`, `u2=body`, `u3=iter` | `for ... in ... end` |
| `NODE_LASGN` | `u1.id`, `u2.node` | local assignment |
| `NODE_GASGN` | `u1.id`, `u2.node` | global assignment |
| `NODE_IASGN` | `u1.id`, `u2.node` | instance assignment |
| `NODE_CVASGN` | `u1.id`, `u2.node` | class-variable assignment |
| `NODE_LVAR/GVAR/IVAR/CONST/CVAR` | `u1.id` | variable/constant reference |
| `NODE_LIT` | `u1.value` | literal |
| `NODE_STR` | `u1.value` | string literal |
| `NODE_CALL` | `u1=recv`, `u2.id=mid`, `u3=args` | receiver call/operator |
| `NODE_FCALL` | `u2.id=mid`, `u3=args` | function-style call |
| `NODE_VCALL` | `u2.id=mid` | zero-argument bare call |
| `NODE_ARRAY` | `u1=head`, `u2.argc`, `u3=next` | array/argument list |
| `NODE_HASH` | `u1=array` | hash pairs |
| `NODE_RETURN` | `u1.node` | `return` |
| `NODE_YIELD` | `u1.node` | `yield(...)` |
| `NODE_DEFN` | `u2.id`, `u3.scope` | instance method definition |
| `NODE_DEFS` | `u1.recv`, `u2.id`, `u3.scope` | singleton method definition |
| `NODE_CLASS` | `u1=cpath`, `u2=scope`, `u3=super` | class definition |
| `NODE_MODULE` | `u1=cpath`, `u2=scope` | module definition |
| `NODE_SCLASS` | `u1=recv`, `u2=scope` | `class << obj` |
| `NODE_COLON2/3` | constant path fields | `A::B` / `::B` |
| `NODE_DOT2/3` | `u1=begin`, `u2=end` | range |
| `NODE_AND/OR/NOT` | operand nodes | boolean expression |
| `NODE_ITER` | `u1=vars`, `u2=body`, `u3=iter` | `call do |...| ... end` |
| `NODE_CASE/WHEN` | case/when chain | `case ... when ... end` |
| `NODE_RESCUE/ENSURE` | protected/rescue/ensure bodies | structured exception form |

## Method arguments

Ruby 1.8 constructs method arguments with `NEW_ARGS(f,o,r)`, where the fixed
argument count is stored in the third field, optional assignments in the first,
and rest-argument assignment in the second. Required parameter names are not in
`NODE_ARGS` itself; they are reconstructed from the containing `NODE_SCOPE`
local table. `NODE_BLOCK_ARG` directly following `NODE_ARGS` supplies `&block`.

This is why Phase 7 needs both `NODE_SCOPE` and `NODE_ARGS` to recover a method
signature.

## Raw IDs

When RGLoader serialized an ID by name, source recovery is straightforward.
When it serialized only a runtime numeric Ruby ID, the portable representation
cannot know the original spelling without an external symbol table. The printer
therefore emits a valid placeholder such as:

```ruby
__id_0x00001234
```

`RubySourceOptions::id_resolver` can replace those placeholders when the caller
has a legitimate ID-to-name map.

## Fidelity boundary

The output is a semantic reconstruction, not byte-for-byte original formatting.
Whitespace, comments, quote style, parentheses and some syntactic sugar are not
present in Ruby's internal NODE tree and therefore cannot be recovered exactly.
Unsupported NODE types are emitted as comments instead of guessed semantics.

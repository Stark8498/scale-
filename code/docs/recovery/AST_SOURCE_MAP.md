# AST → Ruby source map

`ASM_SOURCE_MAP.md` records the first half of the recovery: native address →
portable decoder. This file records the second half: **portable AST node → Ruby
source text**, as implemented by `src/ast/ruby_source.cpp`.

The two halves have different evidence behind them, and the difference matters.
The decoder side is checked against the disassembly. The printer side is not
recoverable from the disassembly at all — the original binary never printed Ruby —
so every row below is an *interpretation* of the Ruby 1.8.7 `node.h` layout, not a
recovered original.

## Where the per-node tables live

Coverage was built up over four phases, and each phase's table stayed with its
notes rather than being merged into one flat list:

| Table | Covers |
|---|---|
| `phases/phase07_semantics.md` | Core grammar — scope, block, `if`/`while`/`until`/`for`, the assignment family, calls, literals |
| `phases/phase08_semantics.md` | Interpolation (`DSTR`, `EVSTR`, `DXSTR`, `DREGX`), the `OP_ASGN` family, `MASGN`, `RESBODY` |
| `phases/phase09_semantics.md` | Regexp and match machinery — `NTH_REF`, `BACK_REF`, `MATCH`, `MATCH2`, `MATCH3` |
| `phases/phase10_semantics.md` | Definition-level and control nodes — `ALIAS`, `VALIAS`, `UNDEF`, `OPT_N`, plus source cleanup |

Later phases only *add*; a node that appears in phase 7 is not silently
reinterpreted in phase 10. If two tables disagree, the higher phase number is the
one the code implements.

## Conventions every table follows

**Slot names come from `node.h`, not from context.** The three node slots are
called `u1`/`u2`/`u3` throughout, matching the public Ruby 1.8.7 header. The
printer does not invent field names based on what a node looks like it should
hold — `include/rgloader/ruby18_node_types.hpp` fixes the type codes and
`src/ast/node_schema.cpp` fixes which slots a descriptor actually reads.

**Raw fields survive interpretation.** `PortableNodeRef` keeps the decoded slot
values whatever the printer decides to do with them, so a caller who disagrees
with a source-level reading can re-read the node itself. This is why
`rgloader-ast-dump` exists alongside `rgloader-ruby-decompile`.

## What no table can supply

A serialized Ruby 1.8 AST has already thrown away:

- comments and all whitespace;
- quote style (`'a'` vs `"a"`), and `%w`/heredoc spellings;
- some modifier-vs-block choices (`x if y` vs `if y ... end`);
- native C function-pointer names behind `NODE_CFUNC` / `NODE_IFUNC`.

The printer therefore emits *one legal spelling* per node, chosen for readability.
Round-tripping its output through Ruby's parser should produce an equivalent AST;
it will not produce byte-identical source. Runtime metadata nodes have no source form at all and are
rendered as inspectable placeholders — `CFUNC`/`IFUNC`/`MEMO`/`ALLOCA` print as
`__rgloader_cfunc__(id)` and friends — rather than guessed syntax. Structurally
ambiguous nodes fall back to a comment, never to fabricated Ruby.

`docs/FINAL_STATUS.md` lists these limits as the project's known
non-recoverable information.

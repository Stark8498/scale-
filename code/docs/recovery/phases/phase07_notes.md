# RGLoader recovery — Phase 7 notes

## Goal

Convert the portable Ruby 1.8 AST from Phases 3-6 into readable Ruby source
without depending on a Ruby 1.8 runtime.

## New components

- `ruby_source.hpp/.cpp`: semantic Ruby source writer.
- `ruby_decompile.cpp`: CLI for an already-authorized/decoded AST payload.
- `SEMANTIC_MAP_PHASE7.md`: u1/u2/u3 semantic map grounded in Ruby 1.8.7.
- `tests_phase7.cpp`: source-recovery regression tests.

## Important design choices

1. **Semantic, not textual decompilation.** Ruby NODEs do not preserve original
   comments, whitespace, quote choice, or every parenthesis. Output is therefore
   equivalent-looking source, not an original-file reproducer.
2. **Raw numeric IDs are not guessed.** They are printed as `__id_0x...` unless
   the caller supplies an `id_resolver`.
3. **Unsupported NODEs fail visibly.** Statement-context unknowns become
   `# unsupported NODE_...` comments rather than silently changing behavior.
4. **No validation bypass surface.** `ruby_decompile` accepts a decoded AST
   payload. Protected-container validation and key acquisition remain in the
   fail-closed Phase-6 API.

## Implemented high-value syntax

- lexical scopes and statement blocks
- assignments and variable references
- literals, arrays and hashes
- calls, function calls, zero-arg calls and common operators
- if/else, case/when, while, until, for
- return/break/next/redo/retry/yield
- class/module/singleton-class
- instance and singleton method definitions
- required, optional, rest and block method parameters
- blocks (`NODE_ITER`)
- constant paths and ranges
- rescue/ensure basic structure

## Tests

`tests_phase7.cpp` builds portable ASTs for:

- assignment + if/else
- class + method + infix operator
- optional method argument

The generated `phase7_sample_recovered.rb` is checked with `ruby -c` by the
build script when Ruby is available.

A CLI fixture (`phase7_nil_ast.bin`) also verifies the full portable
`MemoryStream -> Decoder -> NodeDecoder -> RubySourceWriter` path.

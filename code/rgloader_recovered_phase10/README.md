# RGLoader portable recovery

Current milestone: **Phase 7**.

The project now contains a portable parser for the recovered RGLoader binary
formats, a fail-closed loader pipeline, AST JSON/text exporters, and a Ruby 1.8
AST-to-source pretty-printer.

Start with:

- `README_PHASE7.md`
- `SEMANTIC_MAP_PHASE7.md`
- `PHASE7_NOTES.md`

Earlier phase notes remain in the directory for traceability.

## Phase 8 update

See `README_PHASE8.md`. The Ruby source decompiler now handles dynamic
literals, op-assignment, corrected multiple assignment, chained rescue clauses,
and conservative operator precedence.

## Phase 9

See `README_PHASE9.md` for the newest AST-to-Ruby additions: regex match nodes,
backrefs, block-pass calls, flip-flop conditions, END blocks, and internal
ATTRSET handling.

## Phase 10

See `README_PHASE10.md`. Phase 10 corrects ALIAS/UNDEF fitem handling, adds the
`OPT_N` loop wrapper, post-test loop recovery, CREF/DMETHOD/BMETHOD handling and
a conservative source-cleanup pass.

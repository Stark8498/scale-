# Phase 11 — decompiler completeness

Adds source-level recovery for rescue modifier and explicit handling of Ruby 1.8 runtime-only NODE_METHOD, NODE_FBODY, NODE_CFUNC, NODE_IFUNC, NODE_MEMO, and NODE_ALLOCA.

- METHOD/FBODY are wrappers and are unwrapped to their body.
- CFUNC/IFUNC/ALLOCA/MEMO cannot represent original Ruby syntax; the decompiler emits visible `__rgloader_*` markers rather than inventing source.
- `lhs rescue rhs` is recognized only for the exact parser shape `NEW_RESCUE(lhs, NEW_RESBODY(0,rhs,0), 0)`.
- Validation/license behavior is unchanged and fail-closed.

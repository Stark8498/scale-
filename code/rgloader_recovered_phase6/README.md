# RGLoader portable reconstruction

Current milestone: **Phase 6**.

Start with:

- `README_PHASE6.md` — current architecture and usage
- `PHASE6_NOTES.md` — integration and validation-boundary notes
- `portable_rgloader.hpp/.cpp` — unified portable loader
- `ast_export.hpp/.cpp` — JSON/text AST export
- `ast_dump.cpp` — decoded-payload inspection CLI

Earlier reverse-engineering notes remain in the directory for traceability.

The reconstruction is intended for authorized format analysis/interoperability.
License/machine-binding validation is not converted into a bypass path.

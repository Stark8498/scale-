# Phase 12 — validation corpus and assembly consistency

This phase does not attempt key discovery or validation bypass. It validates the recovered implementation using:

1. A corpus runner for already-authorized/already-decoded AST payloads.
2. `ruby -c` syntax validation of recovered source.
3. A static symbol-consistency check against the original `rgloader.mingw.asm` disassembly.
4. A deterministic decoded fixture (`fixtures/nil_ast.bin`) used as a smoke test.

When real authorized payloads are available, place their decoded AST payloads in a directory and run `corpus_validate.py` against that directory.

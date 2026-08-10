# RGLoader portable reconstruction — Phase 15

Phase 15 is the cumulative release of the Phase 1–15 reconstruction work.

## Build

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
ctest --test-dir build --output-on-failure
```

## Main tools

```bash
build/rgloader-ruby-decompile decoded_ast_payload.bin > recovered.rb
build/rgloader-ast-dump decoded_ast_payload.bin --json
build/rgloader-inspect inspect-outer base64_container.txt
```

`rgloader-ruby-decompile` expects an authorized/already-decoded AST payload. The integrated `PortableRGLoader` remains fail-closed and requires caller validation by default.

See `FINAL_STATUS.md`, `SECURITY.md`, `HARDENING_FINDINGS_PHASE15.md`, and `TEST_RESULTS_PHASE15.txt`.

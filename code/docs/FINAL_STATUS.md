# RGLoader reconstruction — Phase 15 final status

## Completed

1. Blowfish buffer encrypt/decrypt reconstruction and context model.
2. Memory stream reconstruction.
3. Base64, checksums, primitive decode helpers.
4. NRV2B-style decompressor reconstruction.
5. Ruby 1.8 VALUE decoder and portable VALUE model.
6. Ruby 1.8 NODE descriptor parser and recursive portable AST.
7. Unified fail-closed C++ pipeline.
8. AST JSON/text exporter.
9. Ruby source decompiler with broad Ruby 1.8 NODE coverage and source cleanup.
10. Rescue modifier and internal method-wrapper handling.
11. Corpus/syntax validation tooling and assembly symbol consistency checks.
12. CMake static library + CLI packaging.
13. Ruby companion wire-format implementation.
14. Size limits, sanitizer support, fuzz-smoke harness and security documentation.

## Known non-recoverable / partial information

- Original comments, whitespace, quote choices and some modifier-vs-block syntax are lost in Ruby AST.
- Native C function pointer names (`NODE_CFUNC`/`NODE_IFUNC`) cannot be reconstructed from serialized AST alone.
- Runtime metadata nodes (`MEMO`, `ALLOCA`, some CREF/DMETHOD/BMETHOD details) do not correspond 1:1 to original Ruby syntax.
- Real commercial payload validation requires authorized decoded fixtures; none are bundled.
- License/machine-binding bypass logic is intentionally not implemented.

## Primary commands

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
ctest --test-dir build --output-on-failure

build/rgloader-ruby-decompile decoded_ast_payload.bin > recovered.rb
build/rgloader-ast-dump decoded_ast_payload.bin --json
build/rgloader-inspect inspect-outer container.txt
```

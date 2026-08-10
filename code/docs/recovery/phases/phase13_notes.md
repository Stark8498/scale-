# Phase 13 — final C++ library/CLI packaging

Adds a standard CMake build with a static `rgloader_portable` library and three tools:

- `rgloader-ruby-decompile`: decoded AST payload -> recovered Ruby source.
- `rgloader-ast-dump`: decoded AST payload -> portable AST JSON/text.
- `rgloader-inspect inspect-outer`: parse the Base64 outer envelope without decrypting or bypassing validation.

The full `PortableRGLoader` API remains fail-closed: validation is required by default and key acquisition is caller-provided only after successful validation.

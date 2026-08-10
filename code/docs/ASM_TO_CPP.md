# Mapping: `rgloader32.mingw.x64.asm` → C++

`rgloader32.mingw.x64.asm` is a disassembly of the complete Ruby native extension. It therefore does **not** correspond to one C++ source file. The recovered high-level implementation is split by responsibility.

| Assembly responsibility / symbol | Recovered C++ |
|---|---|
| `_rgloader_load` orchestration | `src/core/portable_rgloader.cpp` |
| outer Base64/container header | `src/format/outer_format.cpp`, `src/codec/base64.cpp` |
| memory stream helpers | `src/io/mstream.cpp` |
| `__decode_char`, `__decode_long`, string/ID helpers | `src/format/decode.cpp` |
| `__decode_value` | `src/ast/value_decoder.cpp` |
| `__decode_node` | `src/ast/node_decoder.cpp`, `src/ast/node_schema.cpp` |
| `_bf_encrypt_buffer` / Blowfish core | `src/crypto/blowfish.cpp` |
| Blowfish context setup | `src/crypto/blowfish_init.cpp` |
| recovered decrypt path | `src/crypto/blowfish_decrypt.cpp` |
| checksum helpers | `src/crypto/checksum.cpp` |
| `_lzss_decompress` (NRV2B-like stream) | `src/codec/lzss_nrv2b.cpp` |
| AST dump/export added during recovery | `src/ast/ast_export.cpp` |
| AST → readable Ruby added during recovery | `src/ast/ruby_source.cpp` |

The last two modules are analysis/recovery tooling; they are not claimed to have existed as standalone functions in the original native binary.

## Important scope note

Validation/license-related behavior remains fail-closed. This project does not add a path that converts an invalid license/validation result into a valid one.

# RGLoader recovered high-level code — phase 1

Recovered from the public `rgloader_asm` disassembly in the referenced repository.

## Completed

- `blowfish.hpp` / `blowfish.cpp`
  - Recovered `_bf_encrypt_buffer`.
  - Context layout: `P[18] + S[4][256]`.
  - 16-round Blowfish block encryption.
  - In-place CBC-style chaining with zero initial chaining value.
  - Preserves the x86 byte-order behavior using explicit byte swaps.

- `blowfish.rb`
  - Readable Ruby translation of the same recovered encryption behavior.

- `mstream.hpp` / `mstream.cpp`
  - Recovered `mstream_create[_ex]`, `mstream_open[_ex]`, `mstream_close`,
    `mstream_close_nofree`, `mstream_write`, `mstream_read`, `mstream_skip`,
    and `mstream_reopen`.
  - Allocation grows in 0x400-byte chunks as in the assembly.

- `demo.cpp`
  - Build/link smoke test for the recovered Blowfish routine.

## Verification performed

Both C++ implementation units compile successfully with:

```bash
g++ -std=c++17 -Wall -Wextra -pedantic -c blowfish.cpp
g++ -std=c++17 -Wall -Wextra -pedantic -c mstream.cpp
```

The Ruby translation passes `ruby -c` syntax validation.

## Not yet recovered in this phase

- `_lzss_decompress`
- `_bf_decrypt_buffer`
- `_bf_init`
- Base64 helpers
- `decode_char`, `decode_long`, `decode_str`, `decode_value`, `decode_node`
- `_rgloader_load`
- license-specific routines

The isolated `bf_encrypt_function.asm` and `lzss_decompress_function.asm` files in
this repository are truncated; the complete function bodies are present in the
larger `rgloader.mingw.asm`, which should be used as the source for further recovery.

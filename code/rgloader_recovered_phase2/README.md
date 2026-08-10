# RGLoader recovery - Phase 2

This folder continues the high-level reconstruction of the public `rgloader_asm`
disassembly.

## Added in Phase 2

- `blowfish_decrypt.cpp` - recovered `_bf_decrypt_buffer` behavior, including CBC-style chaining with zero IV.
- `blowfish_init.cpp` - high-level equivalent of `_bf_init`; uses OpenSSL's standard Blowfish key schedule and copies the state into the recovered `P[18] + S[4][256]` layout.
- `base64.cpp/.hpp` - recovered Base64 decoded-size and decoding behavior.
- `decode.cpp/.hpp` - high-level `decode_char`, `decode_long`, allocated string and zero-copy string parsing.
- `lzss_nrv2b.cpp/.hpp` - reconstruction of `_lzss_decompress`. The symbol says LZSS, but its control flow matches the UCL NRV2B family. RGLoader adds/uses a 4-byte big-endian output-size header and 16-bit MSB-first control words.
- `checksum.cpp/.hpp` - recovered `__crc32` / `__crc32nl`. These names are misleading: the implementation is add-byte then rotate-left-one, not standard CRC-32.
- Phase 1 `blowfish.cpp`, `mstream.cpp/.hpp` are included so this directory builds standalone.

## Build and test

```bash
g++ -std=c++17 -Wall -Wextra -pedantic \
  blowfish.cpp blowfish_decrypt.cpp blowfish_init.cpp \
  base64.cpp decode.cpp lzss_nrv2b.cpp checksum.cpp mstream.cpp tests.cpp \
  -lcrypto -o phase2_tests

./phase2_tests
```

OpenSSL 3 emits a deprecation warning for the legacy Blowfish API; that does not
affect the recovered state layout or the test. A later phase can replace the
OpenSSL initializer with embedded canonical Blowfish constants if a dependency-
free build is desired.

## Confidence notes

- **High confidence:** `decode_char`, `decode_long`, Base64 grouping/padding,
  Blowfish context layout, CBC zero-IV chaining, the two checksum functions.
- **High confidence:** NRV2B family identification (`last_m_off`, variable match
  offset, `0xD00` length adjustment, overlapping look-behind copy).
- **Medium/high confidence:** exact RGLoader NRV2B framing. The 4-byte big-endian
  decompressed length and 16-bit MSB-first refill are directly visible in the
  x86 function. The implementation intentionally adds bounds checks that the
  original optimized assembly largely lacks.

## Scope

This phase reconstructs generic decoding, compression and cipher primitives for
interoperability/research. It does not implement code that changes an invalid
license into a valid one or bypasses license checks.

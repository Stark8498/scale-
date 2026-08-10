# Phase 14 — Ruby high-level companion implementation

Adds `ruby_portable/rgloader_portable.rb`, an independent Ruby implementation of the safest/high-confidence wire-format layers:

- memory stream and little-endian primitive decoder;
- `decode_id`;
- basic Ruby 1.8 VALUE cases (nil/true/false/undef/fixnum/string/symbol/bignum/class);
- NODE descriptor/schema inspection;
- Base64 outer-envelope parsing;
- fail-closed validation gate.

Complex NODE recursion, Blowfish, NRV2B and advanced VALUE decoding remain canonical in the C++ implementation. The Ruby port explicitly raises for unsupported cases rather than guessing or exposing a validation bypass.

# Hardening finding fixed in Phase 15

Deterministic malformed-input fuzzing exposed a resource-exhaustion bug in the reconstructed high-level decoder: `Decoder::decode_id()` and `decode_lstring()` allocated `len + 1` bytes before proving that the input stream actually contained that many bytes. A four-byte hostile length could therefore request a very large allocation from a tiny input.

Phase 15 fixes this by:

- adding configurable `max_id_bytes` and `max_string_bytes` limits;
- checking stream position/remaining bytes before allocation;
- retaining the existing allocation/stream error state model;
- adding a regression test with a 0x10000000 declared ID length in a four-byte input.

After the fix, the ASan/UBSan batch harness completes 2,000 deterministic malformed cases without sanitizer failure.

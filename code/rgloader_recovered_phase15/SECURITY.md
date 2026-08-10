# Security model

The project is a defensive/compatibility reconstruction of the high-confidence RGLoader wire format and Ruby 1.8 AST structures.

## Fail-closed properties

- `PortableRGLoaderOptions::require_validation` defaults to `true`.
- No built-in license forgery, machine-binding bypass, key discovery, brute force, or `skip_validation` option exists.
- A key provider is invoked only after a caller validator returns `valid`.
- Ruby companion `Pipeline` also requires validation by default.

## Input hardening

- Outer Base64, decoded-container, extension-0x80, and payload sizes have configurable limits.
- NODE count, recursion depth, local-table size, strings, bignum limbs, and object ivars are bounded.
- Phase 15 includes ASan/UBSan and deterministic malformed-input smoke fuzzing.

## Remaining risks

- The format was reconstructed from disassembly and can contain version-specific behavior not represented in available fixtures.
- The Blowfish initializer currently uses OpenSSL's deprecated low-level `BF_set_key` API; this is a maintenance warning, not a correctness failure in the current test environment.

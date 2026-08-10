# Phase 6 notes

## Goal

Phase 6 is an integration phase rather than a new attempt to infer hidden
license semantics. It makes the previously recovered wire-format components
usable through a coherent API while preserving an authorization boundary.

## Fail-closed validation contract

`PortableRGLoaderOptions::require_validation` defaults to `true`.

Protected processing cannot continue when:

- no `ValidationCallback` exists;
- the callback returns `unavailable`;
- the callback returns `invalid`.

Blowfish decryption additionally requires a `KeyProvider`, which is invoked
only after validation succeeds. Phase 6 intentionally contains no key search,
patching, emulation of a successful license result, or automatic validation
fallback.

## Explicit transforms

`PayloadTransform` is an ordered vector. This is deliberate because the exact
product-level meaning of every outer header option remains partly unproven.
The portable layer therefore does not map an unknown bit/tag to a crypto or
compression stage by guesswork.

Supported stages:

- `blowfish_decrypt`
- `nrv2b_decompress`

## AST root

The integration API supports either:

- `RootKind::node`: call `NodeDecoder::decode_node()`
- `RootKind::value`: call the `ValueDecoder` owned by a `NodeDecoder`, keeping
  VALUE <-> NODE recursion connected.

## Exporters

`ast_export.cpp` serializes the portable model rather than raw Ruby 1.8
pointers. It emits semantic field kinds such as `id`, `raw_u32`, `local_table`,
`global_entry_from_u1`, nested `value`, and nested `node`.

The exporter has its own maximum-depth guard in addition to decoder limits.

## CLI boundary

`ast_dump` consumes an already-decoded AST payload and does not expose a
`--skip-validation`, `--force-valid`, key-extraction, or protected-container
unlock option. Full protected loading is available only through the API with a
caller-supplied legitimate validator/key provider.

## Regression status

The Phase 6 suite verifies:

1. missing validation fails closed;
2. invalid validation fails closed;
3. validated untransformed payload reaches NODE decode;
4. validated NRV2B payload reaches NODE decode;
5. validated Blowfish -> NRV2B payload reaches NODE decode;
6. Blowfish cannot run without a post-validation key provider;
7. JSON/text exporters contain decoded node metadata.

All Phase 2-5 regression suites are also run by `build_and_test.sh`.

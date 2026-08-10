# RGLoader portable recovery — Phase 6

Phase 6 turns the recovered pieces into a single fail-closed portable pipeline
and adds AST exporters.

## New components

- `portable_rgloader.hpp/.cpp`
  - Base64 outer-envelope parsing
  - caller-provided validation gate
  - caller-provided validated key provider
  - explicit Blowfish / NRV2B transform sequence
  - NODE or VALUE root decoding
- `ast_export.hpp/.cpp`
  - recursive JSON export
  - recursive human-readable text export
- `ast_dump.cpp`
  - CLI for **already-authorized / already-transformed AST payloads**
- `tests_phase6.cpp`
  - validation fail-closed tests
  - direct AST pipeline
  - NRV2B pipeline
  - Blowfish -> NRV2B -> AST pipeline
  - exporter tests

## Portable pipeline

```text
Base64 text
   |
   v
OuterContainer
   |
   v
ValidationCallback  ---- invalid/unavailable ---> STOP
   |
   | valid
   v
explicit transform list
   |
   +--> Blowfish decrypt -> KeyProvider required
   |
   +--> NRV2B decompress
   |
   v
MemoryStream / Decoder
   |
   +--> NodeDecoder  -> PortableNodeRef
   |
   +--> ValueDecoder -> PortableValue
   |
   v
JSON / text exporter
```

No transform order is guessed. No key is auto-discovered. The protected path
fails closed unless a caller validator returns `ValidationDecision::valid`.

## API example

```cpp
rgloader::PortableRGLoaderOptions opt;

opt.validator = [](const rgloader::OuterContainer& c) {
    // Call the legitimate validation mechanism for your environment.
    return rgloader::ValidationDecision::valid;
};

opt.key_provider = [](const rgloader::OuterContainer& c)
    -> std::optional<std::vector<std::uint8_t>> {
    // Return a key only after successful legitimate validation.
    return obtain_authorized_key(c);
};

opt.transforms = {
    rgloader::PayloadTransform::blowfish_decrypt,
    rgloader::PayloadTransform::nrv2b_decompress
};

opt.root_kind = rgloader::RootKind::node;
opt.node_options.current_source_file = "plugin.rb";
opt.node_options.format_version = 5;

rgloader::PortableRGLoader loader(opt);
auto result = loader.load_base64(encoded);

if (!result.ok()) {
    std::cerr << rgloader::portable_load_error_name(result.error)
              << ": " << result.message << "\n";
    return;
}

std::cout << rgloader::ast_to_json(*result.root_node);
```

## `ast_dump` CLI

The CLI deliberately starts *after* protected-container validation/decryption.
It is useful for inspecting a payload you are authorized to decode:

```bash
./ast_dump decoded_ast_payload.bin --json --source plugin.rb --format-version 5
./ast_dump decoded_ast_payload.bin --text --source plugin.rb
./ast_dump decoded_value_payload.bin --json --value-root
```

Example output:

```json
{
  "kind": "node",
  "node_type": "NIL",
  "node_type_code": 91,
  "line": 7,
  "file": "demo.rb",
  "descriptor_raw": 2147483648,
  "serialized_flags": 3856384,
  "u1": null,
  "u2": null,
  "u3": null
}
```

## Build and tests

```bash
./build_and_test.sh
```

Expected:

```text
phase6 tests: OK
phase5 tests: OK
phase4 tests: OK
phase3 tests: OK
phase2 tests: OK
```

OpenSSL 3.x may warn that `BF_set_key` is deprecated. This does not currently
fail the recovered Blowfish tests.

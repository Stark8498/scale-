# RGLoader portable recovery — Phase 7

Phase 7 adds Ruby source recovery on top of the portable AST produced by the
previous phases.

## Build and test

```bash
./build_and_test.sh
```

Expected summary:

```text
phase7 tests: OK
Syntax OK
phase6 tests: OK
phase5 tests: OK
phase4 tests: OK
phase3 tests: OK
phase2 tests: OK
```

## Convert a decoded AST payload to Ruby

```bash
./ruby_decompile decoded_ast_payload.bin > recovered.rb
```

With metadata:

```bash
./ruby_decompile decoded_ast_payload.bin \
  --source curic_scale.rb \
  --format-version 5 \
  --line-comments \
  > recovered.rb
```

For a serialized VALUE root:

```bash
./ruby_decompile payload.bin --value-root
```

The CLI intentionally begins at the decoded AST boundary. It does not contain
switches to skip license validation or discover protected keys.

## Library API

```cpp
#include "ruby_source.hpp"

RubySourceOptions options;
options.emit_line_comments = true;

std::string source = ast_to_ruby(root_node, options);
```

For raw numeric Ruby IDs, callers with an authorized symbol map can provide:

```cpp
options.id_resolver = [](std::uint32_t raw)
    -> std::optional<std::string> {
    // lookup raw in a trusted ID table
    return std::nullopt;
};
```

See `SEMANTIC_MAP_PHASE7.md` for currently implemented NODE semantics and
`PHASE7_NOTES.md` for fidelity limitations.

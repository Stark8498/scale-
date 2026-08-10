# Architecture

The recovered loader is a **pipeline of independent decoders**. Each stage reads
one well-defined wire format and hands bytes (or a portable object tree) to the
next; no stage knows about licensing, and no stage guesses what the previous one
should have done.

```
Base64 text
   │  src/codec/base64.cpp
   ▼
outer container: tag stream terminated by 0xFF, then a payload
   │  src/format/outer_format.cpp   ← header
   │  src/io/mstream.cpp            ← the cursor every reader shares
   ▼
OuterContainer { header, payload }
   │
   │  src/core/portable_rgloader.cpp orchestrates from here:
   │    1. validator      → must return `valid`, or the load stops
   │    2. key_provider   → only consulted after validation succeeds
   │    3. transforms     → explicit, ordered, never auto-detected
   ▼
transforms, in the order the caller listed them
   ├─ blowfish_decrypt   src/crypto/blowfish.cpp, blowfish_init.cpp, blowfish_decrypt.cpp
   └─ nrv2b_decompress   src/codec/lzss_nrv2b.cpp
   │
   ▼
plaintext AST payload
   │  src/format/decode.cpp   ← char/long/ID/length-prefixed-string primitives
   ▼
Ruby 1.8 serialization
   ├─ VALUE tags   src/ast/value_decoder.cpp   → PortableValue
   └─ NODE tree    src/ast/node_decoder.cpp    → PortableNodeRef
                   src/ast/node_schema.cpp     ← which slots a descriptor selects
   │
   ▼
consumers
   ├─ src/ast/ast_export.cpp   → JSON / text        (rgloader-ast-dump)
   └─ src/ast/ruby_source.cpp  → readable Ruby       (rgloader-ruby-decompile)
```

`docs/recovery/RGLOADER_FLOW.md` gives the byte-level grammar for the outer tag
stream and the node descriptor; `docs/ASM_TO_CPP.md` maps each file above back to
the assembly responsibility it was recovered from.

## The two invariants worth knowing

**Nothing is auto-detected.** `PortableRGLoaderOptions::transforms` is a list the
caller supplies. The original binary chose its transforms from a runtime table
that is not in the text-only disassembly, so guessing here would be fabrication
dressed up as recovery. A caller that asks for the wrong stage order gets
`transform_failed`, not a silent fallback.

**Every stage fails closed.** `require_validation` defaults to `true` and there is
no code path from "validator unavailable" or "validator said invalid" to a decoded
AST — those are `validation_required` and `validation_failed`. The key provider is
only ever consulted *after* validation succeeds. This is a deliberate boundary,
not an oversight; see `docs/SECURITY.md`.

## Where the bytes are counted

`src/io/mstream.cpp` is the only place that advances a cursor, which is what makes
the size limits enforceable in one place. Phase 15 found the bug that motivated
this: `decode_id()` and `decode_lstring()` used to allocate `len + 1` bytes from a
hostile four-byte length *before* asking the stream whether that many bytes
existed. Limits (`max_id_bytes`, `max_string_bytes`) and a remaining-bytes check
now precede every allocation — `docs/HARDENING.md` has the detail.

## Layers that are recovery tooling, not recovered code

`src/ast/ast_export.cpp` and `src/ast/ruby_source.cpp` were written *during* the
recovery to make the AST readable. They do not correspond to functions that
existed in the original native binary, and `docs/ASM_TO_CPP.md` says so. Treat
their output as an interpretation: a serialized Ruby 1.8 AST has already lost
comments, whitespace, quote style, and some modifier-vs-block distinctions, so the
printer chooses one legal spelling rather than recovering the original one.

## The Ruby port

`ruby/rgloader_portable.rb` reimplements the *wire format* — outer container,
node schema, value decoding — in Ruby, as an independent oracle for the C++. It
deliberately does not implement the crypto stages. It uses endless method
definitions, so it needs Ruby 3.0 or newer.

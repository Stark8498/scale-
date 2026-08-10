#pragma once

#include "rgloader/decode.hpp"
#include "rgloader/value_model.hpp"

#include <cstddef>
#include <functional>
#include <optional>
#include <string>

namespace rgloader {

// Optional hook for Phase 5, where T_NODE can be decoded into a portable AST.
using NodeDecodeHook = std::function<std::optional<PortableNodeRef>(Decoder&)>;

class ValueDecoder {
public:
    explicit ValueDecoder(Decoder& decoder, NodeDecodeHook node_hook = {});

    std::optional<PortableValue> decode_value();

    std::size_t max_string_bytes = 64u * 1024u * 1024u;
    std::size_t max_bignum_limbs = 1u * 1024u * 1024u;
    std::size_t max_object_ivars = 1u * 1024u * 1024u;

private:
    std::optional<std::string> decode_counted_cstring(bool allow_empty = true);
    std::optional<PortableValue> decode_string_value();
    std::optional<PortableValue> decode_regexp_value();
    std::optional<PortableValue> decode_float_value();
    std::optional<PortableValue> decode_bignum_value();
    std::optional<PortableValue> decode_symbol_value();
    std::optional<PortableValue> decode_class_value();
    std::optional<PortableValue> decode_object_value();

    Decoder& d_;
    NodeDecodeHook node_hook_;
};

} // namespace rgloader

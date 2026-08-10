#include "rgloader/node_schema.hpp"

namespace rgloader {
namespace {
NodeFieldEncoding field1_encoding(std::uint32_t d) noexcept {
    switch (d & 0x0Fu) {
        case 0x0: return NodeFieldEncoding::none;
        case 0x1: return NodeFieldEncoding::node;
        case 0x2: return NodeFieldEncoding::id;
        case 0x3: return NodeFieldEncoding::value;
        case 0x5: return NodeFieldEncoding::local_table;
        default:  return NodeFieldEncoding::unknown;
    }
}
NodeFieldEncoding field2_encoding(std::uint32_t d) noexcept {
    switch (d & 0xF0u) {
        case 0x00: return NodeFieldEncoding::none;
        case 0x10: return NodeFieldEncoding::node;
        case 0x20: return NodeFieldEncoding::id;
        case 0x30: return NodeFieldEncoding::value;
        case 0x40: return NodeFieldEncoding::raw_long;
        default:   return NodeFieldEncoding::unknown;
    }
}
NodeFieldEncoding field3_encoding(std::uint32_t d) noexcept {
    switch (d & 0xF00u) {
        case 0x000: return NodeFieldEncoding::none;
        case 0x100: return NodeFieldEncoding::node;
        case 0x200: return NodeFieldEncoding::id;
        case 0x300: return NodeFieldEncoding::value;
        case 0x400: return NodeFieldEncoding::raw_long;
        case 0x500: return NodeFieldEncoding::global_entry_from_field1;
        case 0x600: return NodeFieldEncoding::raw_long;
        default:    return NodeFieldEncoding::unknown;
    }
}
} // namespace

NodeSchema inspect_node_schema(std::uint32_t descriptor,
                               std::uint32_t serialized_flags) noexcept {
    NodeSchema s;
    s.descriptor = descriptor;
    s.serialized_flags = serialized_flags;
    if (descriptor == 0u) {
        s.sentinel = NodeSentinel::null_node;
        return s;
    }
    if (descriptor == 1u) {
        s.sentinel = NodeSentinel::immediate_one;
        return s;
    }
    if (descriptor == 0xffffffffu) {
        s.sentinel = NodeSentinel::immediate_minus1;
        return s;
    }
    s.node_type = static_cast<std::uint8_t>((serialized_flags >> 11u) & 0xffu);
    s.field1 = field1_encoding(descriptor);
    s.field2 = field2_encoding(descriptor);
    s.field3 = field3_encoding(descriptor);
    return s;
}

const char* node_field_encoding_name(NodeFieldEncoding e) noexcept {
    switch (e) {
        case NodeFieldEncoding::none: return "none";
        case NodeFieldEncoding::node: return "node";
        case NodeFieldEncoding::id: return "id";
        case NodeFieldEncoding::value: return "value";
        case NodeFieldEncoding::raw_long: return "raw_long";
        case NodeFieldEncoding::local_table: return "local_table";
        case NodeFieldEncoding::global_entry_from_field1: return "global_entry_from_field1";
        case NodeFieldEncoding::unknown: return "unknown";
    }
    return "unknown";
}

} // namespace rgloader

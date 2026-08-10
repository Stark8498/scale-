#pragma once

#include <cstdint>

namespace rgloader {

enum class NodeSentinel {
    normal,
    null_node,        // descriptor == 0
    immediate_one,    // descriptor == 1
    immediate_minus1  // descriptor == 0xffffffff
};

enum class NodeFieldEncoding {
    none,
    node,
    id,
    value,
    raw_long,
    local_table,
    global_entry_from_field1,
    unknown
};

struct NodeSchema {
    std::uint32_t descriptor = 0;
    std::uint32_t serialized_flags = 0;
    NodeSentinel sentinel = NodeSentinel::normal;
    std::uint8_t node_type = 0; // recovered as (serialized_flags >> 11) & 0xff
    NodeFieldEncoding field1 = NodeFieldEncoding::none;
    NodeFieldEncoding field2 = NodeFieldEncoding::none;
    NodeFieldEncoding field3 = NodeFieldEncoding::none;
};

NodeSchema inspect_node_schema(std::uint32_t descriptor,
                               std::uint32_t serialized_flags = 0) noexcept;

const char* node_field_encoding_name(NodeFieldEncoding e) noexcept;

} // namespace rgloader

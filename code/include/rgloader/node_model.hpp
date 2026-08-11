#pragma once

#include "rgloader/ast_types.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/value_model.hpp"

#include <cstdint>
#include <optional>
#include <string>
#include <vector>

namespace rgloader {

enum class PortableNodeFieldKind {
    none,
    node,
    id,
    value,
    raw_long,
    local_table,
    global_entry_from_field1
};

struct PortableLocalTable {
    std::uint32_t serialized_count = 0;
    // Native Ruby 1.8 table layout is [count, '_', '~', user ids...].
    std::vector<DecodedId> user_ids;
};

struct PortableGlobalEntryRef {
    // Native decoder calls rb_global_entry(u1.id) without consuming bytes.
    std::optional<DecodedId> field1_id;
};

struct PortableNodeField {
    PortableNodeFieldKind kind = PortableNodeFieldKind::none;
    PortableNodeRef node;
    std::optional<DecodedId> id;
    PortableValuePtr value;
    std::uint32_t raw_long = 0;
    PortableLocalTable local_table;
    PortableGlobalEntryRef global_entry;
};

struct PortableNode {
    std::uint32_t descriptor_raw = 0;
    std::uint32_t descriptor = 0; // descriptor_raw & 0x7fffffff
    std::uint32_t serialized_flags = 0;
    std::uint8_t node_type = 0;
    std::uint32_t source_line = 0;
    std::string source_file;

    PortableNodeField u1;
    PortableNodeField u2;
    PortableNodeField u3;

    // Special serialized node types (0x44/0x65/0x67) do not use the generic
    // descriptor-nibble u1/u2/u3 layout; they read a fixed custom sequence.
    // Recovered from __decode_node (rgloader32.mingw.asm):
    //   0x65/0x67: 4 child nodes.
    //   0x44:      node,node, u32,u32, id,id,id, node,node,node,
    //              [if format_version>2 && node4!=null: id], byte,byte,byte.
    bool special = false;
    std::vector<PortableNodeRef> special_nodes;
    std::vector<DecodedId> special_ids;
    std::uint32_t special_word_a = 0;
    std::uint32_t special_word_b = 0;
    std::uint8_t special_flags = 0;
};

} // namespace rgloader

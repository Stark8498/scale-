#include "rgloader/node_decoder.hpp"

#include "rgloader/node_schema.hpp"
#include "rgloader/ruby18_node_types.hpp"

#include <memory>
#include <utility>

namespace rgloader {

NodeDecoder::NodeDecoder(Decoder& decoder, NodeDecoderOptions options)
    : d_(decoder),
      options_(std::move(options)),
      value_decoder_(d_, [this](Decoder&) { return this->decode_node(); }) {}

std::optional<PortableNodeRef> NodeDecoder::decode_node() {
    return decode_node_impl(0);
}

std::optional<PortableNodeRef> NodeDecoder::decode_node_impl(std::size_t depth) {
    if (depth > options_.max_depth) {
        d_.set_error(DecodeError::unsupported);
        return std::nullopt;
    }

    const std::uint32_t descriptor_raw = d_.decode_long();
    if (!d_.ok()) return std::nullopt;

    if (descriptor_raw == 0u) return PortableNodeRef::null();
    if (descriptor_raw == 1u) return PortableNodeRef::one();
    if (descriptor_raw == 0xffffffffu) return PortableNodeRef::minus_one();

    if (++node_count_ > options_.max_nodes) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }

    auto node = std::make_shared<PortableNode>();
    node->descriptor_raw = descriptor_raw;
    node->descriptor = descriptor_raw & 0x7fffffffu;
    node->serialized_flags = d_.decode_long();
    if (!d_.ok()) return std::nullopt;

    // Recovered from __decode_node (@0x65c86210): node_type = (flags >> 8) & 0x7f.
    // (Earlier RE used >>11 & 0xff, which mislabeled every node and made codegen
    //  emit the wrong node kind, e.g. root SCOPE printed as "retry".)
    node->node_type = static_cast<std::uint8_t>((node->serialized_flags >> 8u) & 0x7fu);
    // Ruby 1.8: NODE_LSHIFT = FL_USHIFT + 8 = 19. On the 32-bit binary,
    // the remaining 13 bits form the line field.
    node->source_line = (node->serialized_flags >> 19u) & 0x1fffu;
    node->source_file = options_.current_source_file;

    // Special serialized node types read a fixed custom sequence instead of the
    // generic descriptor-nibble u1/u2/u3 fields (recovered from __decode_node:
    // 0x65 @0x86653, 0x67 @0x86590, 0x44 @0x862af).
    const std::uint8_t nt = node->node_type;
    if (nt == 0x65u || nt == 0x67u) {
        node->special = true;
        for (int i = 0; i < 4; ++i) {
            auto n = decode_node_impl(depth + 1);
            if (!n || !d_.ok()) return std::nullopt;
            node->special_nodes.push_back(std::move(*n));
        }
        return PortableNodeRef::from_node(std::move(node));
    }
    if (nt == 0x44u) {
        node->special = true;
        auto rd_node = [&]() -> bool {
            auto n = decode_node_impl(depth + 1);
            if (!n || !d_.ok()) return false;
            node->special_nodes.push_back(std::move(*n));
            return true;
        };
        auto rd_id = [&]() -> bool {
            auto id = d_.decode_id();
            if (!id || !d_.ok()) return false;
            node->special_ids.push_back(std::move(*id));
            return true;
        };
        if (!rd_node() || !rd_node()) return std::nullopt;          // node1, node2
        node->special_word_a = d_.decode_long();
        node->special_word_b = d_.decode_long();                    // u32, u32
        if (!d_.ok()) return std::nullopt;
        if (!rd_id() || !rd_id() || !rd_id()) return std::nullopt;  // id1, id2, id3
        if (!rd_node() || !rd_node() || !rd_node()) return std::nullopt; // node3,4,5
        // format_version>2 && node4 (special_nodes[3]) present -> one more id
        if (options_.format_version > 2u &&
            node->special_nodes.size() >= 4u && node->special_nodes[3].is_node()) {
            if (!rd_id()) return std::nullopt;
        }
        node->special_flags = d_.decode_char();
        (void)d_.decode_char();
        (void)d_.decode_char();                                     // 3 flag bytes
        if (!d_.ok()) return std::nullopt;
        return PortableNodeRef::from_node(std::move(node));
    }

    if (!decode_field1(*node, depth + 1)) return std::nullopt;
    if (!decode_field2(*node, depth + 1)) return std::nullopt;
    if (!decode_field3(*node, depth + 1)) return std::nullopt;

    return PortableNodeRef::from_node(std::move(node));
}

bool NodeDecoder::decode_local_table(PortableNodeField& field) {
    const std::uint32_t count = d_.decode_long();
    if (!d_.ok()) return false;
    if (count > options_.max_local_ids) {
        d_.set_error(DecodeError::allocation);
        return false;
    }

    field.kind = PortableNodeFieldKind::local_table;
    field.local_table.serialized_count = count;
    if (count == 0) return true;

    // Recovered from __decode_node local-table path (@0x65c8697c):
    // rb_ast_new_local_table(count) then a loop `for (i=0; i<count; i++)`
    // reading __decode_id into table[i]. i.e. it consumes EXACTLY `count`
    // ids from the stream — NOT count-2. (The earlier count-2 assumption
    // under-read 2 ids per table and desynced every SCOPE/method.)
    field.local_table.user_ids.reserve(count);
    for (std::uint32_t i = 0; i < count; ++i) {
        auto id = d_.decode_id();
        if (!id || !d_.ok()) return false;
        field.local_table.user_ids.push_back(std::move(*id));
    }
    return true;
}

bool NodeDecoder::decode_field1(PortableNode& node, std::size_t depth) {
    switch (node.descriptor & 0x0fu) {
        case 0x0:
            return true;
        case 0x1: {
            auto n = decode_node_impl(depth);
            if (!n) return false;
            node.u1.kind = PortableNodeFieldKind::node;
            node.u1.node = std::move(*n);
            return true;
        }
        case 0x2: {
            auto id = d_.decode_id();
            if (!id) return false;
            node.u1.kind = PortableNodeFieldKind::id;
            node.u1.id = std::move(*id);
            return true;
        }
        case 0x3: {
            auto v = value_decoder_.decode_value();
            if (!v) return false;
            node.u1.kind = PortableNodeFieldKind::value;
            node.u1.value = std::make_shared<PortableValue>(std::move(*v));
            return true;
        }
        case 0x5:
            return decode_local_table(node.u1);
        default:
            // __decode_node field1 dispatch (@0x65c860f0): only 1/2/3/5 consume
            // bytes; any other nibble is treated as an absent field (no-op).
            return true;
    }
}

bool NodeDecoder::decode_field2(PortableNode& node, std::size_t depth) {
    switch (node.descriptor & 0xf0u) {
        case 0x00:
            return true;
        case 0x10: {
            auto n = decode_node_impl(depth);
            if (!n) return false;
            node.u2.kind = PortableNodeFieldKind::node;
            node.u2.node = std::move(*n);
            return true;
        }
        case 0x20: {
            auto id = d_.decode_id();
            if (!id) return false;
            node.u2.kind = PortableNodeFieldKind::id;
            node.u2.id = std::move(*id);
            return true;
        }
        case 0x30: {
            auto v = value_decoder_.decode_value();
            if (!v) return false;
            node.u2.kind = PortableNodeFieldKind::value;
            node.u2.value = std::make_shared<PortableValue>(std::move(*v));
            return true;
        }
        case 0x40:
            node.u2.kind = PortableNodeFieldKind::raw_long;
            node.u2.raw_long = d_.decode_long();
            return d_.ok();
        default:
            // field2 dispatch: nibble not in {0x10,0x20,0x30,0x40} => absent.
            return true;
    }
}

// Real ARRAY/list node_type is 0x2b (recovered from __decode_node @0x868ea:
// (flags>>8)&0x7f == 0x2b). The chain continues into u3 while the just-decoded
// node is itself an 0x2b list node.
static constexpr std::uint8_t RG_ARRAY_TYPE = 0x2bu;   // list/ARRAY
static constexpr std::uint8_t RG_ARRAY_TYPE2 = 0x2du;  // second list-shaped type

bool NodeDecoder::decode_array_tail_chain(PortableNodeRef& first, std::size_t depth) {
    PortableNodeRef* current_ref = &first;
    while (current_ref->is_node() &&
           current_ref->ptr->node_type == RG_ARRAY_TYPE) {
        auto next = decode_node_impl(depth);
        if (!next) return false;
        current_ref->ptr->u3.kind = PortableNodeFieldKind::node;
        current_ref->ptr->u3.node = std::move(*next);
        current_ref = &current_ref->ptr->u3.node;
    }
    return true;
}

bool NodeDecoder::decode_field3(PortableNode& node, std::size_t depth) {
    switch (node.descriptor & 0xf00u) {
        case 0x000:
            return true;
        case 0x100: {
            auto n = decode_node_impl(depth);
            if (!n) return false;
            node.u3.kind = PortableNodeFieldKind::node;
            node.u3.node = std::move(*n);

            // __decode_node field3-node branch (@0x868c4): when format_version>4
            // and THIS node is a list node (node_type 0x2b or 0x2d) and the child
            // just decoded is an 0x2b list node, keep decoding nodes into each
            // child's u3 to rebuild the list spine.
            if (options_.format_version > 4 &&
                (node.node_type == RG_ARRAY_TYPE || node.node_type == RG_ARRAY_TYPE2) &&
                node.u3.node.is_node() &&
                node.u3.node.ptr->node_type == RG_ARRAY_TYPE) {
                if (!decode_array_tail_chain(node.u3.node, depth)) return false;
            }
            return true;
        }
        case 0x200: {
            auto id = d_.decode_id();
            if (!id) return false;
            node.u3.kind = PortableNodeFieldKind::id;
            node.u3.id = std::move(*id);
            return true;
        }
        case 0x300: {
            auto v = value_decoder_.decode_value();
            if (!v) return false;
            node.u3.kind = PortableNodeFieldKind::value;
            node.u3.value = std::make_shared<PortableValue>(std::move(*v));
            return true;
        }
        case 0x400:
        case 0x600:
            node.u3.kind = PortableNodeFieldKind::raw_long;
            node.u3.raw_long = d_.decode_long();
            return d_.ok();
        case 0x500:
            node.u3.kind = PortableNodeFieldKind::global_entry_from_field1;
            if (node.u1.id) node.u3.global_entry.field1_id = node.u1.id;
            return true;
        default:
            // field3 dispatch: unknown nibble => absent field.
            return true;
    }
}

} // namespace rgloader

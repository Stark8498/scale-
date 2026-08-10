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

    node->node_type = static_cast<std::uint8_t>((node->serialized_flags >> 11u) & 0xffu);
    // Ruby 1.8: NODE_LSHIFT = FL_USHIFT + 8 = 19. On the 32-bit binary,
    // the remaining 13 bits form the line field.
    node->source_line = (node->serialized_flags >> 19u) & 0x1fffu;
    node->source_file = options_.current_source_file;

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

    // The native table writes two reserved IDs ('_'=0x5f and '~'=0x7e), then
    // decodes user IDs for indices 3..count inclusive. No bytes are consumed
    // for the two reserved slots.
    if (count <= 2) return true;
    field.local_table.user_ids.reserve(count - 2);
    for (std::uint32_t i = 3; i <= count; ++i) {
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
            d_.set_error(DecodeError::unsupported);
            return false;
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
            d_.set_error(DecodeError::unsupported);
            return false;
    }
}

bool NodeDecoder::decode_array_tail_chain(PortableNodeRef& first, std::size_t depth) {
    PortableNodeRef* current_ref = &first;
    while (current_ref->is_node() &&
           current_ref->ptr->node_type == static_cast<std::uint8_t>(Ruby18NodeType::ARRAY)) {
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

            // Exact compatibility branch observed in the native decoder:
            // when format_version > 4 and the current node is NODE_ARRAY (0x2a),
            // continue decoding nodes into u3 of each ARRAY child until the
            // returned node is null/non-ARRAY.
            if (options_.format_version > 4 &&
                node.node_type == static_cast<std::uint8_t>(Ruby18NodeType::ARRAY) &&
                node.u3.node.is_node() &&
                node.u3.node.ptr->node_type == static_cast<std::uint8_t>(Ruby18NodeType::ARRAY)) {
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
            d_.set_error(DecodeError::unsupported);
            return false;
    }
}

} // namespace rgloader

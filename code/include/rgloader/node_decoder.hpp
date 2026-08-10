#pragma once

#include "rgloader/decode.hpp"
#include "rgloader/node_model.hpp"
#include "rgloader/value_decoder.hpp"

#include <cstddef>
#include <optional>
#include <string>

namespace rgloader {

struct NodeDecoderOptions {
    // This format/version word is read by rgloader before AST decoding.
    // The native decoder uses >4 to enable iterative NODE_ARRAY u3 chaining.
    std::uint32_t format_version = 0;
    std::string current_source_file;
    std::size_t max_nodes = 2u * 1024u * 1024u;
    std::size_t max_depth = 4096;
    std::size_t max_local_ids = 1u * 1024u * 1024u;
};

class NodeDecoder {
public:
    explicit NodeDecoder(Decoder& decoder, NodeDecoderOptions options = {});

    std::optional<PortableNodeRef> decode_node();
    ValueDecoder& value_decoder() noexcept { return value_decoder_; }

private:
    std::optional<PortableNodeRef> decode_node_impl(std::size_t depth);
    bool decode_field1(PortableNode& node, std::size_t depth);
    bool decode_field2(PortableNode& node, std::size_t depth);
    bool decode_field3(PortableNode& node, std::size_t depth);
    bool decode_local_table(PortableNodeField& field);
    bool decode_array_tail_chain(PortableNodeRef& first, std::size_t depth);

    Decoder& d_;
    NodeDecoderOptions options_;
    std::size_t node_count_ = 0;
    ValueDecoder value_decoder_;
};

} // namespace rgloader

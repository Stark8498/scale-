#include "rgloader/mstream.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/node_decoder.hpp"
#include "rgloader/ruby18_node_types.hpp"
#include "rgloader/ruby18_types.hpp"

#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using namespace rgloader;

static void u32(std::vector<std::uint8_t>& out, std::uint32_t v) {
    out.push_back(static_cast<std::uint8_t>(v));
    out.push_back(static_cast<std::uint8_t>(v >> 8));
    out.push_back(static_cast<std::uint8_t>(v >> 16));
    out.push_back(static_cast<std::uint8_t>(v >> 24));
}

static void id_name(std::vector<std::uint8_t>& out, const std::string& s) {
    u32(out, static_cast<std::uint32_t>(s.size()));
    out.insert(out.end(), s.begin(), s.end());
    out.push_back(0);
}

static std::uint32_t node_flags(std::uint8_t type, std::uint32_t line = 0) {
    return (static_cast<std::uint32_t>(type) << 11u) | ((line & 0x1fffu) << 19u);
}

int main() {
    {
        // Sentinels are returned directly and consume no flags word.
        std::vector<std::uint8_t> b;
        u32(b, 0u); u32(b, 1u); u32(b, 0xffffffffu);
        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoder nd(d);
        auto a = nd.decode_node();
        auto one = nd.decode_node();
        auto minus = nd.decode_node();
        assert(a && a->kind == PortableNodeRefKind::null_node);
        assert(one && one->kind == PortableNodeRefKind::immediate_one);
        assert(minus && minus->kind == PortableNodeRefKind::immediate_minus_one);
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // u1=node, u2=id, u3=raw_long. High descriptor bit is a normal-node
        // marker that is masked before field dispatch.
        std::vector<std::uint8_t> b;
        u32(b, 0x80000421u);
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::CALL), 77));
        u32(b, 0u);            // u1 node = null
        id_name(b, "length"); // u2 ID
        u32(b, 123u);          // u3 raw long

        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoderOptions opt;
        opt.current_source_file = "sample.rb";
        NodeDecoder nd(d, opt);
        auto r = nd.decode_node();
        assert(r && r->is_node());
        const auto& n = *r->ptr;
        assert(n.descriptor_raw == 0x80000421u);
        assert(n.descriptor == 0x421u);
        assert(n.node_type == static_cast<std::uint8_t>(Ruby18NodeType::CALL));
        assert(n.source_line == 77u);
        assert(n.source_file == "sample.rb");
        assert(n.u1.kind == PortableNodeFieldKind::node && n.u1.node.is_null());
        assert(n.u2.id && n.u2.id->name == "length");
        assert(n.u3.raw_long == 123u);
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // u1=local table. Native layout reserves '_' and '~' without reading
        // them from the stream, then reads IDs for indices 3..count.
        std::vector<std::uint8_t> b;
        u32(b, 0x80000005u);
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::SCOPE), 3));
        u32(b, 4u); // count: slots 1,2 reserved; user slots 3,4
        id_name(b, "x");
        id_name(b, "y");

        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoder nd(d);
        auto r = nd.decode_node();
        assert(r && r->is_node());
        assert(r->ptr->u1.local_table.serialized_count == 4u);
        assert(r->ptr->u1.local_table.user_ids.size() == 2u);
        assert(r->ptr->u1.local_table.user_ids[0].name == "x");
        assert(r->ptr->u1.local_table.user_ids[1].name == "y");
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // u1=id, u3=global_entry_from_field1 consumes no bytes for u3.
        std::vector<std::uint8_t> b;
        u32(b, 0x80000502u);
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::GVAR), 9));
        id_name(b, "$foo");

        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoder nd(d);
        auto r = nd.decode_node();
        assert(r && r->is_node());
        assert(r->ptr->u3.kind == PortableNodeFieldKind::global_entry_from_field1);
        assert(r->ptr->u3.global_entry.field1_id);
        assert(r->ptr->u3.global_entry.field1_id->name == "$foo");
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // T_NODE inside __decode_value now recursively materializes a portable
        // AST instead of stopping at the Phase-4 marker.
        std::vector<std::uint8_t> b;
        u32(b, 0x80000003u); // u1=value
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::LIT), 11));
        u32(b, static_cast<std::uint32_t>(Ruby18Type::node));
        u32(b, 0x80000000u); // normal child with no fields
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::NIL_NODE), 12));

        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoder nd(d);
        auto r = nd.decode_node();
        assert(r && r->is_node());
        assert(r->ptr->u1.value);
        assert(r->ptr->u1.value->type == Ruby18Type::node);
        assert(r->ptr->u1.value->node.is_node());
        assert(r->ptr->u1.value->node.ptr->node_type ==
               static_cast<std::uint8_t>(Ruby18NodeType::NIL_NODE));
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // Native format_version > 4 branch iteratively links ARRAY nodes via
        // u3. Children themselves have descriptor field3=none; the parent
        // compatibility loop consumes the following array nodes and sentinel.
        std::vector<std::uint8_t> b;
        u32(b, 0x80000100u); // root u3=node
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::ARRAY), 1));
        u32(b, 0x80000000u); // first ARRAY child, no fields encoded
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::ARRAY), 2));
        u32(b, 0x80000000u); // second ARRAY child, no fields encoded
        u32(b, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::ARRAY), 3));
        u32(b, 0u);          // terminate chain

        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        NodeDecoderOptions opt;
        opt.format_version = 5;
        NodeDecoder nd(d, opt);
        auto r = nd.decode_node();
        assert(r && r->is_node());
        auto first = r->ptr->u3.node;
        assert(first.is_node() && first.ptr->source_line == 2u);
        auto second = first.ptr->u3.node;
        assert(second.is_node() && second.ptr->source_line == 3u);
        assert(second.ptr->u3.kind == PortableNodeFieldKind::node);
        assert(second.ptr->u3.node.is_null());
        assert(d.ok());
        mstream_close(ms);
    }

    std::cout << "phase5 tests: OK\n";
}

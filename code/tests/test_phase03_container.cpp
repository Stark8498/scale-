#include "rgloader/decode.hpp"
#include "rgloader/node_schema.hpp"
#include "rgloader/outer_format.hpp"
#include "rgloader/mstream.hpp"

#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>

int main() {
    using namespace rgloader;

    {
        // __decode_id name form: length 3 + "foo\\0"
        std::array<std::uint8_t, 8> b{3,0,0,0,'f','o','o',0};
        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        auto id = d.decode_id();
        assert(id && id->form == DecodedId::Form::interned_name && id->name == "foo");
        mstream_close(ms);
    }

    {
        // __decode_id raw form: 0 then 0x12345678
        std::array<std::uint8_t, 8> b{0,0,0,0,0x78,0x56,0x34,0x12};
        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        auto id = d.decode_id();
        assert(id && id->form == DecodedId::Form::raw_numeric && id->raw == 0x12345678u);
        mstream_close(ms);
    }

    {
        // descriptor: field1=node, field2=ID, field3=raw long
        const auto s = inspect_node_schema(0x421u, (0x2au << 11));
        assert(s.sentinel == NodeSentinel::normal);
        assert(s.node_type == 0x2a);
        assert(s.field1 == NodeFieldEncoding::node);
        assert(s.field2 == NodeFieldEncoding::id);
        assert(s.field3 == NodeFieldEncoding::raw_long);
    }

    {
        // Decoded bytes we want:
        // tag0 + selector=5; tag2; tag4 + payload_size=3; FF; 'A','B','C'
        // Base64 of: 00 05 00 00 00 02 04 03 00 00 00 FF 41 42 43
        const std::string encoded = "AAUAAAACBAMAAAD/QUJD";
        auto c = parse_outer_container(encoded);
        assert(c.header.selector && *c.header.selector == 5u);
        assert(c.header.option2);
        assert(c.header.payload_size && *c.header.payload_size == 3u);
        assert(c.payload.size() == 3u);
        assert(c.payload[0] == 'A' && c.payload[1] == 'B' && c.payload[2] == 'C');
    }

    std::cout << "phase3 tests: OK\n";
}

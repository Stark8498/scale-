#include "rgloader/base64.hpp"
#include "rgloader/blowfish.hpp"
#include "rgloader/checksum.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/lzss_nrv2b.hpp"
#include "rgloader/mstream.hpp"

#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <string>
#include <vector>

int main() {
    using namespace rgloader;

    {
        auto decoded = base64_decode("SGVsbG8=");
        const std::string s(decoded.begin(), decoded.end());
        assert(s == "Hello");
        assert(base64_decoded_capacity(8) == 6);
    }

    {
        // char 0x7f, long 0x78563412, then length=3 + "abc\\0".
        std::array<std::uint8_t, 13> bytes{
            0x7f,
            0x12, 0x34, 0x56, 0x78,
            0x03, 0x00, 0x00, 0x00,
            'a', 'b', 'c', 0x00
        };
        MemoryStream* ms = mstream_open_ex(bytes.data(), bytes.size(), MSTREAM_NOFREE);
        assert(ms);
        Decoder d(ms);
        assert(d.decode_char() == 0x7f);
        assert(d.decode_long() == 0x78563412u);
        auto s = d.decode_string();
        assert(s && *s == "abc");
        assert(d.ok());
        mstream_close(ms);
    }

    {
        // Literal-only NRV2B/RGLoader sample. Header says 5 output bytes;
        // first five control bits are 1, so five bytes are copied literally.
        const std::array<std::uint8_t, 11> packed{
            0x00, 0x00, 0x00, 0x05,
            0xF8, 0x00,
            'H', 'e', 'l', 'l', 'o'
        };
        auto r = lzss_decompress(packed.data(), packed.size());
        const std::string s(r.output.begin(), r.output.end());
        assert(s == "Hello");
    }

    {
        BlowfishContext ctx{};
        const std::string key = "phase2-test-key";
        bf_init(ctx,
                reinterpret_cast<const std::uint8_t*>(key.data()),
                key.size());

        std::array<std::uint8_t, 24> block{
            0,1,2,3,4,5,6,7,
            8,9,10,11,12,13,14,15,
            16,17,18,19,20,21,22,23
        };
        const auto original = block;
        bf_encrypt_buffer(ctx, block.data(), block.size());
        assert(block != original);
        bf_decrypt_buffer(ctx, block.data(), block.size());
        assert(block == original);
    }

    {
        const std::string s = "A\rB\nC";
        const auto* p = reinterpret_cast<const std::uint8_t*>(s.data());
        assert(rg_crc32(p, s.size()) != rg_crc32_no_newlines(p, s.size()));
    }

    std::cout << "phase2 tests: OK\n";
}

#include "rgloader/outer_format.hpp"

#include "rgloader/base64.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"

#include <algorithm>
#include <stdexcept>

namespace rgloader {

OuterContainer parse_outer_container(std::string_view base64_text, OuterParseLimits limits) {
    if (base64_text.size() > limits.max_base64_chars)
        throw std::runtime_error("RGLoader Base64 input exceeds configured limit");
    OuterContainer out;
    out.decoded_base64 = base64_decode(base64_text);
    if (out.decoded_base64.size() > limits.max_decoded_bytes)
        throw std::runtime_error("RGLoader decoded container exceeds configured limit");

    MemoryStream* ms = mstream_open_ex(out.decoded_base64.data(),
                                       out.decoded_base64.size(),
                                       MSTREAM_NOFREE);
    if (!ms) throw std::bad_alloc();

    try {
        Decoder d(ms);
        for (;;) {
            const std::uint8_t tag = d.decode_char();
            if (!d.ok()) throw std::runtime_error("truncated RGLoader outer header");
            if (tag == 0xFFu) break;

            switch (tag) {
                case 0x00:
                    out.header.selector = d.decode_long();
                    break;
                case 0x01:
                    out.header.option1_value = d.decode_long();
                    break;
                case 0x02:
                    out.header.option2 = true;
                    break;
                case 0x03:
                    out.header.option3 = true;
                    break;
                case 0x04:
                    out.header.payload_size = d.decode_long();
                    break;
                case 0x80: {
                    const std::uint32_t count = d.decode_long();
                    if (!d.ok()) break;
                    if (count > limits.max_extension_80_bytes ||
                        out.header.extension_80.size() > limits.max_extension_80_bytes - count)
                        throw std::runtime_error("RGLoader extension 0x80 exceeds configured limit");
                    out.header.extension_80.reserve(out.header.extension_80.size() + count);
                    for (std::uint32_t i = 0; i < count; ++i) {
                        out.header.extension_80.push_back(d.decode_char());
                        if (!d.ok()) break;
                    }
                    break;
                }
                default:
                    // The recovered function ignores unknown one-byte tags and
                    // continues scanning. Preserve that compatibility behavior.
                    break;
            }
            if (!d.ok()) throw std::runtime_error("truncated RGLoader outer header field");
        }

        out.header.bytes_consumed = ms->position;
        out.payload_offset = ms->position;
        const std::size_t remaining = out.decoded_base64.size() - out.payload_offset;
        const std::size_t take = out.header.payload_size
            ? static_cast<std::size_t>(*out.header.payload_size)
            : remaining;
        if (take > remaining) {
            throw std::runtime_error("declared RGLoader payload exceeds decoded Base64 buffer");
        }
        if (take > limits.max_payload_bytes)
            throw std::runtime_error("RGLoader payload exceeds configured limit");
        out.payload.assign(out.decoded_base64.begin() + static_cast<std::ptrdiff_t>(out.payload_offset),
                           out.decoded_base64.begin() + static_cast<std::ptrdiff_t>(out.payload_offset + take));
        mstream_close(ms);
        return out;
    } catch (...) {
        mstream_close(ms);
        throw;
    }
}

} // namespace rgloader

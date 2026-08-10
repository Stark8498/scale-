#include "rgloader/lzss_nrv2b.hpp"

#include <limits>
#include <stdexcept>

namespace rgloader {
namespace {

class BitReader16BE {
public:
    BitReader16BE(const std::uint8_t* data, std::size_t size, std::size_t pos)
        : data_(data), size_(size), pos_(pos) {}

    unsigned get_bit() {
        if (bits_left_ == 0) {
            if (pos_ + 2 > size_) throw std::runtime_error("compressed bitstream truncated");
            bits_ = (static_cast<std::uint16_t>(data_[pos_]) << 8) |
                    static_cast<std::uint16_t>(data_[pos_ + 1]);
            pos_ += 2;
            bits_left_ = 16;
        }

        const unsigned bit = (bits_ >> 15) & 1u;
        bits_ = static_cast<std::uint16_t>(bits_ << 1);
        --bits_left_;
        return bit;
    }

    std::uint8_t get_byte() {
        if (pos_ >= size_) throw std::runtime_error("compressed byte stream truncated");
        return data_[pos_++];
    }

    std::size_t position() const noexcept { return pos_; }

private:
    const std::uint8_t* data_;
    std::size_t size_;
    std::size_t pos_;
    std::uint16_t bits_ = 0;
    unsigned bits_left_ = 0;
};

std::uint32_t read_be32(const std::uint8_t* p) noexcept {
    return (static_cast<std::uint32_t>(p[0]) << 24) |
           (static_cast<std::uint32_t>(p[1]) << 16) |
           (static_cast<std::uint32_t>(p[2]) << 8) |
           static_cast<std::uint32_t>(p[3]);
}

} // namespace

LzssResult lzss_decompress(const std::uint8_t* compressed,
                           std::size_t compressed_size) {
    if (!compressed || compressed_size < 4) {
        throw std::invalid_argument("compressed stream is missing the 4-byte length header");
    }

    const std::size_t output_size = read_be32(compressed);
    LzssResult result;
    result.output.reserve(output_size);

    BitReader16BE in(compressed, compressed_size, 4);
    std::size_t last_match_offset = 1;

    // The recovered routine terminates from the output-length header rather
    // than requiring the canonical NRV2B 0xffffffff end marker.
    while (result.output.size() < output_size) {
        while (in.get_bit() != 0) {
            result.output.push_back(in.get_byte());
            if (result.output.size() == output_size) {
                result.compressed_bytes_consumed = in.position();
                return result;
            }
        }

        std::size_t match_offset = 1;
        do {
            if (match_offset > (std::numeric_limits<std::size_t>::max() - 1u) / 2u) {
                throw std::runtime_error("match offset overflow");
            }
            match_offset = match_offset * 2u + in.get_bit();
        } while (in.get_bit() == 0);

        if (match_offset == 2) {
            match_offset = last_match_offset;
        } else {
            if (match_offset < 3) throw std::runtime_error("invalid NRV2B match offset");
            match_offset = (match_offset - 3u) * 256u + in.get_byte();

            // Canonical NRV2B reserves 0xffffffff before the +1 adjustment as
            // an end marker. RGLoader normally stops from the output header,
            // but accept the marker as a defensive compatibility path.
            if (match_offset == 0xffffffffu) break;
            ++match_offset;
            last_match_offset = match_offset;
        }

        std::size_t match_len = in.get_bit();
        match_len = match_len * 2u + in.get_bit();
        if (match_len == 0) {
            match_len = 1;
            do {
                if (match_len > (std::numeric_limits<std::size_t>::max() - 1u) / 2u) {
                    throw std::runtime_error("match length overflow");
                }
                match_len = match_len * 2u + in.get_bit();
            } while (in.get_bit() == 0);
            match_len += 2u;
        }

        if (match_offset > 0xD00u) ++match_len;
        if (match_offset == 0 || match_offset > result.output.size()) {
            throw std::runtime_error("invalid NRV2B look-behind distance");
        }

        // NRV2B copies one byte before the do/while(m_len) sequence, therefore
        // the total match copy is match_len + 1 bytes.
        std::size_t source = result.output.size() - match_offset;
        for (std::size_t i = 0; i < match_len + 1u; ++i) {
            if (result.output.size() >= output_size) break;
            result.output.push_back(result.output[source++]);
        }
    }

    result.compressed_bytes_consumed = in.position();
    if (result.output.size() != output_size) {
        throw std::runtime_error("compressed stream ended before declared output length");
    }
    return result;
}

} // namespace rgloader

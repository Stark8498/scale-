#include "rgloader/base64.hpp"

#include <array>
#include <stdexcept>

namespace rgloader {
namespace {

constexpr std::array<std::int16_t, 256> make_decode_table() {
    std::array<std::int16_t, 256> t{};
    for (auto& v : t) v = -1;
    for (int i = 0; i < 26; ++i) {
        t[static_cast<unsigned>('A' + i)] = static_cast<std::int16_t>(i);
        t[static_cast<unsigned>('a' + i)] = static_cast<std::int16_t>(26 + i);
    }
    for (int i = 0; i < 10; ++i) {
        t[static_cast<unsigned>('0' + i)] = static_cast<std::int16_t>(52 + i);
    }
    t[static_cast<unsigned>('+')] = 62;
    t[static_cast<unsigned>('/')] = 63;
    t[static_cast<unsigned>('=')] = 0;
    return t;
}

constexpr auto kDecode = make_decode_table();

int value_of(unsigned char c) {
    const int v = kDecode[c];
    if (v < 0) throw std::invalid_argument("invalid Base64 character");
    return v;
}

} // namespace

std::size_t base64_decoded_capacity(std::size_t encoded_size) noexcept {
    return (encoded_size >> 2u) * 3u;
}

std::vector<std::uint8_t> base64_decode(std::string_view encoded) {
    // The recovered routine only processes complete groups of four.
    if ((encoded.size() % 4u) != 0u) {
        throw std::invalid_argument("Base64 length must be a multiple of 4");
    }

    std::vector<std::uint8_t> out;
    out.reserve(base64_decoded_capacity(encoded.size()));

    for (std::size_t i = 0; i < encoded.size(); i += 4) {
        const unsigned char c0 = static_cast<unsigned char>(encoded[i]);
        const unsigned char c1 = static_cast<unsigned char>(encoded[i + 1]);
        const unsigned char c2 = static_cast<unsigned char>(encoded[i + 2]);
        const unsigned char c3 = static_cast<unsigned char>(encoded[i + 3]);

        if (c0 == '=' || c1 == '=') {
            throw std::invalid_argument("invalid Base64 padding");
        }
        if (i + 4 != encoded.size() && (c2 == '=' || c3 == '=')) {
            throw std::invalid_argument("Base64 padding is only valid in the final quartet");
        }
        if (c2 == '=' && c3 != '=') {
            throw std::invalid_argument("invalid Base64 padding");
        }

        const int a = value_of(c0);
        const int b = value_of(c1);
        const int c = value_of(c2);
        const int d = value_of(c3);

        out.push_back(static_cast<std::uint8_t>((a << 2) | (b >> 4)));
        if (c2 != '=') {
            out.push_back(static_cast<std::uint8_t>((b << 4) | ((c & 0x3c) >> 2)));
        }
        if (c3 != '=') {
            out.push_back(static_cast<std::uint8_t>((c << 6) | d));
        }
    }

    return out;
}

} // namespace rgloader

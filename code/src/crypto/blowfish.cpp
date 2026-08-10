#include "rgloader/blowfish.hpp"

#include <cstring>
#include <stdexcept>

namespace rgloader {
namespace {

constexpr std::uint32_t bswap32(std::uint32_t x) noexcept {
    return ((x & 0x000000FFu) << 24) |
           ((x & 0x0000FF00u) << 8)  |
           ((x & 0x00FF0000u) >> 8)  |
           ((x & 0xFF000000u) >> 24);
}

inline std::uint32_t load_u32_native(const std::uint8_t* p) noexcept {
    std::uint32_t value;
    std::memcpy(&value, p, sizeof(value));
    return value;
}

inline void store_u32_native(std::uint8_t* p, std::uint32_t value) noexcept {
    std::memcpy(p, &value, sizeof(value));
}

inline std::uint32_t F(const BlowfishContext& ctx, std::uint32_t x) noexcept {
    const std::uint8_t a = static_cast<std::uint8_t>(x >> 24);
    const std::uint8_t b = static_cast<std::uint8_t>(x >> 16);
    const std::uint8_t c = static_cast<std::uint8_t>(x >> 8);
    const std::uint8_t d = static_cast<std::uint8_t>(x);

    return ((ctx.S[0][a] + ctx.S[1][b]) ^ ctx.S[2][c]) + ctx.S[3][d];
}

inline void encrypt_block(const BlowfishContext& ctx,
                          std::uint32_t& left,
                          std::uint32_t& right) noexcept {
    // This ordering matches the unrolled x86 routine at 0x6cd47950..0x6cd47c70.
    left ^= ctx.P[0];

    for (int i = 1; i <= 15; i += 2) {
        right ^= F(ctx, left) ^ ctx.P[i];
        left  ^= F(ctx, right) ^ ctx.P[i + 1];
    }

    right ^= ctx.P[17];

    // Blowfish's final swap. The assembly stores EBX first and EDX second,
    // which corresponds to (right, left) after the rounds above.
    const std::uint32_t tmp = left;
    left = right;
    right = tmp;
}

} // namespace

void bf_encrypt_buffer(const BlowfishContext& ctx,
                       std::uint8_t* buffer,
                       std::size_t byte_count) {
    if (buffer == nullptr && byte_count != 0) {
        throw std::invalid_argument("buffer is null");
    }

    // The original assembly computes byte_count >> 2 and advances two
    // uint32_t words per iteration. All valid callers therefore need complete
    // 8-byte blocks. Reject malformed input instead of reproducing the
    // original possible over-read on an odd word count.
    if ((byte_count % 8u) != 0u) {
        throw std::invalid_argument("bf_encrypt_buffer requires 8-byte blocks");
    }

    std::uint32_t chain0 = 0;
    std::uint32_t chain1 = 0;

    for (std::size_t offset = 0; offset < byte_count; offset += 8) {
        // The x86 code reads native little-endian words, XORs the previous
        // ciphertext words, then performs a BSWAP-equivalent rotate sequence.
        std::uint32_t left  = bswap32(load_u32_native(buffer + offset)     ^ chain0);
        std::uint32_t right = bswap32(load_u32_native(buffer + offset + 4) ^ chain1);

        encrypt_block(ctx, left, right);

        const std::uint32_t out0 = bswap32(left);
        const std::uint32_t out1 = bswap32(right);

        store_u32_native(buffer + offset,     out0);
        store_u32_native(buffer + offset + 4, out1);

        // The original function retains EBX/EDX across loop iterations,
        // producing CBC-style chaining with an all-zero IV.
        chain0 = out0;
        chain1 = out1;
    }
}

} // namespace rgloader

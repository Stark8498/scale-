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

// Exact inverse of the block transform used by the recovered encrypt routine.
inline void decrypt_block(const BlowfishContext& ctx,
                          std::uint32_t& left,
                          std::uint32_t& right) noexcept {
    // Encryption performs a final swap, so undo that first.
    std::uint32_t tmp = left;
    left = right;
    right = tmp;

    right ^= ctx.P[17];

    for (int i = 15; i >= 1; i -= 2) {
        left  ^= F(ctx, right) ^ ctx.P[i + 1];
        right ^= F(ctx, left)  ^ ctx.P[i];
    }

    left ^= ctx.P[0];
}

} // namespace

void bf_decrypt_buffer(const BlowfishContext& ctx,
                       std::uint8_t* buffer,
                       std::size_t byte_count) {
    if (buffer == nullptr && byte_count != 0) {
        throw std::invalid_argument("buffer is null");
    }
    if ((byte_count % 8u) != 0u) {
        throw std::invalid_argument("bf_decrypt_buffer requires 8-byte blocks");
    }

    std::uint32_t previous_cipher0 = 0;
    std::uint32_t previous_cipher1 = 0;

    for (std::size_t offset = 0; offset < byte_count; offset += 8) {
        // Preserve current ciphertext before overwriting it. This corresponds
        // to the f0/ec temporaries and e8/e4 chaining values in the x86 code.
        const std::uint32_t cipher0 = load_u32_native(buffer + offset);
        const std::uint32_t cipher1 = load_u32_native(buffer + offset + 4);

        std::uint32_t left  = bswap32(cipher0);
        std::uint32_t right = bswap32(cipher1);

        decrypt_block(ctx, left, right);

        const std::uint32_t plain0 = bswap32(left)  ^ previous_cipher0;
        const std::uint32_t plain1 = bswap32(right) ^ previous_cipher1;

        store_u32_native(buffer + offset, plain0);
        store_u32_native(buffer + offset + 4, plain1);

        previous_cipher0 = cipher0;
        previous_cipher1 = cipher1;
    }
}

} // namespace rgloader

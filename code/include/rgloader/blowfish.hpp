#pragma once

#include <cstddef>
#include <cstdint>

namespace rgloader {

// Layout recovered from rgloader.mingw.asm:
//   P[18]      : offsets 0x000 .. 0x047
//   S[0][256]  : offsets 0x048 .. 0x447
//   S[1][256]  : offsets 0x448 .. 0x847
//   S[2][256]  : offsets 0x848 .. 0xC47
//   S[3][256]  : offsets 0xC48 .. 0x1047
// Total size = 0x1048 bytes.
struct BlowfishContext {
    std::uint32_t P[18];
    std::uint32_t S[4][256];
};

static_assert(sizeof(BlowfishContext) == 0x1048,
              "Recovered BlowfishContext layout must match rgloader");

// Equivalent high-level implementation of _bf_init. The original routine
// performs the standard Blowfish key schedule: copy the canonical P/S tables,
// XOR cyclic key bytes into P, then repeatedly encrypt an all-zero block to
// regenerate P and S. This implementation delegates that well-known schedule
// to OpenSSL and copies the resulting state into the recovered layout.
void bf_init(BlowfishContext& ctx,
             const std::uint8_t* key,
             std::size_t key_len);

void bf_encrypt_buffer(const BlowfishContext& ctx,
                       std::uint8_t* buffer,
                       std::size_t byte_count);

void bf_decrypt_buffer(const BlowfishContext& ctx,
                       std::uint8_t* buffer,
                       std::size_t byte_count);

} // namespace rgloader

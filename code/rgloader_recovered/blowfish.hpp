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

// Recovered behavior of _bf_encrypt_buffer.
//
// The original routine expects byte_count to describe an integral number of
// 64-bit blocks. It encrypts in-place and chains the previous ciphertext block
// into the next plaintext block, with an all-zero initial chaining value.
//
// This is therefore Blowfish encryption with CBC-style chaining and IV=0,
// expressed exactly in the word/byte order used by the x86 implementation.
void bf_encrypt_buffer(const BlowfishContext& ctx,
                       std::uint8_t* buffer,
                       std::size_t byte_count);

} // namespace rgloader

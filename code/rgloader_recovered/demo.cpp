#include "blowfish.hpp"

#include <array>
#include <cstdint>
#include <iostream>

int main() {
    rgloader::BlowfishContext ctx{};

    // This demo only checks build/link/in-place operation. A real test vector
    // requires the exact P/S state produced by rgloader's Blowfish key setup.
    std::array<std::uint8_t, 8> block{};
    rgloader::bf_encrypt_buffer(ctx, block.data(), block.size());

    for (std::uint8_t b : block) {
        std::cout << std::hex << static_cast<unsigned>(b) << ' ';
    }
    std::cout << '\n';
}

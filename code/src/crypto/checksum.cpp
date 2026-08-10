#include "rgloader/checksum.hpp"

namespace rgloader {
namespace {
inline std::uint32_t rol1(std::uint32_t x) noexcept {
    return (x << 1) | (x >> 31);
}
}

std::uint32_t rg_crc32(const std::uint8_t* data, std::size_t size) noexcept {
    std::uint32_t acc = 0;
    if (!data) return 0;
    for (std::size_t i = 0; i < size; ++i) {
        acc += data[i];
        acc = rol1(acc);
    }
    return acc;
}

std::uint32_t rg_crc32_no_newlines(const std::uint8_t* data, std::size_t size) noexcept {
    std::uint32_t acc = 0;
    if (!data) return 0;
    for (std::size_t i = 0; i < size; ++i) {
        if (data[i] == '\r' || data[i] == '\n') continue;
        acc += data[i];
        acc = rol1(acc);
    }
    return acc;
}

} // namespace rgloader

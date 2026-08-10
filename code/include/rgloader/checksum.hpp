#pragma once

#include <cstddef>
#include <cstdint>

namespace rgloader {

// Names retained for traceability to __crc32 / __crc32nl, although the
// recovered algorithm is not the standard CRC-32 polynomial algorithm.
std::uint32_t rg_crc32(const std::uint8_t* data, std::size_t size) noexcept;
std::uint32_t rg_crc32_no_newlines(const std::uint8_t* data, std::size_t size) noexcept;

} // namespace rgloader

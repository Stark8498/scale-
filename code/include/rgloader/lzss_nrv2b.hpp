#pragma once

#include <cstddef>
#include <cstdint>
#include <vector>

namespace rgloader {

struct LzssResult {
    std::vector<std::uint8_t> output;
    std::size_t compressed_bytes_consumed = 0;
};

// Recovered high-level form of _lzss_decompress.
// Despite its symbol name, the control flow is NRV2B-style:
//   * first 4 bytes: big-endian decompressed length
//   * 16-bit, MSB-first control bit words interleaved with literal/offset bytes
//   * last-match offset reuse
//   * match-length adjustment when distance > 0xD00
LzssResult lzss_decompress(const std::uint8_t* compressed,
                           std::size_t compressed_size);

} // namespace rgloader

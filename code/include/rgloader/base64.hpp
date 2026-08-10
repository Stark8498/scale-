#pragma once

#include <cstddef>
#include <cstdint>
#include <string_view>
#include <vector>

namespace rgloader {

// Recovered __base64_decodesize: floor(encoded_size / 4) * 3.
std::size_t base64_decoded_capacity(std::size_t encoded_size) noexcept;

// High-level equivalent of __base64_decode. Padding '=' bytes reduce the
// returned logical length. Invalid alphabet bytes are rejected rather than
// indexing outside the original lookup table.
std::vector<std::uint8_t> base64_decode(std::string_view encoded);

} // namespace rgloader

#pragma once

#include "mstream.hpp"

#include <cstdint>
#include <optional>
#include <string>
#include <string_view>

namespace rgloader {

enum class DecodeError {
    none = 0,
    stream_read = 1,
    allocation = 3
};

class Decoder {
public:
    explicit Decoder(MemoryStream* stream) : stream_(stream) {}

    DecodeError error() const noexcept { return error_; }
    bool ok() const noexcept { return error_ == DecodeError::none; }

    // High-level equivalents of __decode_char / __decode_long.
    std::uint8_t decode_char();
    std::uint32_t decode_long();

    // Equivalent of __decode_str: a little-endian uint32 length followed by
    // length+1 bytes in the stream, where the final byte is the stored NUL.
    // The returned std::string excludes that trailing NUL. A zero length
    // returns std::nullopt with error()==none, matching the original NULL.
    std::optional<std::string> decode_string();

    // Equivalent idea of __decode_str_noalloc: returns a view into the stream
    // buffer and advances past length+1 bytes without allocating. Zero length
    // maps to std::nullopt with error()==none.
    std::optional<std::string_view> decode_string_view();

private:
    bool read_exact(void* dst, std::size_t bytes);
    std::optional<std::uint32_t> read_length_le();

    MemoryStream* stream_ = nullptr;
    DecodeError error_ = DecodeError::none;
};

} // namespace rgloader

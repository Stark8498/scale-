#include "decode.hpp"

#include <array>
#include <limits>
#include <new>

namespace rgloader {

bool Decoder::read_exact(void* dst, std::size_t bytes) {
    if (error_ != DecodeError::none || stream_ == nullptr) {
        if (error_ == DecodeError::none) error_ = DecodeError::stream_read;
        return false;
    }
    if (mstream_read(dst, bytes, 1, stream_) != bytes) {
        error_ = DecodeError::stream_read;
        return false;
    }
    return true;
}

std::uint8_t Decoder::decode_char() {
    std::uint8_t value = 0;
    (void)read_exact(&value, 1);
    return value;
}

std::uint32_t Decoder::decode_long() {
    std::array<std::uint8_t, 4> b{};
    if (!read_exact(b.data(), b.size())) return 0;

    // Assembly explicitly reconstructs little-endian order byte-by-byte.
    return static_cast<std::uint32_t>(b[0]) |
           (static_cast<std::uint32_t>(b[1]) << 8) |
           (static_cast<std::uint32_t>(b[2]) << 16) |
           (static_cast<std::uint32_t>(b[3]) << 24);
}

std::optional<std::uint32_t> Decoder::read_length_le() {
    if (error_ != DecodeError::none) return std::nullopt;
    return decode_long();
}

std::optional<std::string> Decoder::decode_string() {
    auto len_opt = read_length_le();
    if (!len_opt || error_ != DecodeError::none) return std::nullopt;

    const std::size_t len = *len_opt;
    if (len == 0) return std::nullopt;
    if (len == std::numeric_limits<std::size_t>::max()) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }

    try {
        std::string raw(len + 1, '\0');
        if (!read_exact(raw.data(), raw.size())) return std::nullopt;

        // The original data stores a terminating byte. Keep the logical
        // length from the prefix rather than depending on the byte value.
        raw.resize(len);
        return raw;
    } catch (const std::bad_alloc&) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }
}

std::optional<std::string_view> Decoder::decode_string_view() {
    auto len_opt = read_length_le();
    if (!len_opt || error_ != DecodeError::none) return std::nullopt;

    const std::size_t len = *len_opt;
    if (len == 0) return std::nullopt;
    if (!stream_ || stream_->position > stream_->size_or_capacity) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }
    if (len + 1u < len ||
        len + 1u > stream_->size_or_capacity - stream_->position) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }

    const char* ptr = reinterpret_cast<const char*>(stream_->data + stream_->position);
    stream_->position += len + 1u;
    return std::string_view(ptr, len);
}

} // namespace rgloader

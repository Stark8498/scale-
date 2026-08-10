#include "rgloader/decode.hpp"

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
    return static_cast<std::uint32_t>(b[0]) |
           (static_cast<std::uint32_t>(b[1]) << 8) |
           (static_cast<std::uint32_t>(b[2]) << 16) |
           (static_cast<std::uint32_t>(b[3]) << 24);
}

std::optional<std::uint32_t> Decoder::read_length_le() {
    if (error_ != DecodeError::none) return std::nullopt;
    return decode_long();
}

std::optional<DecodedString> Decoder::decode_lstring() {
    auto len_opt = read_length_le();
    if (!len_opt || error_ != DecodeError::none) return std::nullopt;
    const std::uint32_t len32 = *len_opt;
    if (len32 == 0) return std::nullopt;

    const std::size_t len = len32;
    if (len > max_string_bytes || len == std::numeric_limits<std::size_t>::max()) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }
    if (!stream_ || stream_->position > stream_->size_or_capacity ||
        len + 1u < len || len + 1u > stream_->size_or_capacity - stream_->position) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }
    try {
        std::string raw(len + 1u, '\0');
        if (!read_exact(raw.data(), raw.size())) return std::nullopt;
        raw.resize(len);
        return DecodedString{len32, std::move(raw)};
    } catch (const std::bad_alloc&) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }
}

std::optional<std::string> Decoder::decode_string() {
    auto v = decode_lstring();
    if (!v) return std::nullopt;
    return std::move(v->value);
}

std::optional<DecodedStringView> Decoder::decode_lstring_view() {
    auto len_opt = read_length_le();
    if (!len_opt || error_ != DecodeError::none) return std::nullopt;
    const std::uint32_t len32 = *len_opt;
    const std::size_t len = len32;
    if (len == 0) return std::nullopt;
    if (!stream_ || stream_->position > stream_->size_or_capacity) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }
    if (len + 1u < len || len + 1u > stream_->size_or_capacity - stream_->position) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }
    const char* ptr = reinterpret_cast<const char*>(stream_->data + stream_->position);
    stream_->position += len + 1u;
    return DecodedStringView{len32, std::string_view(ptr, len)};
}

std::optional<std::string_view> Decoder::decode_string_view() {
    auto v = decode_lstring_view();
    if (!v) return std::nullopt;
    return v->value;
}

std::optional<DecodedId> Decoder::decode_id() {
    const std::uint32_t first = decode_long();
    if (!ok()) return std::nullopt;

    if (first == 0) {
        const std::uint32_t raw = decode_long();
        if (!ok()) return std::nullopt;
        DecodedId id;
        id.form = DecodedId::Form::raw_numeric;
        id.raw = raw;
        return id;
    }

    const std::size_t len = first;
    if (len > max_id_bytes || len == std::numeric_limits<std::size_t>::max()) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }
    if (!stream_ || stream_->position > stream_->size_or_capacity ||
        len + 1u < len || len + 1u > stream_->size_or_capacity - stream_->position) {
        error_ = DecodeError::stream_read;
        return std::nullopt;
    }

    try {
        std::string raw(len + 1u, '\0');
        if (!read_exact(raw.data(), raw.size())) return std::nullopt;
        raw.resize(len);
        DecodedId id;
        id.form = DecodedId::Form::interned_name;
        id.name = std::move(raw);
        return id;
    } catch (const std::bad_alloc&) {
        error_ = DecodeError::allocation;
        return std::nullopt;
    }
}

} // namespace rgloader

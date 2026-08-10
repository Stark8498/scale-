#pragma once

#include "rgloader/mstream.hpp"

#include <cstdint>
#include <optional>
#include <string>
#include <string_view>

namespace rgloader {

enum class DecodeError {
    none = 0,
    stream_read = 1,
    allocation = 3,
    unsupported = 4
};

// Portable representation of __decode_id. The original returns a Ruby ID:
// - first u32 != 0: it is a byte length, followed by length+1 bytes, then rb_intern(name)
// - first u32 == 0: a second u32 is returned directly as an already-encoded ID
struct DecodedId {
    enum class Form { interned_name, raw_numeric };
    Form form = Form::raw_numeric;
    std::string name;
    std::uint32_t raw = 0;
};

struct DecodedString {
    std::uint32_t length = 0;
    std::string value;
};

struct DecodedStringView {
    std::uint32_t length = 0;
    std::string_view value;
};

class Decoder {
public:
    explicit Decoder(MemoryStream* stream) : stream_(stream) {}

    DecodeError error() const noexcept { return error_; }
    bool ok() const noexcept { return error_ == DecodeError::none; }
    MemoryStream* stream() const noexcept { return stream_; }

    // Allocation guards for length-prefixed primitive strings/IDs.
    std::size_t max_string_bytes = 64u * 1024u * 1024u;
    std::size_t max_id_bytes = 16u * 1024u * 1024u;

    // High-level equivalents of __decode_char / __decode_long.
    std::uint8_t decode_char();
    std::uint32_t decode_long();

    // __decode_str and __decode_str_noalloc.
    std::optional<std::string> decode_string();
    std::optional<std::string_view> decode_string_view();

    // __decode_lstr / __decode_lstr_noalloc. Same wire format as strings, but
    // these preserve the decoded length as a separate result.
    std::optional<DecodedString> decode_lstring();
    std::optional<DecodedStringView> decode_lstring_view();

    // Portable equivalent of __decode_id. No Ruby runtime is required.
    std::optional<DecodedId> decode_id();

    void set_error(DecodeError e) noexcept {
        if (error_ == DecodeError::none) error_ = e;
    }

private:
    bool read_exact(void* dst, std::size_t bytes);
    std::optional<std::uint32_t> read_length_le();

    MemoryStream* stream_ = nullptr;
    DecodeError error_ = DecodeError::none;
};

} // namespace rgloader

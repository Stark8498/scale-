#pragma once

#include <cstddef>
#include <cstdint>
#include <optional>
#include <string_view>
#include <vector>

namespace rgloader {

// Recovered metadata envelope at the beginning of _rgloader_load, before the
// encrypted/compressed body is processed. Names intentionally describe wire
// behavior rather than guessing original source variable names.
struct OuterHeader {
    std::optional<std::uint32_t> selector;       // tag 0
    std::optional<std::uint32_t> option1_value;  // tag 1
    bool option2 = false;                        // tag 2
    bool option3 = false;                        // tag 3
    std::optional<std::uint32_t> payload_size;   // tag 4
    std::vector<std::uint8_t> extension_80;      // tag 0x80: length + bytes
    std::size_t bytes_consumed = 0;              // includes 0xFF terminator
};

struct OuterParseLimits {
    std::size_t max_base64_chars = 384u * 1024u * 1024u;
    std::size_t max_decoded_bytes = 256u * 1024u * 1024u;
    std::size_t max_extension_80_bytes = 64u * 1024u * 1024u;
    std::size_t max_payload_bytes = 256u * 1024u * 1024u;
};

struct OuterContainer {
    OuterHeader header;
    std::vector<std::uint8_t> decoded_base64;
    std::size_t payload_offset = 0;
    std::vector<std::uint8_t> payload;
};

// Parses just the generic outer envelope. It deliberately stops before any
// license validation / machine binding logic.
OuterContainer parse_outer_container(std::string_view base64_text,
                                     OuterParseLimits limits = {});

} // namespace rgloader

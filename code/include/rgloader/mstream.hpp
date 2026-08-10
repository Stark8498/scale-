#pragma once

#include <cstddef>
#include <cstdint>

namespace rgloader {

// Recovered native layout on the 32-bit build:
//   +0x00 data pointer
//   +0x04 capacity / readable size
//   +0x08 current position
//   +0x0C flags
struct MemoryStream {
    std::uint8_t* data = nullptr;
    std::size_t size_or_capacity = 0;
    std::size_t position = 0;
    std::uint32_t flags = 0;
};

// Flag meaning is inferred from behavior, not from original source names.
// bit 0: fixed/non-growable and also non-owning on close
// bit 1: non-owning on close
constexpr std::uint32_t MSTREAM_FIXED   = 0x01;
constexpr std::uint32_t MSTREAM_NOFREE  = 0x02;

MemoryStream* mstream_create_ex(std::uint32_t flags);
MemoryStream* mstream_create();
MemoryStream* mstream_open_ex(std::uint8_t* data,
                              std::size_t size,
                              std::uint32_t flags);
MemoryStream* mstream_open(std::uint8_t* data, std::size_t size);

void mstream_close(MemoryStream* stream);
void mstream_close_nofree(MemoryStream* stream);

std::size_t mstream_write(const void* source,
                          std::size_t element_size,
                          std::size_t count,
                          MemoryStream* stream);

std::size_t mstream_read(void* destination,
                         std::size_t element_size,
                         std::size_t count,
                         MemoryStream* stream);

void mstream_skip(std::size_t bytes, MemoryStream* stream);
void mstream_reopen(MemoryStream* stream);

} // namespace rgloader

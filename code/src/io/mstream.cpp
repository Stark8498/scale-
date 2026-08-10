#include "rgloader/mstream.hpp"

#include <cstdlib>
#include <cstring>
#include <limits>

namespace rgloader {
namespace {
constexpr std::size_t kChunk = 0x400;

MemoryStream* allocate_stream() {
    return static_cast<MemoryStream*>(std::calloc(1, sizeof(MemoryStream)));
}

bool mul_overflow(std::size_t a, std::size_t b, std::size_t& out) {
    if (a != 0 && b > std::numeric_limits<std::size_t>::max() / a) {
        return true;
    }
    out = a * b;
    return false;
}

} // namespace

MemoryStream* mstream_create_ex(std::uint32_t flags) {
    MemoryStream* s = allocate_stream();
    if (!s) return nullptr;

    s->size_or_capacity = kChunk;
    s->position = 0;
    s->flags = flags;
    s->data = static_cast<std::uint8_t*>(std::malloc(kChunk));

    if (!s->data) {
        std::free(s);
        return nullptr;
    }
    return s;
}

MemoryStream* mstream_create() {
    return mstream_create_ex(0);
}

MemoryStream* mstream_open_ex(std::uint8_t* data,
                              std::size_t size,
                              std::uint32_t flags) {
    MemoryStream* s = allocate_stream();
    if (!s) return nullptr;

    s->data = data;
    s->size_or_capacity = size;
    s->position = 0;
    s->flags = flags;
    return s;
}

MemoryStream* mstream_open(std::uint8_t* data, std::size_t size) {
    return mstream_open_ex(data, size, 0);
}

void mstream_close(MemoryStream* stream) {
    if (!stream) return;

    // Exact branch recovered from testb $0x3, 0x0c(%stream):
    // free data only when neither low flag bit is set.
    if (stream->data && (stream->flags & 0x03u) == 0) {
        std::free(stream->data);
    }
    std::free(stream);
}

void mstream_close_nofree(MemoryStream* stream) {
    // Original function frees only the stream descriptor.
    std::free(stream);
}

std::size_t mstream_write(const void* source,
                          std::size_t element_size,
                          std::size_t count,
                          MemoryStream* stream) {
    if (!stream) return 0;

    std::size_t byte_count = 0;
    if (mul_overflow(element_size, count, byte_count)) return 0;
    if (byte_count > std::numeric_limits<std::size_t>::max() - stream->position) {
        return 0;
    }

    const std::size_t required = stream->position + byte_count;

    if (required > stream->size_or_capacity) {
        if ((stream->flags & MSTREAM_FIXED) != 0) {
            return 0;
        }

        std::size_t new_capacity = stream->size_or_capacity + kChunk;
        if (required > new_capacity) {
            // Matches: (required & 0xfffffc00) + 0x400
            new_capacity = (required & ~(kChunk - 1)) + kChunk;
        }

        void* grown = std::realloc(stream->data, new_capacity);
        if (!grown) return 0;

        stream->data = static_cast<std::uint8_t*>(grown);
        stream->size_or_capacity = new_capacity;
    }

    if (count == 0) return 0;

    const auto* src = static_cast<const std::uint8_t*>(source);
    for (std::size_t i = 0; i < count; ++i) {
        std::memcpy(stream->data + stream->position,
                    src + i * element_size,
                    element_size);
        stream->position += element_size;
    }

    // Assembly returns element_size * count, i.e. number of bytes.
    return byte_count;
}

std::size_t mstream_read(void* destination,
                         std::size_t element_size,
                         std::size_t count,
                         MemoryStream* stream) {
    if (!stream || count == 0) return 0;

    auto* dst = static_cast<std::uint8_t*>(destination);
    std::size_t bytes_read = 0;

    for (std::size_t i = 0; i < count; ++i) {
        if (element_size > stream->size_or_capacity -
                               (stream->position <= stream->size_or_capacity
                                    ? stream->position
                                    : stream->size_or_capacity)) {
            break;
        }
        if (stream->position + element_size > stream->size_or_capacity) {
            break;
        }

        std::memcpy(dst + bytes_read,
                    stream->data + stream->position,
                    element_size);
        stream->position += element_size;
        bytes_read += element_size;
    }

    return bytes_read;
}

void mstream_skip(std::size_t bytes, MemoryStream* stream) {
    if (stream) {
        // Original assembly performs no bounds check.
        stream->position += bytes;
    }
}

void mstream_reopen(MemoryStream* stream) {
    if (stream) stream->position = 0;
}

} // namespace rgloader

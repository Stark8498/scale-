#include "rgloader/blowfish.hpp"

#include <climits>
#include <cstring>
#include <stdexcept>

#include <openssl/blowfish.h>

namespace rgloader {

void bf_init(BlowfishContext& ctx,
             const std::uint8_t* key,
             std::size_t key_len) {
    if (key == nullptr && key_len != 0) {
        throw std::invalid_argument("key is null");
    }
    if (key_len == 0) {
        throw std::invalid_argument("Blowfish key must not be empty");
    }
    if (key_len > static_cast<std::size_t>(INT_MAX)) {
        throw std::invalid_argument("key is too large for BF_set_key");
    }

    static_assert(sizeof(BF_LONG) == sizeof(std::uint32_t),
                  "OpenSSL BF_LONG must be 32-bit");
    static_assert(sizeof(BF_KEY) == sizeof(BlowfishContext),
                  "OpenSSL BF_KEY layout differs from recovered RGLoader layout");

    BF_KEY native{};
    BF_set_key(&native,
               static_cast<int>(key_len),
               reinterpret_cast<const unsigned char*>(key));

    std::memcpy(&ctx, &native, sizeof(ctx));
}

} // namespace rgloader

#include <cstdio>
#include "rgloader/value_decoder.hpp"

#include "rgloader/mstream.hpp"

#include <cmath>
#include <cstdint>
#include <limits>
#include <new>
#include <utility>

namespace rgloader {

ValueDecoder::ValueDecoder(Decoder& decoder, NodeDecodeHook node_hook)
    : d_(decoder), node_hook_(std::move(node_hook)) {}

std::optional<std::string> ValueDecoder::decode_counted_cstring(bool allow_empty) {
    const std::uint32_t len32 = d_.decode_long();
    if (!d_.ok()) return std::nullopt;
    const std::size_t len = static_cast<std::size_t>(len32);

    if (len > max_string_bytes) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }
    if (len == 0) {
        if (!allow_empty) return std::nullopt;
        // Native handlers do not consume a trailing byte for zero-length
        // strings; the len+1 read only happens in the non-zero branch.
        return std::string{};
    }

    MemoryStream* ms = d_.stream();
    if (!ms || ms->position > ms->size_or_capacity) {
        d_.set_error(DecodeError::stream_read);
        return std::nullopt;
    }
    if (len == std::numeric_limits<std::size_t>::max() ||
        len + 1u > ms->size_or_capacity - ms->position) {
        d_.set_error(DecodeError::stream_read);
        return std::nullopt;
    }

    try {
        std::string out(len, '\0');
        if (len != 0 && mstream_read(out.data(), len, 1, ms) != len) {
            d_.set_error(DecodeError::stream_read);
            return std::nullopt;
        }
        std::uint8_t terminator = 0;
        if (mstream_read(&terminator, 1, 1, ms) != 1) {
            d_.set_error(DecodeError::stream_read);
            return std::nullopt;
        }
        // The assembly reads len+1 bytes but does not validate the final NUL.
        // We preserve that behavior and simply consume the extra byte.
        return out;
    } catch (const std::bad_alloc&) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }
}

std::optional<PortableValue> ValueDecoder::decode_string_value() {
    auto s = decode_counted_cstring(true);
    if (!s || !d_.ok()) return std::nullopt;
    PortableValue v;
    v.type = Ruby18Type::string;
    v.text = std::move(*s);
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_symbol_value() {
    auto s = decode_counted_cstring(true);
    if (!s || !d_.ok()) return std::nullopt;
    PortableValue v;
    v.type = Ruby18Type::symbol;
    v.text = std::move(*s);
    // Original Ruby 1.8 VALUE form is ID2SYM(id) = id<<8 | 0x0e.
    // We intentionally do not invent a numeric rb_intern() ID here.
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_bignum_value() {
    PortableValue v;
    v.type = Ruby18Type::bignum;

    const std::uint8_t sign = d_.decode_char();
    const std::uint32_t count32 = d_.decode_long();
    if (!d_.ok()) return std::nullopt;
    if (count32 > max_bignum_limbs) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }

    v.bignum.positive = sign != 0;
    try {
        v.bignum.limbs.reserve(count32);
        for (std::uint32_t i = 0; i < count32; ++i) {
            v.bignum.limbs.push_back(d_.decode_long());
            if (!d_.ok()) return std::nullopt;
        }
    } catch (const std::bad_alloc&) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_float_value() {
    PortableValue v;
    v.type = Ruby18Type::floating;

    const std::uint8_t negative = d_.decode_char();
    const std::uint32_t exponent_raw = d_.decode_long();
    const std::uint32_t mantissa_word = d_.decode_long();
    const std::uint32_t reserved_word = d_.decode_long();
    if (!d_.ok()) return std::nullopt;

    v.float_encoding.negative = negative != 0;
    v.float_encoding.exponent_raw = exponent_raw;
    v.float_encoding.mantissa_word = mantissa_word;
    v.float_encoding.reserved_word = reserved_word;

    // The code path multiplies the integer mantissa by a single-precision
    // constant from .rdata and then calls ldexp(mantissa_scaled, exponent).
    // The repo contains only .text disassembly, so that constant is not
    // directly recoverable here. 2^-32 is the high-confidence interpretation
    // of the normalization step; preserve raw fields above so callers are not
    // forced to trust the inference.
    const double mantissa_scaled =
        std::ldexp(static_cast<double>(mantissa_word), -32);
    const int exponent = static_cast<std::int32_t>(exponent_raw);
    v.floating = std::ldexp(mantissa_scaled, exponent);
    if (negative != 0) v.floating = -v.floating;
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_regexp_value() {
    PortableValue v;
    v.type = Ruby18Type::regexp;

    const std::uint32_t flags = d_.decode_long();
    auto pattern = decode_counted_cstring(true);
    const std::uint32_t reserved_word = d_.decode_long();
    if (!pattern || !d_.ok()) return std::nullopt;

    // The native code zeroes EAX immediately after reading reserved_word, so
    // rb_reg_new() starts with options=0 and folds only the flag-derived bits.
    std::uint32_t options = 0;
    // Exact branch priority recovered from assembly. These are Ruby 1.8
    // regexp option bits folded from serialized object flags before rb_reg_new.
    if (flags & 0x1000u) {
        options |= 0x20u;
    } else if (flags & 0x2000u) {
        options |= 0x30u;
    } else if (flags & 0x4000u) {
        options |= 0x40u;
    } else if (flags & 0x8000u) {
        options |= 0x10u;
    }

    v.regexp.serialized_flags = flags;
    v.regexp.reserved_word = reserved_word;
    v.regexp.effective_options = options;
    v.regexp.pattern = std::move(*pattern);
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_class_value() {
    PortableValue v;
    v.type = Ruby18Type::klass;

    v.klass.serialized_flags = d_.decode_long();
    auto name = decode_counted_cstring(true);
    if (!name || !d_.ok()) return std::nullopt;
    v.klass.name = std::move(*name);

    // Native loader: rb_intern(name) -> rb_const_get(Object, id), verifies
    // TYPE(value)==T_CLASS, writes serialized flags into the class object.
    // Portable reconstruction stores the intent instead of mutating Ruby VM.
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_object_value() {
    PortableValue v;
    v.type = Ruby18Type::object;

    // The native object handler consumes an initial u32 and does not use it
    // before reading the class-name length. Preserve rather than discard it.
    v.object.leading_word = d_.decode_long();
    auto class_name = decode_counted_cstring(true);
    if (!class_name || !d_.ok()) return std::nullopt;
    v.object.class_name = std::move(*class_name);

    const std::uint32_t ivar_count = d_.decode_long();
    if (!d_.ok()) return std::nullopt;
    if (ivar_count > max_object_ivars) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }

    try {
        v.object.ivars.reserve(ivar_count);
        for (std::uint32_t i = 0; i < ivar_count; ++i) {
            auto name = decode_counted_cstring(true);
            if (!name || !d_.ok()) return std::nullopt;
            auto child = decode_value();
            if (!child || !d_.ok()) return std::nullopt;
            PortableIvar iv;
            iv.name = std::move(*name);
            iv.value = std::make_shared<PortableValue>(std::move(*child));
            v.object.ivars.push_back(std::move(iv));
        }
    } catch (const std::bad_alloc&) {
        d_.set_error(DecodeError::allocation);
        return std::nullopt;
    }
    return v;
}

std::optional<PortableValue> ValueDecoder::decode_value() {
    const std::uint32_t tag = d_.decode_long();
    if (!d_.ok()) return std::nullopt;

    // RubyEncoder serialized-VALUE tags are 0..0x1b jump-table indices,
    // recovered from __decode_value (rgloader32.mingw.asm @0x65c85250). These
    // are NOT raw Ruby T_ codes; the earlier RUBY18_T_MASK/enum mapping was
    // wrong and made every real payload fail. Map recovered indices:
    //   0x04 float | 0x05 string | 0x06 regexp | 0x08 hash | 0x09 struct
    //   0x0a object | 0x0f rational | 0x14 symbol | 0x1b node
    //   0x12 undef  | 0x13 false | (0x00/03/07/0b/0c/0d/10/11/17..1a -> rb_fatal)
    PortableValue v;
    switch (tag) {
        case 0x04:
            return decode_float_value();
        case 0x05:
            return decode_string_value();
        case 0x15: {
            // Fixnum immediate: one u32 holding the Ruby tagged VALUE (n<<1)|1.
            // (Recovered from dims.rb: `:width => 650` serialized as 15 00 00 00
            //  15 05 00 00, i.e. tag 0x15 then 0x515 = (650<<1)|1.)
            const std::uint32_t w = d_.decode_long();
            if (!d_.ok()) return std::nullopt;
            v.type = Ruby18Type::fixnum;
            v.raw = w;
            v.fixnum = (w & 1u) ? static_cast<std::int32_t>(w) >> 1
                                : static_cast<std::int32_t>(w);
            return v;
        }
        case 0x06:
            return decode_regexp_value();
        case 0x14:
            return decode_symbol_value();

        case 0x1b:  // embedded NODE -> recurse via __decode_node
            if (node_hook_) {
                auto node = node_hook_(d_);
                if (!node) {
                    if (d_.ok()) d_.set_error(DecodeError::unsupported);
                    return std::nullopt;
                }
                v.type = Ruby18Type::node;
                v.node = std::move(*node);
                return v;
            }
            d_.set_error(DecodeError::unsupported);
            return std::nullopt;

        // Immediate constants (consume no further bytes).
        case 0x13:
            v.type = Ruby18Type::false_value;
            v.raw = RUBY18_QFALSE;
            return v;
        case 0x12:
            v.type = Ruby18Type::undef;
            v.raw = RUBY18_QUNDEF;
            return v;

        default:
            std::fprintf(stderr, "[UNSUP] value tag=0x%x (%u)\n", tag, tag);
            d_.set_error(DecodeError::unsupported);
            return std::nullopt;
    }
}

} // namespace rgloader

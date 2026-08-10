#pragma once

#include "ruby18_types.hpp"

#include <cstdint>
#include <memory>
#include <string>
#include <vector>

namespace rgloader {

struct PortableValue;
using PortableValuePtr = std::shared_ptr<PortableValue>;

struct PortableFloatEncoding {
    bool negative = false;
    std::uint32_t exponent_raw = 0;
    std::uint32_t mantissa_word = 0;
    // Consumed by the observed handler but overwritten before x87 math.
    std::uint32_t reserved_word = 0;
    bool scale_is_inferred = true;
};

struct PortableRegexp {
    std::uint32_t serialized_flags = 0;
    // A 32-bit word is consumed after the pattern in the native handler but
    // is overwritten/ignored before rb_reg_new(). Preserve it for fidelity.
    std::uint32_t reserved_word = 0;
    std::uint32_t effective_options = 0;
    std::string pattern;
};

struct PortableBignum {
    bool positive = true;
    std::vector<std::uint32_t> limbs;
};

struct PortableClassRef {
    std::uint32_t serialized_flags = 0;
    std::string name;
};

struct PortableIvar {
    std::string name;
    PortableValuePtr value;
};

struct PortableObject {
    // The native T_OBJECT handler consumes one leading u32 before the class
    // name. It is not used in the observed control-flow, so keep it raw.
    std::uint32_t leading_word = 0;
    std::string class_name;
    std::vector<PortableIvar> ivars;
};

struct PortableNodeRef {
    // Phase 3 reconstructs node schema separately. This marker preserves the
    // fact that the wire value is T_NODE without pretending we have a Ruby
    // NODE pointer in a portable runtime.
    bool present = true;
};

struct PortableValue {
    Ruby18Type type = Ruby18Type::none;

    // Raw VALUE-like integer used by immediate encodings (Fixnum, constants).
    std::uint32_t raw = 0;
    std::int32_t fixnum = 0;
    double floating = 0.0;
    PortableFloatEncoding float_encoding;
    std::string text;

    PortableRegexp regexp;
    PortableBignum bignum;
    PortableClassRef klass;
    PortableObject object;
    PortableNodeRef node;
};

} // namespace rgloader

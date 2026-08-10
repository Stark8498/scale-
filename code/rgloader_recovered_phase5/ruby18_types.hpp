#pragma once

#include <cstdint>

namespace rgloader {

// Ruby 1.8.7 builtin type tags (ruby.h, T_MASK = 0x3f).
// RGLoader's __decode_value reads one u32 tag and dispatches over 0..0x3f,
// matching this table exactly.
enum class Ruby18Type : std::uint32_t {
    none   = 0x00,
    nil    = 0x01,
    object = 0x02,
    klass  = 0x03,
    iclass = 0x04,
    module = 0x05,
    floating = 0x06,
    string = 0x07,
    regexp = 0x08,
    array  = 0x09,
    fixnum = 0x0a,
    hash   = 0x0b,
    structure = 0x0c,
    bignum = 0x0d,
    file   = 0x0e,

    true_value  = 0x20,
    false_value = 0x21,
    data   = 0x22,
    match  = 0x23,
    symbol = 0x24,

    blktag = 0x3b,
    undef  = 0x3c,
    varmap = 0x3d,
    scope  = 0x3e,
    node   = 0x3f
};

constexpr std::uint32_t RUBY18_T_MASK = 0x3fu;
constexpr std::uint32_t RUBY18_QFALSE = 0u;
constexpr std::uint32_t RUBY18_QTRUE  = 2u;
constexpr std::uint32_t RUBY18_QNIL   = 4u;
constexpr std::uint32_t RUBY18_QUNDEF = 6u;
constexpr std::uint32_t RUBY18_SYMBOL_FLAG = 0x0eu;

inline const char* ruby18_type_name(Ruby18Type t) noexcept {
    switch (t) {
        case Ruby18Type::none: return "T_NONE";
        case Ruby18Type::nil: return "T_NIL";
        case Ruby18Type::object: return "T_OBJECT";
        case Ruby18Type::klass: return "T_CLASS";
        case Ruby18Type::iclass: return "T_ICLASS";
        case Ruby18Type::module: return "T_MODULE";
        case Ruby18Type::floating: return "T_FLOAT";
        case Ruby18Type::string: return "T_STRING";
        case Ruby18Type::regexp: return "T_REGEXP";
        case Ruby18Type::array: return "T_ARRAY";
        case Ruby18Type::fixnum: return "T_FIXNUM";
        case Ruby18Type::hash: return "T_HASH";
        case Ruby18Type::structure: return "T_STRUCT";
        case Ruby18Type::bignum: return "T_BIGNUM";
        case Ruby18Type::file: return "T_FILE";
        case Ruby18Type::true_value: return "T_TRUE";
        case Ruby18Type::false_value: return "T_FALSE";
        case Ruby18Type::data: return "T_DATA";
        case Ruby18Type::match: return "T_MATCH";
        case Ruby18Type::symbol: return "T_SYMBOL";
        case Ruby18Type::blktag: return "T_BLKTAG";
        case Ruby18Type::undef: return "T_UNDEF";
        case Ruby18Type::varmap: return "T_VARMAP";
        case Ruby18Type::scope: return "T_SCOPE";
        case Ruby18Type::node: return "T_NODE";
    }
    return "UNKNOWN";
}

} // namespace rgloader

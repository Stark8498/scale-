#include "rgloader/mstream.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/value_decoder.hpp"

#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <string>
#include <vector>

using namespace rgloader;

static void u32(std::vector<std::uint8_t>& out, std::uint32_t v) {
    out.push_back(static_cast<std::uint8_t>(v));
    out.push_back(static_cast<std::uint8_t>(v >> 8));
    out.push_back(static_cast<std::uint8_t>(v >> 16));
    out.push_back(static_cast<std::uint8_t>(v >> 24));
}

static void cstr(std::vector<std::uint8_t>& out, const std::string& s) {
    u32(out, static_cast<std::uint32_t>(s.size()));
    out.insert(out.end(), s.begin(), s.end());
    out.push_back(0);
}

static PortableValue parse(std::vector<std::uint8_t>& b) {
    auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
    Decoder d(ms);
    ValueDecoder vd(d);
    auto v = vd.decode_value();
    assert(v && d.ok());
    mstream_close(ms);
    return *v;
}

int main() {
    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::true_value));
        auto v = parse(b);
        assert(v.raw == RUBY18_QTRUE);
    }

    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::fixnum));
        const std::int32_t n = -12345;
        const std::uint32_t raw = (static_cast<std::uint32_t>(n) << 1) | 1u;
        u32(b, raw);
        auto v = parse(b);
        assert(v.fixnum == n);
    }

    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::string));
        cstr(b, "hello");
        auto v = parse(b);
        assert(v.text == "hello");
    }

    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::symbol));
        cstr(b, "width");
        auto v = parse(b);
        assert(v.text == "width");
    }

    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::bignum));
        b.push_back(1); // positive
        u32(b, 2);     // two 32-bit limbs
        u32(b, 0x11223344u);
        u32(b, 0x55667788u);
        auto v = parse(b);
        assert(v.bignum.positive);
        assert(v.bignum.limbs.size() == 2);
        assert(v.bignum.limbs[1] == 0x55667788u);
    }

    {
        // fraction = 0.5, exponent 2 => 2.0
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::floating));
        b.push_back(0); // positive
        u32(b, 2);     // exponent
        u32(b, 0x80000000u); // hi -> 0.5
        u32(b, 0u);
        auto v = parse(b);
        assert(v.float_encoding.exponent_raw == 2u);
        assert(v.float_encoding.mantissa_word == 0x80000000u);
        assert(v.float_encoding.reserved_word == 0u);
        assert(std::fabs(v.floating - 2.0) < 1e-12);
    }

    {
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::regexp));
        u32(b, 0x1000u);
        cstr(b, "a+b");
        u32(b, 0x01u); // reserved/ignored native word
        auto v = parse(b);
        assert(v.regexp.pattern == "a+b");
        assert(v.regexp.reserved_word == 0x01u);
        assert(v.regexp.effective_options == 0x20u);
    }

    {
        // Object Foo with one ivar @x => Fixnum 7.
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::object));
        u32(b, 0xAABBCCDDu); // native leading/unused word
        cstr(b, "Foo");
        u32(b, 1);
        cstr(b, "@x");
        u32(b, static_cast<std::uint32_t>(Ruby18Type::fixnum));
        u32(b, (7u << 1) | 1u);
        auto v = parse(b);
        assert(v.object.leading_word == 0xAABBCCDDu);
        assert(v.object.class_name == "Foo");
        assert(v.object.ivars.size() == 1);
        assert(v.object.ivars[0].name == "@x");
        assert(v.object.ivars[0].value->fixnum == 7);
    }

    {
        // Zero-length strings consume no trailing NUL in the native branch.
        // Decode a following TRUE to verify stream alignment.
        std::vector<std::uint8_t> b;
        u32(b, static_cast<std::uint32_t>(Ruby18Type::string));
        u32(b, 0);
        u32(b, static_cast<std::uint32_t>(Ruby18Type::true_value));
        auto* ms = mstream_open_ex(b.data(), b.size(), MSTREAM_NOFREE);
        Decoder d(ms);
        ValueDecoder vd(d);
        auto s0 = vd.decode_value();
        auto t = vd.decode_value();
        assert(s0 && s0->text.empty());
        assert(t && t->type == Ruby18Type::true_value);
        assert(d.ok());
        mstream_close(ms);
    }

    std::cout << "phase4 tests: OK\n";
}

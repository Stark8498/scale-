#include "rgloader/ast_export.hpp"
#include "rgloader/blowfish.hpp"
#include "rgloader/portable_rgloader.hpp"
#include "rgloader/ruby18_node_types.hpp"

#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>

using namespace rgloader;

static void u32le(std::vector<std::uint8_t>& out, std::uint32_t v) {
    out.push_back(static_cast<std::uint8_t>(v));
    out.push_back(static_cast<std::uint8_t>(v >> 8));
    out.push_back(static_cast<std::uint8_t>(v >> 16));
    out.push_back(static_cast<std::uint8_t>(v >> 24));
}

static std::uint32_t node_flags(std::uint8_t type, std::uint32_t line = 0) {
    return (static_cast<std::uint32_t>(type) << 11u) | ((line & 0x1fffu) << 19u);
}

static std::string b64encode(const std::vector<std::uint8_t>& in) {
    static const char* table = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    std::string out;
    for (std::size_t i = 0; i < in.size(); i += 3) {
        const std::uint32_t a = in[i];
        const std::uint32_t b = (i + 1 < in.size()) ? in[i + 1] : 0;
        const std::uint32_t c = (i + 2 < in.size()) ? in[i + 2] : 0;
        const std::uint32_t x = (a << 16) | (b << 8) | c;
        out.push_back(table[(x >> 18) & 63]);
        out.push_back(table[(x >> 12) & 63]);
        out.push_back(i + 1 < in.size() ? table[(x >> 6) & 63] : '=');
        out.push_back(i + 2 < in.size() ? table[x & 63] : '=');
    }
    return out;
}

static std::vector<std::uint8_t> nrv_literal(const std::vector<std::uint8_t>& plain) {
    assert(plain.size() <= 16u);
    std::vector<std::uint8_t> out;
    const std::uint32_t n = static_cast<std::uint32_t>(plain.size());
    out.push_back(static_cast<std::uint8_t>(n >> 24));
    out.push_back(static_cast<std::uint8_t>(n >> 16));
    out.push_back(static_cast<std::uint8_t>(n >> 8));
    out.push_back(static_cast<std::uint8_t>(n));
    std::uint16_t bits = 0;
    for (std::size_t i = 0; i < plain.size(); ++i) bits |= static_cast<std::uint16_t>(1u << (15u - i));
    out.push_back(static_cast<std::uint8_t>(bits >> 8));
    out.push_back(static_cast<std::uint8_t>(bits));
    out.insert(out.end(), plain.begin(), plain.end());
    return out;
}

static std::string make_outer(const std::vector<std::uint8_t>& payload, std::uint32_t version = 5) {
    std::vector<std::uint8_t> outer;
    outer.push_back(0x01); u32le(outer, version);
    outer.push_back(0x04); u32le(outer, static_cast<std::uint32_t>(payload.size()));
    outer.push_back(0xff);
    outer.insert(outer.end(), payload.begin(), payload.end());
    return b64encode(outer);
}

int main() {
    std::vector<std::uint8_t> ast;
    u32le(ast, 0x80000000u);
    u32le(ast, node_flags(static_cast<std::uint8_t>(Ruby18NodeType::NIL_NODE), 42));

    {
        // Fail closed when no validator is supplied.
        PortableRGLoader loader;
        auto r = loader.load_base64(make_outer(ast));
        assert(!r.ok());
        assert(r.error == PortableLoadError::validation_required);
    }

    {
        PortableRGLoaderOptions opt;
        opt.validator = [](const OuterContainer&) { return ValidationDecision::invalid; };
        PortableRGLoader loader(opt);
        auto r = loader.load_base64(make_outer(ast));
        assert(!r.ok());
        assert(r.error == PortableLoadError::validation_failed);
    }

    {
        // Authorized, no transforms: outer -> NODE -> exporters.
        PortableRGLoaderOptions opt;
        opt.validator = [](const OuterContainer&) { return ValidationDecision::valid; };
        opt.node_options.current_source_file = "sample.rb";
        PortableRGLoader loader(opt);
        auto r = loader.load_base64(make_outer(ast));
        assert(r.ok());
        assert(r.root_node && r.root_node->is_node());
        assert(r.root_node->ptr->source_line == 42u);
        const auto json = ast_to_json(*r.root_node);
        const auto text = ast_to_text(*r.root_node);
        assert(json.find("NIL") != std::string::npos);
        assert(json.find("sample.rb") != std::string::npos);
        assert(text.find("line=42") != std::string::npos);
    }

    {
        // Authorized NRV2B stage.
        PortableRGLoaderOptions opt;
        opt.validator = [](const OuterContainer&) { return ValidationDecision::valid; };
        opt.transforms = {PayloadTransform::nrv2b_decompress};
        PortableRGLoader loader(opt);
        auto packed = nrv_literal(ast);
        auto r = loader.load_base64(make_outer(packed));
        assert(r.ok());
        assert(r.transformed_payload == ast);
        assert(r.root_node && r.root_node->is_node());
    }

    {
        // Full authorized transform chain: Blowfish decrypt -> NRV2B -> AST.
        const std::vector<std::uint8_t> key{'t','e','s','t','-','k','e','y'};
        auto packed = nrv_literal(ast);
        while ((packed.size() % 8u) != 0u) packed.push_back(0);
        BlowfishContext ctx{};
        bf_init(ctx, key.data(), key.size());
        bf_encrypt_buffer(ctx, packed.data(), packed.size());

        PortableRGLoaderOptions opt;
        opt.validator = [](const OuterContainer&) { return ValidationDecision::valid; };
        opt.key_provider = [key](const OuterContainer&) { return std::optional<std::vector<std::uint8_t>>(key); };
        opt.transforms = {PayloadTransform::blowfish_decrypt, PayloadTransform::nrv2b_decompress};
        PortableRGLoader loader(opt);
        auto r = loader.load_base64(make_outer(packed));
        assert(r.ok());
        assert(r.transformed_payload == ast);
        assert(r.root_node && r.root_node->is_node());
    }

    {
        // Decryption can never start without a validated key provider.
        PortableRGLoaderOptions opt;
        opt.validator = [](const OuterContainer&) { return ValidationDecision::valid; };
        opt.transforms = {PayloadTransform::blowfish_decrypt};
        PortableRGLoader loader(opt);
        auto r = loader.load_base64(make_outer(std::vector<std::uint8_t>(8, 0)));
        assert(!r.ok());
        assert(r.error == PortableLoadError::missing_key);
    }

    std::cout << "phase6 tests: OK\n";
}

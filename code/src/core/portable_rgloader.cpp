#include "rgloader/portable_rgloader.hpp"

#include "rgloader/blowfish.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/lzss_nrv2b.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/value_decoder.hpp"

#include <exception>
#include <stdexcept>
#include <utility>

namespace rgloader {

namespace {

PortableLoadResult decode_ast(std::vector<std::uint8_t> payload,
                              OuterContainer outer,
                              const PortableRGLoaderOptions& options) {
    PortableLoadResult out;
    out.outer = std::move(outer);
    out.transformed_payload = std::move(payload);

    auto* ms = mstream_open_ex(out.transformed_payload.data(),
                               out.transformed_payload.size(),
                               MSTREAM_NOFREE);
    if (!ms) {
        out.error = PortableLoadError::ast_decode_failed;
        out.message = "could not create AST memory stream";
        return out;
    }

    Decoder d(ms);
    try {
        if (options.root_kind == RootKind::node) {
            NodeDecoder nd(d, options.node_options);
            auto root = nd.decode_node();
            if (!root || !d.ok()) {
                out.error = PortableLoadError::ast_decode_failed;
                out.message = "portable NODE decoder rejected the payload";
            } else {
                out.root_node = std::move(*root);
            }
        } else {
            // A standalone VALUE can itself contain T_NODE. Use NodeDecoder's
            // integrated ValueDecoder so recursion stays wired both ways.
            NodeDecoder nd(d, options.node_options);
            auto root = nd.value_decoder().decode_value();
            if (!root || !d.ok()) {
                out.error = PortableLoadError::ast_decode_failed;
                out.message = "portable VALUE decoder rejected the payload";
            } else {
                out.root_value = std::move(*root);
            }
        }
    } catch (const std::exception& e) {
        out.error = PortableLoadError::ast_decode_failed;
        out.message = e.what();
    }

    mstream_close(ms);
    return out;
}

} // namespace

PortableRGLoader::PortableRGLoader(PortableRGLoaderOptions options)
    : options_(std::move(options)) {}

PortableLoadResult PortableRGLoader::fail(PortableLoadError e,
                                          std::string message,
                                          OuterContainer outer) const {
    PortableLoadResult out;
    out.error = e;
    out.message = std::move(message);
    out.outer = std::move(outer);
    return out;
}

PortableLoadResult PortableRGLoader::load_base64(std::string_view base64_text) const {
    try {
        return load_outer(parse_outer_container(base64_text));
    } catch (const std::exception& e) {
        return fail(PortableLoadError::outer_parse_failed, e.what());
    }
}

PortableLoadResult PortableRGLoader::load_outer(OuterContainer outer) const {
    if (options_.require_validation) {
        if (!options_.validator) {
            return fail(PortableLoadError::validation_required,
                        "validation callback is required before protected payload processing",
                        std::move(outer));
        }
        const ValidationDecision decision = options_.validator(outer);
        if (decision == ValidationDecision::unavailable) {
            return fail(PortableLoadError::validation_required,
                        "validator could not establish a valid authorization state",
                        std::move(outer));
        }
        if (decision == ValidationDecision::invalid) {
            return fail(PortableLoadError::validation_failed,
                        "container validation failed",
                        std::move(outer));
        }
    }

    std::vector<std::uint8_t> payload = outer.payload;

    try {
        for (const PayloadTransform stage : options_.transforms) {
            switch (stage) {
                case PayloadTransform::blowfish_decrypt: {
                    if (!options_.key_provider) {
                        return fail(PortableLoadError::missing_key,
                                    "Blowfish stage requested but no validated key provider was supplied",
                                    std::move(outer));
                    }
                    auto key = options_.key_provider(outer);
                    if (!key || key->empty()) {
                        return fail(PortableLoadError::missing_key,
                                    "validated key provider returned no key",
                                    std::move(outer));
                    }
                    if ((payload.size() % 8u) != 0u) {
                        return fail(PortableLoadError::invalid_block_size,
                                    "Blowfish payload length is not a multiple of 8 bytes",
                                    std::move(outer));
                    }
                    BlowfishContext ctx{};
                    bf_init(ctx, key->data(), key->size());
                    bf_decrypt_buffer(ctx, payload.data(), payload.size());
                    break;
                }

                case PayloadTransform::nrv2b_decompress: {
                    const auto r = lzss_decompress(payload.data(), payload.size());
                    payload = r.output;
                    break;
                }
            }
        }
    } catch (const std::exception& e) {
        return fail(PortableLoadError::transform_failed, e.what(), std::move(outer));
    }

    return decode_ast(std::move(payload), std::move(outer), options_);
}

const char* portable_load_error_name(PortableLoadError e) noexcept {
    switch (e) {
        case PortableLoadError::none: return "none";
        case PortableLoadError::outer_parse_failed: return "outer_parse_failed";
        case PortableLoadError::validation_required: return "validation_required";
        case PortableLoadError::validation_failed: return "validation_failed";
        case PortableLoadError::missing_key: return "missing_key";
        case PortableLoadError::invalid_block_size: return "invalid_block_size";
        case PortableLoadError::transform_failed: return "transform_failed";
        case PortableLoadError::ast_decode_failed: return "ast_decode_failed";
    }
    return "unknown";
}

} // namespace rgloader

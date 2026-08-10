#pragma once

#include "rgloader/node_decoder.hpp"
#include "rgloader/outer_format.hpp"
#include "rgloader/value_model.hpp"

#include <cstdint>
#include <functional>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace rgloader {

enum class ValidationDecision {
    unavailable,
    valid,
    invalid
};

enum class PayloadTransform {
    blowfish_decrypt,
    nrv2b_decompress
};

enum class RootKind {
    node,
    value
};

enum class PortableLoadError {
    none,
    outer_parse_failed,
    validation_required,
    validation_failed,
    missing_key,
    invalid_block_size,
    transform_failed,
    ast_decode_failed
};

using ValidationCallback = std::function<ValidationDecision(const OuterContainer&)>;
using KeyProvider = std::function<std::optional<std::vector<std::uint8_t>>(const OuterContainer&)>;

struct PortableRGLoaderOptions {
    // The portable pipeline intentionally fails closed unless a caller-provided
    // validator says the container is valid. The validator may implement the
    // original product's legitimate validation policy or a test fixture.
    bool require_validation = true;
    ValidationCallback validator;

    // Called only after validation succeeds and only if Blowfish decryption is
    // requested. Key extraction / license bypass logic is intentionally absent.
    KeyProvider key_provider;

    // Explicit stage order. No transform is auto-detected or guessed.
    std::vector<PayloadTransform> transforms;

    RootKind root_kind = RootKind::node;
    NodeDecoderOptions node_options;
};

struct PortableLoadResult {
    PortableLoadError error = PortableLoadError::none;
    std::string message;
    OuterContainer outer;
    std::vector<std::uint8_t> transformed_payload;
    std::optional<PortableNodeRef> root_node;
    std::optional<PortableValue> root_value;

    bool ok() const noexcept { return error == PortableLoadError::none; }
};

class PortableRGLoader {
public:
    explicit PortableRGLoader(PortableRGLoaderOptions options = {});

    PortableLoadResult load_base64(std::string_view base64_text) const;
    PortableLoadResult load_outer(OuterContainer outer) const;

private:
    PortableLoadResult fail(PortableLoadError e,
                            std::string message,
                            OuterContainer outer = {}) const;

    PortableRGLoaderOptions options_;
};

const char* portable_load_error_name(PortableLoadError e) noexcept;

} // namespace rgloader

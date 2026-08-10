#pragma once

#include "rgloader/node_model.hpp"
#include "rgloader/value_model.hpp"

#include <cstddef>
#include <cstdint>
#include <functional>
#include <optional>
#include <string>

namespace rgloader {

struct RubySourceOptions {
    std::size_t indent_width = 2;
    std::size_t max_depth = 256;
    bool emit_unknown_comments = true;
    bool emit_line_comments = false;
    bool prefer_elsif = true;
    bool prefer_unless_when_unambiguous = true;
    bool normalize_whitespace = true;
    bool prefer_rescue_modifier = true;
    bool emit_internal_node_comments = true;

    // Optional resolver for raw numeric Ruby IDs. Interned-name IDs do not use
    // this callback. Returning nullopt keeps the portable __id_0x... fallback.
    std::function<std::optional<std::string>(std::uint32_t)> id_resolver;
};

std::string ast_to_ruby(const PortableNodeRef& root,
                        RubySourceOptions options = {});

std::string value_to_ruby(const PortableValue& value,
                          RubySourceOptions options = {});

// Lightweight source cleanup used after semantic emission. It never rewrites
// expressions; it only normalizes trailing whitespace and excessive blank lines.
std::string cleanup_ruby_source(std::string source);

} // namespace rgloader

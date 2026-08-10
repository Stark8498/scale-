#pragma once

#include "node_model.hpp"
#include "value_model.hpp"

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

    // Optional resolver for raw numeric Ruby IDs. Interned-name IDs do not use
    // this callback. Returning nullopt keeps the portable __id_0x... fallback.
    std::function<std::optional<std::string>(std::uint32_t)> id_resolver;
};

std::string ast_to_ruby(const PortableNodeRef& root,
                        RubySourceOptions options = {});

std::string value_to_ruby(const PortableValue& value,
                          RubySourceOptions options = {});

} // namespace rgloader

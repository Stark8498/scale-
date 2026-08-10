#pragma once

#include "rgloader/ast_types.hpp"
#include "rgloader/value_model.hpp"

#include <cstddef>
#include <string>

namespace rgloader {

struct AstExportOptions {
    bool pretty_json = true;
    std::size_t max_depth = 4096;
};

std::string ast_to_json(const PortableNodeRef& root,
                        AstExportOptions options = {});
std::string value_to_json(const PortableValue& root,
                          AstExportOptions options = {});

std::string ast_to_text(const PortableNodeRef& root,
                        AstExportOptions options = {});
std::string value_to_text(const PortableValue& root,
                          AstExportOptions options = {});

} // namespace rgloader

#pragma once

#include <cstdint>
#include <memory>
#include <utility>

namespace rgloader {

struct PortableNode;
using PortableNodePtr = std::shared_ptr<PortableNode>;

enum class PortableNodeRefKind {
    null_node,
    immediate_one,
    immediate_minus_one,
    node
};

struct PortableNodeRef {
    PortableNodeRefKind kind = PortableNodeRefKind::null_node;
    PortableNodePtr ptr;

    static PortableNodeRef null() { return {}; }
    static PortableNodeRef one() {
        PortableNodeRef r;
        r.kind = PortableNodeRefKind::immediate_one;
        return r;
    }
    static PortableNodeRef minus_one() {
        PortableNodeRef r;
        r.kind = PortableNodeRefKind::immediate_minus_one;
        return r;
    }
    static PortableNodeRef from_node(PortableNodePtr p) {
        PortableNodeRef r;
        r.kind = PortableNodeRefKind::node;
        r.ptr = std::move(p);
        return r;
    }

    bool is_null() const noexcept { return kind == PortableNodeRefKind::null_node; }
    bool is_node() const noexcept { return kind == PortableNodeRefKind::node && static_cast<bool>(ptr); }
};

} // namespace rgloader

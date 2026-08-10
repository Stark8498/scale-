#include "rgloader/ruby_source.hpp"
#include "rgloader/ruby18_node_types.hpp"
#include "rgloader/ruby18_types.hpp"

#include <cassert>
#include <fstream>
#include <iostream>
#include <memory>
#include <string>
#include <utility>
#include <vector>

using namespace rgloader;
using NT = Ruby18NodeType;

static DecodedId id(const std::string& s) {
    DecodedId x;
    x.form = DecodedId::Form::interned_name;
    x.name = s;
    return x;
}

static PortableNodeRef node(NT t) {
    auto p = std::make_shared<PortableNode>();
    p->node_type = static_cast<std::uint8_t>(t);
    return PortableNodeRef::from_node(std::move(p));
}

static void set_node(PortableNodeField& f, PortableNodeRef n) {
    f.kind = PortableNodeFieldKind::node;
    f.node = std::move(n);
}

static void set_id(PortableNodeField& f, const std::string& s) {
    f.kind = PortableNodeFieldKind::id;
    f.id = id(s);
}

static void set_raw(PortableNodeField& f, std::uint32_t v) {
    f.kind = PortableNodeFieldKind::raw_long;
    f.raw_long = v;
}

static void set_value(PortableNodeField& f, PortableValue v) {
    f.kind = PortableNodeFieldKind::value;
    f.value = std::make_shared<PortableValue>(std::move(v));
}

static PortableValue fixnum(int v) {
    PortableValue x;
    x.type = Ruby18Type::fixnum;
    x.fixnum = v;
    x.raw = static_cast<std::uint32_t>((v << 1) | 1);
    return x;
}

static PortableValue stringv(const std::string& s) {
    PortableValue x;
    x.type = Ruby18Type::string;
    x.text = s;
    return x;
}

static PortableNodeRef lit(PortableValue v) {
    auto n = node(NT::LIT);
    set_value(n.ptr->u1, std::move(v));
    return n;
}

static PortableNodeRef str(const std::string& s) {
    auto n = node(NT::STR);
    set_value(n.ptr->u1, stringv(s));
    return n;
}

static PortableNodeRef var(NT t, const std::string& s) {
    auto n = node(t);
    set_id(n.ptr->u1, s);
    return n;
}

static PortableNodeRef array(const std::vector<PortableNodeRef>& xs) {
    if (xs.empty()) return node(NT::ZARRAY);
    PortableNodeRef next = PortableNodeRef::null();
    for (auto it = xs.rbegin(); it != xs.rend(); ++it) {
        auto a = node(NT::ARRAY);
        set_node(a.ptr->u1, *it);
        set_raw(a.ptr->u2, 1);
        if (!next.is_null()) set_node(a.ptr->u3, next);
        next = a;
    }
    return next;
}

static PortableNodeRef block(const std::vector<PortableNodeRef>& xs) {
    PortableNodeRef next = PortableNodeRef::null();
    for (auto it = xs.rbegin(); it != xs.rend(); ++it) {
        auto b = node(NT::BLOCK);
        set_node(b.ptr->u1, *it);
        if (!next.is_null()) set_node(b.ptr->u3, next);
        next = b;
    }
    return next;
}

static PortableNodeRef fcall(const std::string& name, const std::vector<PortableNodeRef>& args) {
    auto n = node(NT::FCALL);
    set_id(n.ptr->u2, name);
    if (!args.empty()) set_node(n.ptr->u3, array(args));
    return n;
}

static PortableNodeRef call(PortableNodeRef recv, const std::string& name,
                            const std::vector<PortableNodeRef>& args) {
    auto n = node(NT::CALL);
    set_node(n.ptr->u1, std::move(recv));
    set_id(n.ptr->u2, name);
    if (!args.empty()) set_node(n.ptr->u3, array(args));
    return n;
}

static PortableNodeRef scope(const std::vector<std::string>& locals, PortableNodeRef body) {
    auto s = node(NT::SCOPE);
    s.ptr->u1.kind = PortableNodeFieldKind::local_table;
    s.ptr->u1.local_table.serialized_count = static_cast<std::uint32_t>(locals.size() + 2);
    for (const auto& x : locals) s.ptr->u1.local_table.user_ids.push_back(id(x));
    set_node(s.ptr->u3, std::move(body));
    return s;
}

int main() {
    // x = 1
    auto asgn = node(NT::LASGN);
    set_id(asgn.ptr->u1, "x");
    set_node(asgn.ptr->u2, lit(fixnum(1)));

    // if x; puts("yes"); else puts("no"); end
    auto cond = node(NT::IF);
    set_node(cond.ptr->u1, var(NT::LVAR, "x"));
    set_node(cond.ptr->u2, fcall("puts", {str("yes")}));
    set_node(cond.ptr->u3, fcall("puts", {str("no")}));

    auto top = block({asgn, cond});
    const std::string src1 = ast_to_ruby(top);
    assert(src1.find("x = 1") != std::string::npos);
    assert(src1.find("if x") != std::string::npos);
    assert(src1.find("puts(\"yes\")") != std::string::npos);
    assert(src1.find("puts(\"no\")") != std::string::npos);

    // def add(a, b); a + b; end
    auto args = node(NT::ARGS);
    set_raw(args.ptr->u3, 2);
    auto plus = call(var(NT::LVAR, "a"), "+", {var(NT::LVAR, "b")});
    auto method_scope = scope({"a", "b"}, block({args, plus}));
    auto defn = node(NT::DEFN);
    set_id(defn.ptr->u2, "add");
    set_node(defn.ptr->u3, method_scope);

    auto class_scope = scope({}, block({defn}));
    auto klass = node(NT::CLASS_NODE);
    set_node(klass.ptr->u1, var(NT::CONST_NODE, "Demo"));
    set_node(klass.ptr->u2, class_scope);

    const std::string src2 = ast_to_ruby(klass);
    assert(src2.find("class Demo") != std::string::npos);
    assert(src2.find("def add(a, b)") != std::string::npos);
    assert(src2.find("a + b") != std::string::npos);

    // Optional parameter recovery: def greet(name = "world")
    auto opt_assign = node(NT::LASGN);
    set_id(opt_assign.ptr->u1, "name");
    set_node(opt_assign.ptr->u2, str("world"));
    auto opt_args = node(NT::ARGS);
    set_node(opt_args.ptr->u1, block({opt_assign}));
    set_raw(opt_args.ptr->u3, 0);
    auto greet_scope = scope({"name"}, block({opt_args, fcall("puts", {var(NT::LVAR, "name")})}));
    auto greet = node(NT::DEFN);
    set_id(greet.ptr->u2, "greet");
    set_node(greet.ptr->u3, greet_scope);
    const std::string src3 = ast_to_ruby(greet);
    assert(src3.find("def greet(name = \"world\")") != std::string::npos);

    std::ofstream sample("phase7_sample_recovered.rb");
    sample << src1 << "\n" << src2 << "\n" << src3;
    sample.close();

    std::cout << "phase7 tests: OK\n";
    return 0;
}

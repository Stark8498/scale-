#include "rgloader/ruby_source.hpp"
#include "rgloader/ruby18_node_types.hpp"
#include "rgloader/ruby18_types.hpp"

#include <cassert>
#include <fstream>
#include <iostream>
#include <memory>
#include <string>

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

static PortableValue symbolv(const std::string& s) {
    PortableValue v;
    v.type = Ruby18Type::symbol;
    v.text = s;
    return v;
}

static PortableValue stringv(const std::string& s) {
    PortableValue v;
    v.type = Ruby18Type::string;
    v.text = s;
    return v;
}

static PortableValue classv(const std::string& s) {
    PortableValue v;
    v.type = Ruby18Type::klass;
    v.klass.name = s;
    return v;
}

static PortableNodeRef lit_symbol(const std::string& s) {
    auto n = node(NT::LIT);
    set_value(n.ptr->u1, symbolv(s));
    return n;
}

static PortableNodeRef var(const std::string& s) {
    auto n = node(NT::LVAR);
    set_id(n.ptr->u1, s);
    return n;
}

static PortableNodeRef fcall(const std::string& name) {
    auto n = node(NT::FCALL);
    set_id(n.ptr->u2, name);
    return n;
}

int main() {
    // NEW_ALIAS(n,o) stores fitem nodes, normally NODE_LIT(Symbol).
    auto al = node(NT::ALIAS);
    set_node(al.ptr->u1, lit_symbol("new_name"));
    set_node(al.ptr->u2, lit_symbol("old_name"));
    assert(ast_to_ruby(al).find("alias new_name old_name") != std::string::npos);

    // NEW_UNDEF(i) stores the fitem node in u2, not a direct ID.
    auto un = node(NT::UNDEF_NODE);
    set_node(un.ptr->u2, lit_symbol("old_name"));
    assert(ast_to_ruby(un).find("undef old_name") != std::string::npos);

    // NODE_OPT_N is Ruby's internal -n/-p loop wrapper.
    auto optn = node(NT::OPT_N);
    set_node(optn.ptr->u2, fcall("process_line"));
    const std::string optn_src = ast_to_ruby(optn);
    assert(optn_src.find("while gets") != std::string::npos);
    assert(optn_src.find("process_line()") != std::string::npos);

    // nd_state=0 is the post-test form: begin ... end while cond.
    auto post = node(NT::WHILE);
    set_node(post.ptr->u1, var("keep_going"));
    set_node(post.ptr->u2, fcall("tick"));
    set_raw(post.ptr->u3, 0);
    const std::string post_src = ast_to_ruby(post);
    assert(post_src.find("begin\n") != std::string::npos);
    assert(post_src.find("end while keep_going") != std::string::npos);

    // nd_state=1 is used for ordinary pre-test loops (and also modifier loops),
    // so the portable decompiler deliberately emits the unambiguous block form.
    auto pre = node(NT::UNTIL);
    set_node(pre.ptr->u1, var("done"));
    set_node(pre.ptr->u2, fcall("tick"));
    set_raw(pre.ptr->u3, 1);
    const std::string pre_src = ast_to_ruby(pre);
    assert(pre_src.find("until done\n") != std::string::npos);
    assert(pre_src.find("end until") == std::string::npos);

    // An IF with only its false branch populated is the shape produced by
    // NEW_UNLESS(c, body, 0); recover `unless` when unambiguous.
    auto unless_n = node(NT::IF);
    set_node(unless_n.ptr->u1, var("ready"));
    set_node(unless_n.ptr->u3, fcall("prepare"));
    assert(ast_to_ruby(unless_n).find("unless ready") != std::string::npos);

    // Nested IF in an else branch is emitted as cleaner `elsif`.
    auto child = node(NT::IF);
    set_node(child.ptr->u1, var("b"));
    set_node(child.ptr->u2, fcall("two"));
    set_node(child.ptr->u3, fcall("three"));
    auto parent = node(NT::IF);
    set_node(parent.ptr->u1, var("a"));
    set_node(parent.ptr->u2, fcall("one"));
    set_node(parent.ptr->u3, child);
    const std::string if_src = ast_to_ruby(parent);
    assert(if_src.find("elsif b") != std::string::npos);

    // NODE_CREF is runtime lexical metadata. When its class VALUE is known,
    // reduce it to the class/module name rather than inventing source syntax.
    auto cref = node(NT::CREF);
    set_value(cref.ptr->u1, classv("Demo"));
    assert(ast_to_ruby(cref).find("Demo") != std::string::npos);

    // DMETHOD/BMETHOD bodies are created by define_method at runtime and do
    // not carry the method name in the node itself. Keep an explicit marker.
    auto dm = node(NT::DMETHOD);
    set_value(dm.ptr->u3, stringv("method_payload"));
    assert(ast_to_ruby(dm).find("__rgloader_dmethod__") != std::string::npos);
    auto bm = node(NT::BMETHOD);
    set_value(bm.ptr->u3, stringv("proc_payload"));
    assert(ast_to_ruby(bm).find("__rgloader_bmethod__") != std::string::npos);

    // Whitespace cleanup: trim trailing spaces and collapse repeated blanks.
    const std::string cleaned = cleanup_ruby_source("a = 1   \n\n\n b = 2\t\n");
    assert(cleaned == "a = 1\n\n b = 2\n");

    std::ofstream sample("phase10_sample_recovered.rb");
    sample << "def old_name; 1; end\n";
    sample << ast_to_ruby(al);
    sample << ast_to_ruby(un);
    sample << optn_src;
    sample << post_src;
    sample << pre_src;
    sample << ast_to_ruby(unless_n);
    sample << if_src;
    sample << "Demo = Object unless defined?(Demo)\n";
    sample << "__rgloader_dmethod__ = ->(x) { x }\n";
    sample << "__rgloader_bmethod__ = ->(x) { x }\n";
    sample.close();

    std::cout << "phase10 tests: OK\n";
    return 0;
}

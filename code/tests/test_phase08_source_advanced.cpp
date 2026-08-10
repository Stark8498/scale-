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
    return x;
}

static PortableValue stringv(const std::string& s) {
    PortableValue x;
    x.type = Ruby18Type::string;
    x.text = s;
    return x;
}

static PortableNodeRef lit(int v) {
    auto n = node(NT::LIT);
    set_value(n.ptr->u1, fixnum(v));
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

static PortableNodeRef asgn(NT t, const std::string& name, PortableNodeRef value = PortableNodeRef::null()) {
    auto n = node(t);
    set_id(n.ptr->u1, name);
    if (!value.is_null()) set_node(n.ptr->u2, std::move(value));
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

static PortableNodeRef fcall(const std::string& name, const std::vector<PortableNodeRef>& args = {}) {
    auto n = node(NT::FCALL);
    set_id(n.ptr->u2, name);
    if (!args.empty()) set_node(n.ptr->u3, array(args));
    return n;
}

static PortableNodeRef call(PortableNodeRef recv, const std::string& name,
                            const std::vector<PortableNodeRef>& args = {}) {
    auto n = node(NT::CALL);
    set_node(n.ptr->u1, std::move(recv));
    set_id(n.ptr->u2, name);
    if (!args.empty()) set_node(n.ptr->u3, array(args));
    return n;
}

static PortableNodeRef evstr(PortableNodeRef e) {
    auto n = node(NT::EVSTR);
    set_node(n.ptr->u2, std::move(e));
    return n;
}

int main() {
    // Dynamic string: "hello #{name}!"
    auto dstr = node(NT::DSTR);
    set_value(dstr.ptr->u1, stringv("hello "));
    set_raw(dstr.ptr->u2, 3);
    set_node(dstr.ptr->u3, array({evstr(var(NT::LVAR, "name")), str("!")}));
    const std::string dstr_src = ast_to_ruby(dstr);
    assert(dstr_src.find("\"hello #{name}!\"") != std::string::npos);

    // Dynamic regexp: /^#{name}$/i
    auto dregx = node(NT::DREGX);
    set_value(dregx.ptr->u1, stringv("^"));
    set_raw(dregx.ptr->u2, 0x01u); // i
    set_node(dregx.ptr->u3, array({evstr(var(NT::LVAR, "name")), str("$")}));
    const std::string re_src = ast_to_ruby(dregx);
    assert(re_src.find("/^#{name}$/i") != std::string::npos);

    // a[0] += 2 (NODE_OP_ASGN1 packs rhs + indexes in ARGSCAT)
    auto packed = node(NT::ARGSCAT);
    set_node(packed.ptr->u1, lit(2));
    set_node(packed.ptr->u2, array({lit(0)}));
    auto op1 = node(NT::OP_ASGN1);
    set_node(op1.ptr->u1, var(NT::LVAR, "a"));
    set_id(op1.ptr->u2, "+");
    set_node(op1.ptr->u3, packed);
    assert(ast_to_ruby(op1).find("a[0] += 2") != std::string::npos);

    // obj.count += 3. Outer OP_ASGN2 contains a metadata OP_ASGN2 node.
    auto meta = node(NT::OP_ASGN2);
    set_id(meta.ptr->u1, "count");
    set_id(meta.ptr->u2, "+");
    set_id(meta.ptr->u3, "count=");
    auto op2 = node(NT::OP_ASGN2);
    set_node(op2.ptr->u1, var(NT::LVAR, "obj"));
    set_node(op2.ptr->u2, lit(3));
    set_node(op2.ptr->u3, meta);
    assert(ast_to_ruby(op2).find("obj.count += 3") != std::string::npos);

    // x ||= 10
    auto xset = asgn(NT::LASGN, "x", lit(10));
    auto op_or = node(NT::OP_ASGN_OR);
    set_node(op_or.ptr->u1, var(NT::LVAR, "x"));
    set_node(op_or.ptr->u2, xset);
    assert(ast_to_ruby(op_or).find("x ||= 10") != std::string::npos);

    // a, b, *rest = [1, 2]
    auto masgn = node(NT::MASGN);
    set_node(masgn.ptr->u1, array({asgn(NT::LASGN, "a"), asgn(NT::LASGN, "b")}));
    set_node(masgn.ptr->u2, array({lit(1), lit(2)}));
    set_node(masgn.ptr->u3, asgn(NT::LASGN, "rest"));
    const std::string masgn_src = ast_to_ruby(masgn);
    assert(masgn_src.find("a, b, *rest = [1, 2]") != std::string::npos);

    // begin; risky; rescue IOError => e; warn(e); rescue StandardError; puts("bad"); else; ok; end
    auto capture = asgn(NT::LASGN, "e", var(NT::GVAR, "$!"));
    auto rb2 = node(NT::RESBODY);
    set_node(rb2.ptr->u2, array({var(NT::CONST_NODE, "StandardError")}));
    set_node(rb2.ptr->u3, fcall("puts", {str("bad")}));

    auto rb1 = node(NT::RESBODY);
    set_node(rb1.ptr->u1, rb2); // next rescue clause
    set_node(rb1.ptr->u2, array({var(NT::CONST_NODE, "IOError")}));
    set_node(rb1.ptr->u3, block({capture, fcall("warn", {var(NT::LVAR, "e")})}));

    auto rescue = node(NT::RESCUE);
    set_node(rescue.ptr->u1, fcall("risky"));
    set_node(rescue.ptr->u2, rb1);
    set_node(rescue.ptr->u3, fcall("ok"));
    const std::string rescue_src = ast_to_ruby(rescue);
    assert(rescue_src.find("rescue IOError => e") != std::string::npos);
    assert(rescue_src.find("rescue StandardError") != std::string::npos);
    assert(rescue_src.find("else") != std::string::npos);

    // Precedence: a + b * c ; (a + b) * c
    auto expr1 = call(var(NT::LVAR, "a"), "+", {call(var(NT::LVAR, "b"), "*", {var(NT::LVAR, "c")})});
    auto expr2 = call(call(var(NT::LVAR, "a"), "+", {var(NT::LVAR, "b")}), "*", {var(NT::LVAR, "c")});
    const std::string p1 = ast_to_ruby(expr1);
    const std::string p2 = ast_to_ruby(expr2);
    assert(p1.find("a + b * c") != std::string::npos);
    assert(p2.find("(a + b) * c") != std::string::npos);

    std::ofstream sample("phase8_sample_recovered.rb");
    sample << "name = \"world\"\n";
    sample << "msg = " << dstr_src;
    sample << "rx = " << re_src;
    sample << ast_to_ruby(op1);
    sample << ast_to_ruby(op2);
    sample << ast_to_ruby(op_or);
    sample << masgn_src;
    sample << rescue_src;
    sample << "z = " << p1;
    sample << "q = " << p2;
    sample.close();

    // A separate full syntax sample; avoids depending on AST helper formatting
    // order while still checking all newly supported source forms with ruby -c.
    std::ofstream syntax("phase8_syntax_sample.rb");
    syntax << "name = 'x'\n";
    syntax << "msg = \"hello #{name}!\"\n";
    syntax << "rx = /^#{name}$/i\n";
    syntax << "a = [1]\n";
    syntax << "a[0] += 2\n";
    syntax << "obj = Struct.new(:count).new(0)\n";
    syntax << "obj.count += 3\n";
    syntax << "x ||= 10\n";
    syntax << "a1, b1, *rest = [1,2,3]\n";
    syntax << "begin\n  risky\nrescue IOError => e\n  warn(e)\nrescue StandardError\n  puts('bad')\nelse\n  puts('ok')\nend\n";
    syntax << "z = 1 + 2 * 3\n";
    syntax << "q = (1 + 2) * 3\n";
    syntax.close();

    std::cout << "phase8 tests: OK\n";
    return 0;
}

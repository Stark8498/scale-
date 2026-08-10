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

static PortableValue regexpv(const std::string& pattern, std::uint32_t options = 0) {
    PortableValue x;
    x.type = Ruby18Type::regexp;
    x.regexp.pattern = pattern;
    x.regexp.effective_options = options;
    return x;
}

static PortableNodeRef lit(int v) {
    auto n = node(NT::LIT);
    set_value(n.ptr->u1, fixnum(v));
    return n;
}

static PortableNodeRef regexp_lit(const std::string& pattern, std::uint32_t options = 0) {
    auto n = node(NT::LIT);
    set_value(n.ptr->u1, regexpv(pattern, options));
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

static PortableNodeRef fcall(const std::string& name, const std::vector<PortableNodeRef>& args = {}) {
    auto n = node(NT::FCALL);
    set_id(n.ptr->u2, name);
    if (!args.empty()) set_node(n.ptr->u3, array(args));
    return n;
}

int main() {
    // $2
    auto nth = node(NT::NTH_REF);
    set_raw(nth.ptr->u2, 2);
    assert(ast_to_ruby(nth).find("$2") != std::string::npos);

    // $&, $`, $', $+
    const std::vector<std::pair<char, std::string>> backrefs = {
        {'&', "$&"}, {'`', "$`"}, {'\'', "$'"}, {'+', "$+"}
    };
    for (const auto& [ch, text] : backrefs) {
        auto br = node(NT::BACK_REF);
        set_raw(br.ptr->u2, static_cast<std::uint32_t>(static_cast<unsigned char>(ch)));
        assert(ast_to_ruby(br).find(text) != std::string::npos);
    }

    // NODE_MATCH: regexp matched against $_ by Ruby 1.8 evaluator.
    auto match = node(NT::MATCH);
    set_value(match.ptr->u1, regexpv("foo"));
    assert(ast_to_ruby(match).find("/foo/ =~ $_") != std::string::npos);

    // NODE_MATCH2: regexp =~ value.
    auto match2 = node(NT::MATCH2);
    set_node(match2.ptr->u1, regexp_lit("foo"));
    set_node(match2.ptr->u2, var(NT::LVAR, "text"));
    assert(ast_to_ruby(match2).find("/foo/ =~ text") != std::string::npos);

    // NODE_MATCH3 preserves source orientation: value =~ regexp.
    auto match3 = node(NT::MATCH3);
    set_node(match3.ptr->u1, regexp_lit("bar"));
    set_node(match3.ptr->u2, var(NT::LVAR, "text"));
    assert(ast_to_ruby(match3).find("text =~ /bar/") != std::string::npos);

    // foo(1, &blk): BLOCK_PASS u1=args, u2=block object, u3=actual call.
    auto args = array({lit(1)});
    auto inner_call = node(NT::FCALL);
    set_id(inner_call.ptr->u2, "foo");
    set_node(inner_call.ptr->u3, args);
    auto bp = node(NT::BLOCK_PASS);
    set_node(bp.ptr->u1, args);
    set_node(bp.ptr->u2, var(NT::LVAR, "blk"));
    set_node(bp.ptr->u3, inner_call);
    assert(ast_to_ruby(bp).find("foo(1, &blk)") != std::string::npos);

    auto member_call = node(NT::CALL);
    set_node(member_call.ptr->u1, var(NT::LVAR, "obj"));
    set_id(member_call.ptr->u2, "foo");
    set_node(member_call.ptr->u3, args);
    auto member_bp = node(NT::BLOCK_PASS);
    set_node(member_bp.ptr->u1, args);
    set_node(member_bp.ptr->u2, var(NT::LVAR, "blk"));
    set_node(member_bp.ptr->u3, member_call);
    assert(ast_to_ruby(member_bp).find("obj.foo(1, &blk)") != std::string::npos);

    auto super_call = node(NT::SUPER);
    set_node(super_call.ptr->u3, args);
    auto super_bp = node(NT::BLOCK_PASS);
    set_node(super_bp.ptr->u1, args);
    set_node(super_bp.ptr->u2, var(NT::LVAR, "blk"));
    set_node(super_bp.ptr->u3, super_call);
    assert(ast_to_ruby(super_bp).find("super(1, &blk)") != std::string::npos);

    // Flip-flop nodes are source-level range syntax when used as conditions.
    auto flip2 = node(NT::FLIP2);
    set_node(flip2.ptr->u1, var(NT::LVAR, "start_cond"));
    set_node(flip2.ptr->u2, var(NT::LVAR, "end_cond"));
    auto if_flip = node(NT::IF);
    set_node(if_flip.ptr->u1, flip2);
    set_node(if_flip.ptr->u2, fcall("hit"));
    const std::string flip_src = ast_to_ruby(if_flip);
    assert(flip_src.find("if start_cond..end_cond") != std::string::npos);

    auto flip3 = node(NT::FLIP3);
    set_node(flip3.ptr->u1, var(NT::LVAR, "start_cond"));
    set_node(flip3.ptr->u2, var(NT::LVAR, "end_cond"));
    auto if_flip3 = node(NT::IF);
    set_node(if_flip3.ptr->u1, flip3);
    set_node(if_flip3.ptr->u2, fcall("hit3"));
    assert(ast_to_ruby(if_flip3).find("if start_cond...end_cond") != std::string::npos);

    // NODE_ATTRSET is an internal attr-writer method body; argument name is
    // absent, so the decompiler uses an explicit placeholder.
    auto attrset = node(NT::ATTRSET);
    set_id(attrset.ptr->u1, "@name");
    assert(ast_to_ruby(attrset).find("@name = __rgloader_value") != std::string::npos);

    // END { ... } is represented as ITER whose iterator is NODE_POSTEXE.
    auto post = node(NT::POSTEXE);
    auto end_iter = node(NT::ITER);
    set_node(end_iter.ptr->u2, fcall("puts", {lit(9)}));
    set_node(end_iter.ptr->u3, post);
    const std::string end_src = ast_to_ruby(end_iter);
    assert(end_src.find("END {") != std::string::npos);
    assert(end_src.find("puts(9)") != std::string::npos);

    // Generate a source file from the actual Phase 9 decompiler paths and run
    // ruby -c on it from build_and_test.sh.
    std::ofstream sample("phase9_sample_recovered.rb");
    sample << "text = 'foobar'\n";
    sample << "blk = proc { |x| x }\n";
    sample << ast_to_ruby(match2);
    sample << ast_to_ruby(match3);
    sample << ast_to_ruby(bp);
    sample << flip_src;
    sample << ast_to_ruby(if_flip3);
    sample << ast_to_ruby(attrset);
    sample << ast_to_ruby(fcall("puts", {nth}));
    sample << end_src;
    sample.close();

    std::cout << "phase9 tests: OK\n";
    return 0;
}

#include "ruby_source.hpp"

#include "ruby18_node_types.hpp"
#include "ruby18_types.hpp"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <iomanip>
#include <sstream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace rgloader {
namespace {

using NT = Ruby18NodeType;

bool is_node_type(const PortableNodeRef& ref, NT t) {
    return ref.is_node() && ref.ptr->node_type == static_cast<std::uint8_t>(t);
}

std::string ruby_escape(const std::string& s, char quote = '"') {
    std::ostringstream o;
    for (unsigned char c : s) {
        switch (c) {
            case '\\': o << "\\\\"; break;
            case '\n': o << "\\n"; break;
            case '\r': o << "\\r"; break;
            case '\t': o << "\\t"; break;
            case '\f': o << "\\f"; break;
            case '\b': o << "\\b"; break;
            default:
                if (c == static_cast<unsigned char>(quote)) {
                    o << '\\' << static_cast<char>(c);
                } else if (c < 0x20 || c == 0x7f) {
                    o << "\\x" << std::hex << std::setw(2) << std::setfill('0')
                      << static_cast<unsigned>(c) << std::dec;
                } else {
                    o << static_cast<char>(c);
                }
        }
    }
    return o.str();
}

bool symbol_can_be_bare(const std::string& s) {
    if (s.empty()) return false;
    static const std::vector<std::string> ops = {
        "+", "-", "*", "/", "%", "**", "==", "===", "!=", "=~", "!~",
        "<", "<=", ">", ">=", "<=>", "<<", ">>", "&", "|", "^", "~",
        "[]", "[]=", "+@", "-@", "`"
    };
    if (std::find(ops.begin(), ops.end(), s) != ops.end()) return true;

    std::size_t i = 0;
    if (s[0] == '@') {
        ++i;
        if (i < s.size() && s[i] == '@') ++i;
    } else if (s[0] == '$') {
        ++i;
    }
    if (i >= s.size() || !(std::isalpha(static_cast<unsigned char>(s[i])) || s[i] == '_')) return false;
    ++i;
    while (i < s.size() && (std::isalnum(static_cast<unsigned char>(s[i])) || s[i] == '_')) ++i;
    if (i < s.size() && (s[i] == '?' || s[i] == '!' || s[i] == '=')) ++i;
    return i == s.size();
}

class RubyWriter {
public:
    explicit RubyWriter(RubySourceOptions options) : options_(std::move(options)) {}

    std::string program(const PortableNodeRef& root) {
        std::ostringstream o;
        if (is_node_type(root, NT::SCOPE)) {
            emit_scope_body(o, *root.ptr, 0, 0, false);
        } else {
            emit_statement(o, root, 0, 0);
        }
        return o.str();
    }

    std::string value_root(const PortableValue& value) {
        return value_expr(value, 0);
    }

private:
    void check_depth(std::size_t depth) const {
        if (depth > options_.max_depth) throw std::runtime_error("Ruby source depth exceeded");
    }

    std::string indent(std::size_t level) const {
        return std::string(level * options_.indent_width, ' ');
    }

    std::string id_name(const DecodedId& id) const {
        if (id.form == DecodedId::Form::interned_name) return id.name;
        if (options_.id_resolver) {
            auto resolved = options_.id_resolver(id.raw);
            if (resolved) return *resolved;
        }
        std::ostringstream o;
        o << "__id_0x" << std::hex << std::setw(8) << std::setfill('0') << id.raw << std::dec;
        return o.str();
    }

    std::string field_id(const PortableNodeField& f) const {
        return f.id ? id_name(*f.id) : "__missing_id";
    }

    PortableNodeRef field_node(const PortableNodeField& f) const {
        return f.kind == PortableNodeFieldKind::node ? f.node : PortableNodeRef::null();
    }

    std::string field_expr(const PortableNodeField& f, std::size_t depth) {
        switch (f.kind) {
            case PortableNodeFieldKind::none:
                return "nil";
            case PortableNodeFieldKind::node:
                return expr(f.node, depth + 1);
            case PortableNodeFieldKind::id:
                return f.id ? id_name(*f.id) : "__missing_id";
            case PortableNodeFieldKind::value:
                return f.value ? value_expr(*f.value, depth + 1) : "nil";
            case PortableNodeFieldKind::raw_long:
                return std::to_string(f.raw_long);
            case PortableNodeFieldKind::local_table:
                return "nil";
            case PortableNodeFieldKind::global_entry_from_field1:
                return f.global_entry.field1_id ? id_name(*f.global_entry.field1_id) : "nil";
        }
        return "nil";
    }

    std::string value_expr(const PortableValue& v, std::size_t depth) {
        check_depth(depth);
        std::ostringstream o;
        switch (v.type) {
            case Ruby18Type::nil: return "nil";
            case Ruby18Type::true_value: return "true";
            case Ruby18Type::false_value: return "false";
            case Ruby18Type::undef: return "nil";
            case Ruby18Type::fixnum: return std::to_string(v.fixnum);
            case Ruby18Type::floating:
                if (std::isfinite(v.floating)) {
                    o << std::setprecision(17) << v.floating;
                    return o.str();
                }
                return "Float::NAN";
            case Ruby18Type::string:
                return "\"" + ruby_escape(v.text) + "\"";
            case Ruby18Type::symbol:
                if (symbol_can_be_bare(v.text)) return ":" + v.text;
                return ":\"" + ruby_escape(v.text) + "\"";
            case Ruby18Type::regexp: {
                std::string p;
                for (char c : v.regexp.pattern) {
                    if (c == '/' || c == '\\') p.push_back('\\');
                    p.push_back(c);
                }
                o << '/' << p << '/';
                const std::uint32_t opt = v.regexp.effective_options;
                if (opt & 0x01u) o << 'i';
                if (opt & 0x02u) o << 'x';
                if (opt & 0x04u) o << 'm';
                return o.str();
            }
            case Ruby18Type::bignum: {
                if (v.bignum.limbs.empty()) return "0";
                o << (v.bignum.positive ? "" : "-") << "0x";
                for (auto it = v.bignum.limbs.rbegin(); it != v.bignum.limbs.rend(); ++it) {
                    if (it == v.bignum.limbs.rbegin()) o << std::hex << *it;
                    else o << std::hex << std::setw(8) << std::setfill('0') << *it;
                }
                return o.str();
            }
            case Ruby18Type::klass:
                return v.klass.name.empty() ? "Object" : v.klass.name;
            case Ruby18Type::object:
                return (v.object.class_name.empty() ? std::string("Object") : v.object.class_name) + ".allocate";
            case Ruby18Type::node:
                return expr(v.node, depth + 1);
            default:
                return "nil";
        }
    }

    std::vector<PortableNodeRef> block_items(PortableNodeRef ref) const {
        std::vector<PortableNodeRef> out;
        std::size_t guard = 0;
        while (is_node_type(ref, NT::BLOCK) && guard++ < options_.max_depth * 8u) {
            const PortableNode& n = *ref.ptr;
            if (n.u1.kind == PortableNodeFieldKind::node) out.push_back(n.u1.node);
            else if (n.u1.kind != PortableNodeFieldKind::none) out.push_back(ref);
            if (n.u3.kind != PortableNodeFieldKind::node) return out;
            ref = n.u3.node;
        }
        if (!ref.is_null()) out.push_back(ref);
        return out;
    }

    std::vector<PortableNodeRef> array_items(PortableNodeRef ref) const {
        std::vector<PortableNodeRef> out;
        std::size_t guard = 0;
        while (is_node_type(ref, NT::ARRAY) && guard++ < options_.max_depth * 8u) {
            const PortableNode& n = *ref.ptr;
            if (n.u1.kind == PortableNodeFieldKind::node) out.push_back(n.u1.node);
            else if (n.u1.kind == PortableNodeFieldKind::value) {
                // ARRAY heads are normally NODEs, but retain a sentinel node so
                // callers can fall back to field_expr when necessary.
                out.push_back(PortableNodeRef::null());
            }
            if (n.u3.kind != PortableNodeFieldKind::node || n.u3.node.is_null()) break;
            ref = n.u3.node;
        }
        return out;
    }

    std::vector<std::string> array_item_exprs(PortableNodeRef ref, std::size_t depth) {
        std::vector<std::string> out;
        std::size_t guard = 0;
        while (is_node_type(ref, NT::ARRAY) && guard++ < options_.max_depth * 8u) {
            const PortableNode& n = *ref.ptr;
            out.push_back(field_expr(n.u1, depth + 1));
            if (n.u3.kind != PortableNodeFieldKind::node || n.u3.node.is_null()) break;
            ref = n.u3.node;
        }
        if (out.empty() && !ref.is_null()) out.push_back(expr(ref, depth + 1));
        return out;
    }

    std::string join(const std::vector<std::string>& xs, const std::string& sep) const {
        std::ostringstream o;
        for (std::size_t i = 0; i < xs.size(); ++i) {
            if (i) o << sep;
            o << xs[i];
        }
        return o.str();
    }

    bool is_binary_operator(const std::string& s) const {
        static const std::vector<std::string> ops = {
            "+", "-", "*", "/", "%", "**", "==", "===", "!=", "=~", "!~",
            "<", "<=", ">", ">=", "<=>", "<<", ">>", "&", "|", "^"
        };
        return std::find(ops.begin(), ops.end(), s) != ops.end();
    }

    std::string args_expr(PortableNodeRef args, std::size_t depth) {
        if (args.is_null()) return "";
        if (is_node_type(args, NT::ZARRAY)) return "";
        if (is_node_type(args, NT::ARRAY)) return join(array_item_exprs(args, depth + 1), ", ");
        if (is_node_type(args, NT::ARGSCAT)) {
            const auto& n = *args.ptr;
            std::string left = field_expr(n.u1, depth + 1);
            std::string right = field_expr(n.u2, depth + 1);
            return left + ", *" + right;
        }
        if (is_node_type(args, NT::ARGSPUSH)) {
            const auto& n = *args.ptr;
            std::string left = field_expr(n.u1, depth + 1);
            std::string right = field_expr(n.u2, depth + 1);
            return left + ", " + right;
        }
        if (is_node_type(args, NT::SPLAT)) return "*" + field_expr(args.ptr->u1, depth + 1);
        return expr(args, depth + 1);
    }

    std::string expr(const PortableNodeRef& ref, std::size_t depth) {
        check_depth(depth);
        if (ref.kind == PortableNodeRefKind::null_node) return "nil";
        if (ref.kind == PortableNodeRefKind::immediate_one) return "1";
        if (ref.kind == PortableNodeRefKind::immediate_minus_one) return "-1";
        if (!ref.ptr) return "nil";

        const PortableNode& n = *ref.ptr;
        const auto type = static_cast<NT>(n.node_type);
        switch (type) {
            case NT::NEWLINE:
                return expr(field_node(n.u3), depth + 1);
            case NT::BEGIN_NODE:
                return "begin\n" + statement_string(field_node(n.u2), 1, depth + 1) + "end";
            case NT::SELF: return "self";
            case NT::NIL_NODE: return "nil";
            case NT::TRUE_NODE: return "true";
            case NT::FALSE_NODE: return "false";
            case NT::LVAR:
            case NT::DVAR:
            case NT::GVAR:
            case NT::IVAR:
            case NT::CONST_NODE:
            case NT::CVAR:
                return field_id(n.u1);
            case NT::LIT:
            case NT::STR:
            case NT::XSTR:
            case NT::DSYM:
                return field_expr(n.u1, depth + 1);
            case NT::ARRAY:
                return "[" + join(array_item_exprs(ref, depth + 1), ", ") + "]";
            case NT::ZARRAY:
                return "[]";
            case NT::HASH: {
                auto items = array_item_exprs(field_node(n.u1), depth + 1);
                std::vector<std::string> pairs;
                for (std::size_t i = 0; i < items.size(); i += 2) {
                    if (i + 1 < items.size()) pairs.push_back(items[i] + " => " + items[i + 1]);
                    else pairs.push_back(items[i] + " => nil");
                }
                return "{" + join(pairs, ", ") + "}";
            }
            case NT::CALL:
            case NT::ATTRASGN: {
                const std::string recv = field_expr(n.u1, depth + 1);
                const std::string mid = field_id(n.u2);
                PortableNodeRef args = field_node(n.u3);
                auto argv = is_node_type(args, NT::ARRAY) ? array_item_exprs(args, depth + 1) : std::vector<std::string>{};
                if (type == NT::CALL && mid == "[]") return recv + "[" + join(argv, ", ") + "]";
                if (type == NT::ATTRASGN && mid == "[]=") {
                    if (argv.empty()) return recv + "[] = nil";
                    std::string value = argv.back();
                    argv.pop_back();
                    return recv + "[" + join(argv, ", ") + "] = " + value;
                }
                if (type == NT::CALL && is_binary_operator(mid) && argv.size() == 1)
                    return "(" + recv + " " + mid + " " + argv[0] + ")";
                if (mid == "+@" || mid == "-@" || mid == "~")
                    return mid.substr(0, 1) + recv;
                return recv + "." + mid + "(" + args_expr(args, depth + 1) + ")";
            }
            case NT::FCALL:
                return field_id(n.u2) + "(" + args_expr(field_node(n.u3), depth + 1) + ")";
            case NT::VCALL:
                return field_id(n.u2);
            case NT::SUPER:
                return "super(" + args_expr(field_node(n.u3), depth + 1) + ")";
            case NT::ZSUPER:
                return "super";
            case NT::YIELD:
                return "yield(" + args_expr(field_node(n.u1), depth + 1) + ")";
            case NT::AND_NODE:
                return "(" + field_expr(n.u1, depth + 1) + " && " + field_expr(n.u2, depth + 1) + ")";
            case NT::OR_NODE:
                return "(" + field_expr(n.u1, depth + 1) + " || " + field_expr(n.u2, depth + 1) + ")";
            case NT::NOT_NODE:
                return "!(" + field_expr(n.u2, depth + 1) + ")";
            case NT::DOT2:
                return field_expr(n.u1, depth + 1) + ".." + field_expr(n.u2, depth + 1);
            case NT::DOT3:
                return field_expr(n.u1, depth + 1) + "..." + field_expr(n.u2, depth + 1);
            case NT::COLON2: {
                const std::string left = n.u1.kind == PortableNodeFieldKind::none ? "" : field_expr(n.u1, depth + 1);
                return left.empty() ? field_id(n.u2) : left + "::" + field_id(n.u2);
            }
            case NT::COLON3:
                return "::" + field_id(n.u2);
            case NT::DEFINED:
                return "defined?(" + field_expr(n.u1, depth + 1) + ")";
            case NT::SPLAT:
                return "*" + field_expr(n.u1, depth + 1);
            case NT::TO_ARY:
            case NT::SVALUE:
                return field_expr(n.u1, depth + 1);
            case NT::ITER: {
                const std::string call = field_expr(n.u3, depth + 1);
                const std::string vars = block_vars(field_node(n.u1), depth + 1);
                std::ostringstream o;
                o << call << " do";
                if (!vars.empty()) o << " |" << vars << "|";
                o << "\n";
                o << statement_string(field_node(n.u2), 1, depth + 1);
                o << "end";
                return o.str();
            }
            default:
                return "nil";
        }
    }

    std::string block_vars(PortableNodeRef ref, std::size_t depth) {
        if (ref.is_null()) return "";
        if (is_node_type(ref, NT::LASGN) || is_node_type(ref, NT::DASGN) || is_node_type(ref, NT::DASGN_CURR))
            return field_id(ref.ptr->u1);
        if (is_node_type(ref, NT::MASGN)) {
            auto vars = array_item_exprs(field_node(ref.ptr->u1), depth + 1);
            return join(vars, ", ");
        }
        return expr(ref, depth + 1);
    }

    std::string statement_string(PortableNodeRef ref, std::size_t level, std::size_t depth) {
        std::ostringstream o;
        emit_statement(o, ref, level, depth);
        return o.str();
    }

    void emit_node_list(std::ostringstream& o,
                        const std::vector<PortableNodeRef>& items,
                        std::size_t level,
                        std::size_t depth,
                        std::size_t start = 0) {
        for (std::size_t i = start; i < items.size(); ++i) emit_statement(o, items[i], level, depth + 1);
    }

    void emit_scope_body(std::ostringstream& o,
                         const PortableNode& scope,
                         std::size_t level,
                         std::size_t depth,
                         bool skip_args) {
        check_depth(depth);
        PortableNodeRef body = field_node(scope.u3);
        auto items = block_items(body);
        std::size_t start = 0;
        if (skip_args && !items.empty() && is_node_type(items[0], NT::ARGS)) ++start;
        if (skip_args && start < items.size() && is_node_type(items[start], NT::BLOCK_ARG)) ++start;
        emit_node_list(o, items, level, depth + 1, start);
    }

    std::vector<std::string> method_params(const PortableNode& scope) {
        std::vector<std::string> params;
        auto items = block_items(field_node(scope.u3));
        if (items.empty() || !is_node_type(items[0], NT::ARGS)) return params;
        const PortableNode& args = *items[0].ptr;

        std::vector<std::string> locals;
        if (scope.u1.kind == PortableNodeFieldKind::local_table) {
            for (const auto& id : scope.u1.local_table.user_ids) locals.push_back(id_name(id));
        }

        std::size_t required = 0;
        if (args.u3.kind == PortableNodeFieldKind::raw_long) required = args.u3.raw_long;
        for (std::size_t i = 0; i < required; ++i) {
            params.push_back(i < locals.size() ? locals[i] : ("arg" + std::to_string(i + 1)));
        }

        auto opt_items = block_items(field_node(args.u1));
        for (const auto& r : opt_items) {
            if (r.is_node() && (is_node_type(r, NT::LASGN) || is_node_type(r, NT::DASGN) || is_node_type(r, NT::DASGN_CURR))) {
                params.push_back(field_id(r.ptr->u1) + " = " + field_expr(r.ptr->u2, 0));
            }
        }

        PortableNodeRef rest = field_node(args.u2);
        if (rest.is_node() && (is_node_type(rest, NT::LASGN) || is_node_type(rest, NT::DASGN) || is_node_type(rest, NT::DASGN_CURR))) {
            params.push_back("*" + field_id(rest.ptr->u1));
        }

        if (items.size() > 1 && is_node_type(items[1], NT::BLOCK_ARG)) {
            params.push_back("&" + field_id(items[1].ptr->u1));
        }
        return params;
    }

    void emit_if(std::ostringstream& o, const PortableNode& n, std::size_t level, std::size_t depth) {
        o << indent(level) << "if " << field_expr(n.u1, depth + 1) << "\n";
        emit_statement(o, field_node(n.u2), level + 1, depth + 1);
        PortableNodeRef e = field_node(n.u3);
        if (!e.is_null()) {
            if (is_node_type(e, NT::IF)) {
                o << indent(level) << "else\n";
                emit_statement(o, e, level + 1, depth + 1);
            } else {
                o << indent(level) << "else\n";
                emit_statement(o, e, level + 1, depth + 1);
            }
        }
        o << indent(level) << "end\n";
    }

    void emit_case(std::ostringstream& o, const PortableNode& n, std::size_t level, std::size_t depth) {
        o << indent(level) << "case";
        if (n.u1.kind != PortableNodeFieldKind::none) o << " " << field_expr(n.u1, depth + 1);
        o << "\n";
        PortableNodeRef cur = field_node(n.u2);
        std::size_t guard = 0;
        while (is_node_type(cur, NT::WHEN) && guard++ < options_.max_depth * 8u) {
            const PortableNode& w = *cur.ptr;
            o << indent(level) << "when " << args_expr(field_node(w.u1), depth + 1) << "\n";
            emit_statement(o, field_node(w.u2), level + 1, depth + 1);
            cur = field_node(w.u3);
        }
        if (!cur.is_null()) {
            o << indent(level) << "else\n";
            emit_statement(o, cur, level + 1, depth + 1);
        }
        o << indent(level) << "end\n";
    }

    void emit_statement(std::ostringstream& o,
                        PortableNodeRef ref,
                        std::size_t level,
                        std::size_t depth) {
        check_depth(depth);
        if (ref.is_null()) return;
        if (!ref.is_node()) {
            o << indent(level) << expr(ref, depth + 1) << "\n";
            return;
        }

        const PortableNode& n = *ref.ptr;
        const auto type = static_cast<NT>(n.node_type);
        if (options_.emit_line_comments && n.source_line) {
            o << indent(level) << "# line " << n.source_line;
            if (!n.source_file.empty()) o << " (" << n.source_file << ")";
            o << "\n";
        }

        switch (type) {
            case NT::SCOPE:
                emit_scope_body(o, n, level, depth + 1, false);
                return;
            case NT::BLOCK:
                emit_node_list(o, block_items(ref), level, depth + 1);
                return;
            case NT::NEWLINE:
                emit_statement(o, field_node(n.u3), level, depth + 1);
                return;
            case NT::BEGIN_NODE:
                o << indent(level) << "begin\n";
                emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            case NT::IF:
                emit_if(o, n, level, depth + 1);
                return;
            case NT::CASE:
                emit_case(o, n, level, depth + 1);
                return;
            case NT::WHILE:
            case NT::UNTIL:
                o << indent(level) << (type == NT::WHILE ? "while " : "until ")
                  << field_expr(n.u1, depth + 1) << "\n";
                emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            case NT::FOR:
                o << indent(level) << "for " << block_vars(field_node(n.u1), depth + 1)
                  << " in " << field_expr(n.u3, depth + 1) << "\n";
                emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            case NT::LASGN:
            case NT::DASGN:
            case NT::DASGN_CURR:
            case NT::GASGN:
            case NT::IASGN:
            case NT::CVASGN:
            case NT::CVDECL:
                o << indent(level) << field_id(n.u1) << " = " << field_expr(n.u2, depth + 1) << "\n";
                return;
            case NT::CDECL: {
                std::string lhs = field_id(n.u1);
                if (n.u3.kind == PortableNodeFieldKind::node && !n.u3.node.is_null())
                    lhs = expr(n.u3.node, depth + 1) + "::" + lhs;
                o << indent(level) << lhs << " = " << field_expr(n.u2, depth + 1) << "\n";
                return;
            }
            case NT::MASGN:
                o << indent(level) << field_expr(n.u1, depth + 1) << " = " << field_expr(n.u3, depth + 1) << "\n";
                return;
            case NT::RETURN_NODE:
                o << indent(level) << "return";
                if (n.u1.kind != PortableNodeFieldKind::none) o << " " << field_expr(n.u1, depth + 1);
                o << "\n";
                return;
            case NT::BREAK:
                o << indent(level) << "break";
                if (n.u1.kind != PortableNodeFieldKind::none) o << " " << field_expr(n.u1, depth + 1);
                o << "\n";
                return;
            case NT::NEXT:
                o << indent(level) << "next";
                if (n.u1.kind != PortableNodeFieldKind::none) o << " " << field_expr(n.u1, depth + 1);
                o << "\n";
                return;
            case NT::REDO:
                o << indent(level) << "redo\n";
                return;
            case NT::RETRY:
                o << indent(level) << "retry\n";
                return;
            case NT::CLASS_NODE: {
                o << indent(level) << "class " << field_expr(n.u1, depth + 1);
                if (n.u3.kind == PortableNodeFieldKind::node && !n.u3.node.is_null())
                    o << " < " << expr(n.u3.node, depth + 1);
                o << "\n";
                PortableNodeRef s = field_node(n.u2);
                if (is_node_type(s, NT::SCOPE)) emit_scope_body(o, *s.ptr, level + 1, depth + 1, false);
                else emit_statement(o, s, level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            }
            case NT::MODULE_NODE: {
                o << indent(level) << "module " << field_expr(n.u1, depth + 1) << "\n";
                PortableNodeRef s = field_node(n.u2);
                if (is_node_type(s, NT::SCOPE)) emit_scope_body(o, *s.ptr, level + 1, depth + 1, false);
                else emit_statement(o, s, level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            }
            case NT::SCLASS: {
                o << indent(level) << "class << " << field_expr(n.u1, depth + 1) << "\n";
                PortableNodeRef s = field_node(n.u2);
                if (is_node_type(s, NT::SCOPE)) emit_scope_body(o, *s.ptr, level + 1, depth + 1, false);
                else emit_statement(o, s, level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            }
            case NT::DEFN: {
                const std::string name = field_id(n.u2);
                PortableNodeRef scope_ref = field_node(n.u3);
                o << indent(level) << "def " << name;
                if (is_node_type(scope_ref, NT::SCOPE)) {
                    auto params = method_params(*scope_ref.ptr);
                    o << "(" << join(params, ", ") << ")\n";
                    emit_scope_body(o, *scope_ref.ptr, level + 1, depth + 1, true);
                } else {
                    o << "\n";
                    emit_statement(o, scope_ref, level + 1, depth + 1);
                }
                o << indent(level) << "end\n";
                return;
            }
            case NT::DEFS: {
                const std::string recv = field_expr(n.u1, depth + 1);
                const std::string name = field_id(n.u2);
                PortableNodeRef scope_ref = field_node(n.u3);
                o << indent(level) << "def " << recv << "." << name;
                if (is_node_type(scope_ref, NT::SCOPE)) {
                    auto params = method_params(*scope_ref.ptr);
                    o << "(" << join(params, ", ") << ")\n";
                    emit_scope_body(o, *scope_ref.ptr, level + 1, depth + 1, true);
                } else {
                    o << "\n";
                    emit_statement(o, scope_ref, level + 1, depth + 1);
                }
                o << indent(level) << "end\n";
                return;
            }
            case NT::ALIAS:
                o << indent(level) << "alias " << field_expr(n.u1, depth + 1)
                  << " " << field_expr(n.u2, depth + 1) << "\n";
                return;
            case NT::VALIAS:
                o << indent(level) << "alias " << field_id(n.u1) << " " << field_id(n.u2) << "\n";
                return;
            case NT::UNDEF_NODE:
                o << indent(level) << "undef " << field_id(n.u2) << "\n";
                return;
            case NT::ITER: {
                o << indent(level) << field_expr(n.u3, depth + 1) << " do";
                const std::string vars = block_vars(field_node(n.u1), depth + 1);
                if (!vars.empty()) o << " |" << vars << "|";
                o << "\n";
                emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            }
            case NT::RESCUE: {
                o << indent(level) << "begin\n";
                emit_statement(o, field_node(n.u1), level + 1, depth + 1);
                PortableNodeRef res = field_node(n.u2);
                if (is_node_type(res, NT::RESBODY)) {
                    const PortableNode& r = *res.ptr;
                    o << indent(level) << "rescue";
                    if (r.u2.kind == PortableNodeFieldKind::node && !r.u2.node.is_null())
                        o << " " << args_expr(r.u2.node, depth + 1);
                    o << "\n";
                    emit_statement(o, field_node(r.u3), level + 1, depth + 1);
                }
                if (n.u3.kind == PortableNodeFieldKind::node && !n.u3.node.is_null()) {
                    o << indent(level) << "else\n";
                    emit_statement(o, n.u3.node, level + 1, depth + 1);
                }
                o << indent(level) << "end\n";
                return;
            }
            case NT::ENSURE:
                o << indent(level) << "begin\n";
                emit_statement(o, field_node(n.u1), level + 1, depth + 1);
                o << indent(level) << "ensure\n";
                emit_statement(o, field_node(n.u3), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            case NT::ARGS:
            case NT::BLOCK_ARG:
                // Metadata consumed by enclosing DEFN/DEFS.
                return;
            default: {
                std::string e = expr(ref, depth + 1);
                if (e != "nil" || type == NT::NIL_NODE) {
                    o << indent(level) << e << "\n";
                } else if (options_.emit_unknown_comments) {
                    o << indent(level) << "# unsupported NODE_" << ruby18_node_type_name(n.node_type)
                      << " descriptor=0x" << std::hex << n.descriptor_raw << std::dec << "\n";
                }
                return;
            }
        }
    }

    RubySourceOptions options_;
};

} // namespace

std::string ast_to_ruby(const PortableNodeRef& root, RubySourceOptions options) {
    return RubyWriter(std::move(options)).program(root);
}

std::string value_to_ruby(const PortableValue& value, RubySourceOptions options) {
    return RubyWriter(std::move(options)).value_root(value);
}

} // namespace rgloader

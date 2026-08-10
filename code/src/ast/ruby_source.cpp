#include "rgloader/ruby_source.hpp"

#include "rgloader/ruby18_node_types.hpp"
#include "rgloader/ruby18_types.hpp"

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
        std::string out = o.str();
        return options_.normalize_whitespace ? cleanup_ruby_source(std::move(out)) : out;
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

    std::uint32_t field_numeric_id(const PortableNodeField& f, std::uint32_t fallback = 0xffffffffu) const {
        if (f.kind == PortableNodeFieldKind::raw_long) return f.raw_long;
        if (f.kind == PortableNodeFieldKind::id && f.id && f.id->form == DecodedId::Form::raw_numeric) return f.id->raw;
        return fallback;
    }

    std::string operator_name(const PortableNodeField& f) const {
        const std::uint32_t raw = field_numeric_id(f);
        if (raw == 0u) return "||";
        if (raw == 1u) return "&&";
        if (f.kind == PortableNodeFieldKind::id && f.id) return id_name(*f.id);
        return "__op";
    }

    std::string op_assignment_token(const PortableNodeField& f) const {
        const std::string op = operator_name(f);
        if (op == "||") return "||=";
        if (op == "&&") return "&&=";
        return op + "=";
    }

    int binary_precedence(const std::string& op) const {
        if (op == "||") return 10;
        if (op == "&&") return 20;
        if (op == ".." || op == "...") return 25;
        if (op == "==" || op == "===" || op == "!=" || op == "=~" || op == "!~" ||
            op == "<" || op == "<=" || op == ">" || op == ">=" || op == "<=>") return 30;
        if (op == "|") return 40;
        if (op == "^") return 45;
        if (op == "&") return 50;
        if (op == "<<" || op == ">>") return 55;
        if (op == "+" || op == "-") return 60;
        if (op == "*" || op == "/" || op == "%") return 70;
        if (op == "**") return 80;
        return 0;
    }

    PortableNodeRef first_array_item(PortableNodeRef ref) const {
        if (is_node_type(ref, NT::ARRAY) && ref.ptr->u1.kind == PortableNodeFieldKind::node)
            return ref.ptr->u1.node;
        return PortableNodeRef::null();
    }

    std::string lhs_node_expr(PortableNodeRef ref, std::size_t depth) {
        if (ref.is_null()) return "";
        if (ref.kind == PortableNodeRefKind::immediate_minus_one) return "*";
        if (!ref.is_node()) return expr(ref, depth + 1);
        const PortableNode& n = *ref.ptr;
        const auto t = static_cast<NT>(n.node_type);
        switch (t) {
            case NT::LASGN: case NT::DASGN: case NT::DASGN_CURR:
            case NT::GASGN: case NT::IASGN: case NT::CVASGN: case NT::CVDECL:
                return field_id(n.u1);
            case NT::CDECL: {
                std::string name = field_id(n.u1);
                if (n.u3.kind == PortableNodeFieldKind::node && !n.u3.node.is_null())
                    return expr(n.u3.node, depth + 1) + "::" + name;
                return name;
            }
            case NT::MASGN: {
                std::vector<std::string> parts;
                PortableNodeRef list = field_node(n.u1);
                std::size_t guard = 0;
                while (is_node_type(list, NT::ARRAY) && guard++ < options_.max_depth * 8u) {
                    if (list.ptr->u1.kind == PortableNodeFieldKind::node)
                        parts.push_back(lhs_node_expr(list.ptr->u1.node, depth + 1));
                    if (list.ptr->u3.kind != PortableNodeFieldKind::node) break;
                    list = list.ptr->u3.node;
                }
                PortableNodeRef rest = field_node(n.u3);
                if (rest.kind == PortableNodeRefKind::immediate_minus_one) parts.push_back("*");
                else if (!rest.is_null()) parts.push_back("*" + lhs_node_expr(rest, depth + 1));
                return join(parts, ", ");
            }
            case NT::ATTRASGN: {
                const std::string recv = field_expr(n.u1, depth + 1);
                const std::string mid = field_id(n.u2);
                if (mid == "[]=") {
                    auto xs = array_item_exprs(field_node(n.u3), depth + 1);
                    if (!xs.empty()) xs.pop_back();
                    return recv + "[" + join(xs, ", ") + "]";
                }
                if (!mid.empty() && mid.back() == '=') return recv + "." + mid.substr(0, mid.size()-1);
                return recv + "." + mid;
            }
            default:
                return expr(ref, depth + 1);
        }
    }

    std::string masgn_lhs(const PortableNode& n, std::size_t depth) {
        std::vector<std::string> parts;
        PortableNodeRef list = field_node(n.u1);
        std::size_t guard = 0;
        while (is_node_type(list, NT::ARRAY) && guard++ < options_.max_depth * 8u) {
            if (list.ptr->u1.kind == PortableNodeFieldKind::node)
                parts.push_back(lhs_node_expr(list.ptr->u1.node, depth + 1));
            if (list.ptr->u3.kind != PortableNodeFieldKind::node) break;
            list = list.ptr->u3.node;
        }
        PortableNodeRef rest = field_node(n.u3);
        if (rest.kind == PortableNodeRefKind::immediate_minus_one) parts.push_back("*");
        else if (!rest.is_null()) parts.push_back("*" + lhs_node_expr(rest, depth + 1));
        return join(parts, ", ");
    }

    std::string dynamic_piece(PortableNodeRef ref, std::size_t depth, char delimiter) {
        if (ref.is_null()) return "";
        if (!ref.is_node()) return "#{" + expr(ref, depth + 1) + "}";
        const PortableNode& n = *ref.ptr;
        const auto t = static_cast<NT>(n.node_type);
        if (t == NT::STR) {
            std::string text;
            if (n.u1.kind == PortableNodeFieldKind::value && n.u1.value) text = n.u1.value->text;
            if (delimiter == '/') {
                std::string out;
                for (char c : text) { if (c == '/' || c == '\\') out.push_back('\\'); out.push_back(c); }
                return out;
            }
            return ruby_escape(text, delimiter);
        }
        if (t == NT::EVSTR) return "#{" + field_expr(n.u2, depth + 1) + "}";
        return "#{" + expr(ref, depth + 1) + "}";
    }

    std::string dynamic_literal_body(const PortableNode& n, std::size_t depth, char delimiter) {
        std::string out;
        if (n.u1.kind == PortableNodeFieldKind::value && n.u1.value) {
            std::string text = n.u1.value->text;
            if (delimiter == '/') {
                for (char c : text) { if (c == '/' || c == '\\') out.push_back('\\'); out.push_back(c); }
            } else {
                out += ruby_escape(text, delimiter);
            }
        }
        PortableNodeRef cur = field_node(n.u3);
        std::size_t guard = 0;
        while (is_node_type(cur, NT::ARRAY) && guard++ < options_.max_depth * 8u) {
            if (cur.ptr->u1.kind == PortableNodeFieldKind::node)
                out += dynamic_piece(cur.ptr->u1.node, depth + 1, delimiter);
            else if (cur.ptr->u1.kind == PortableNodeFieldKind::value && cur.ptr->u1.value)
                out += ruby_escape(cur.ptr->u1.value->text, delimiter);
            if (cur.ptr->u3.kind != PortableNodeFieldKind::node) break;
            cur = cur.ptr->u3.node;
        }
        return out;
    }

    std::string dynamic_regexp_options(const PortableNodeField& f) const {
        const std::uint32_t opt = field_numeric_id(f, 0u);
        std::string s;
        if (opt & 0x01u) s += 'i';
        if (opt & 0x02u) s += 'x';
        if (opt & 0x04u) s += 'm';
        return s;
    }

    bool exception_capture(const PortableNodeRef& body, std::string& name, PortableNodeRef& remainder) {
        auto items = block_items(body);
        if (items.empty() || !items[0].is_node()) return false;
        const PortableNode& a = *items[0].ptr;
        const auto t = static_cast<NT>(a.node_type);
        if (!(t == NT::LASGN || t == NT::DASGN || t == NT::DASGN_CURR || t == NT::GASGN ||
              t == NT::IASGN || t == NT::CVASGN)) return false;
        PortableNodeRef rhs = field_node(a.u2);
        if (!is_node_type(rhs, NT::GVAR) || field_id(rhs.ptr->u1) != "$!") return false;
        name = field_id(a.u1);
        if (items.size() <= 1) remainder = PortableNodeRef::null();
        else {
            // Rebuild only for emission: the caller can emit original items starting at 1.
            remainder = body;
        }
        return true;
    }

    std::string method_fitem(PortableNodeRef ref, std::size_t depth, bool prefer_bare = true) {
        if (ref.is_node()) {
            const PortableNode& n = *ref.ptr;
            const auto t = static_cast<NT>(n.node_type);
            if (t == NT::LIT && n.u1.kind == PortableNodeFieldKind::value && n.u1.value &&
                n.u1.value->type == Ruby18Type::symbol) {
                const std::string& name = n.u1.value->text;
                if (prefer_bare && symbol_can_be_bare(name)) return name;
                return symbol_can_be_bare(name) ? (":" + name) : (":\"" + ruby_escape(name) + "\"");
            }
            if (t == NT::DSYM) return expr(ref, depth + 1);
        }
        return expr(ref, depth + 1);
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

    std::string block_pass_expr(const PortableNode& n, std::size_t depth) {
        const std::string block = field_expr(n.u2, depth + 1);
        const PortableNodeRef call = field_node(n.u3);
        const PortableNodeRef packed_args = field_node(n.u1);
        const std::string normal_args = args_expr(packed_args, depth + 1);
        const std::string all_args = normal_args.empty() ? ("&" + block) : (normal_args + ", &" + block);

        if (!call.is_node()) return "__rgloader_block_pass__(" + all_args + ")";
        const PortableNode& c = *call.ptr;
        const auto ct = static_cast<NT>(c.node_type);
        switch (ct) {
            case NT::CALL:
                return field_expr(c.u1, depth + 1) + "." + field_id(c.u2) + "(" + all_args + ")";
            case NT::FCALL:
                return field_id(c.u2) + "(" + all_args + ")";
            case NT::VCALL:
                return field_id(c.u2) + "(" + all_args + ")";
            case NT::SUPER:
                return "super(" + all_args + ")";
            default:
                return "__rgloader_block_pass__(" + expr(call, depth + 1) + ", " + all_args + ")";
        }
    }

    std::string expr(const PortableNodeRef& ref, std::size_t depth) {
        return expr_prec(ref, depth, 0);
    }

    std::string expr_prec(const PortableNodeRef& ref, std::size_t depth, int parent_prec) {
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
            case NT::METHOD:
                // Runtime method-table wrapper: NEW_METHOD(body,noex) stores the
                // callable body in u2. It has no standalone Ruby syntax.
                return field_expr(n.u2, depth + 1);
            case NT::FBODY:
                // Alias wrapper: NEW_FBODY(body, original_id, origin_class).
                return field_expr(n.u1, depth + 1);
            case NT::CFUNC:
                return "__rgloader_cfunc__(" + std::to_string(field_numeric_id(n.u2, 0u)) + ")";
            case NT::IFUNC:
                return "__rgloader_ifunc__(" + std::to_string(field_numeric_id(n.u3, 0u)) + ")";
            case NT::MEMO:
                return n.u1.kind == PortableNodeFieldKind::node ? field_expr(n.u1, depth + 1) : "__rgloader_memo__";
            case NT::ALLOCA:
                return "__rgloader_alloca__(" + std::to_string(field_numeric_id(n.u3, 0u)) + ")";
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
            case NT::NTH_REF:
                return "$" + std::to_string(field_numeric_id(n.u2, 0u));
            case NT::BACK_REF: {
                const char c = static_cast<char>(field_numeric_id(n.u2, static_cast<std::uint32_t>('&')) & 0xffu);
                if (c == '&' || c == '`' || c == '\'' || c == '+') return std::string("$") + c;
                return "$&";
            }
            case NT::MATCH: {
                const int prec = binary_precedence("=~");
                const std::string text = field_expr(n.u1, depth + 1) + " =~ $_";
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::MATCH2: {
                const int prec = binary_precedence("=~");
                const std::string text = field_expr(n.u1, depth + 1) + " =~ " +
                                         field_expr(n.u2, depth + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::MATCH3: {
                const int prec = binary_precedence("=~");
                const std::string text = field_expr(n.u2, depth + 1) + " =~ " +
                                         field_expr(n.u1, depth + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::LIT:
            case NT::STR:
                return field_expr(n.u1, depth + 1);
            case NT::XSTR: {
                std::string text;
                if (n.u1.kind == PortableNodeFieldKind::value && n.u1.value) text = n.u1.value->text;
                return "`" + ruby_escape(text, '`') + "`";
            }
            case NT::DSTR:
                return "\"" + dynamic_literal_body(n, depth + 1, '\"') + "\"";
            case NT::DXSTR:
                return "`" + dynamic_literal_body(n, depth + 1, '`') + "`";
            case NT::EVSTR:
                return field_expr(n.u2, depth + 1);
            case NT::DREGX:
            case NT::DREGX_ONCE:
                return "/" + dynamic_literal_body(n, depth + 1, '/') + "/" + dynamic_regexp_options(n.u2);
            case NT::DSYM:
                if (n.u3.kind == PortableNodeFieldKind::node && !n.u3.node.is_null())
                    return ":\"" + dynamic_literal_body(n, depth + 1, '\"') + "\"";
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
                if (type == NT::CALL && is_binary_operator(mid) && argv.size() == 1) {
                    const int prec = binary_precedence(mid);
                    PortableNodeRef arg0 = first_array_item(args);
                    std::string left = expr_prec(field_node(n.u1), depth + 1, prec);
                    std::string right = arg0.is_null() ? argv[0] : expr_prec(arg0, depth + 1, mid == "**" ? prec : prec + 1);
                    std::string text = left + " " + mid + " " + right;
                    return (prec && prec < parent_prec) ? "(" + text + ")" : text;
                }
                if (mid == "+@" || mid == "-@" || mid == "~")
                    return mid.substr(0, 1) + expr_prec(field_node(n.u1), depth + 1, 90);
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
            case NT::BLOCK_PASS:
                return block_pass_expr(n, depth + 1);
            case NT::YIELD:
                return "yield(" + args_expr(field_node(n.u1), depth + 1) + ")";
            case NT::AND_NODE: {
                const int prec = binary_precedence("&&");
                std::string text = expr_prec(field_node(n.u1), depth + 1, prec) + " && " +
                                   expr_prec(field_node(n.u2), depth + 1, prec + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::OR_NODE: {
                const int prec = binary_precedence("||");
                std::string text = expr_prec(field_node(n.u1), depth + 1, prec) + " || " +
                                   expr_prec(field_node(n.u2), depth + 1, prec + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::NOT_NODE:
                return "!" + expr_prec(field_node(n.u2), depth + 1, 90);
            case NT::DOT2:
            case NT::FLIP2: {
                const int prec = binary_precedence("..");
                std::string text = expr_prec(field_node(n.u1), depth + 1, prec) + ".." +
                                   expr_prec(field_node(n.u2), depth + 1, prec + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::DOT3:
            case NT::FLIP3: {
                const int prec = binary_precedence("...");
                std::string text = expr_prec(field_node(n.u1), depth + 1, prec) + "..." +
                                   expr_prec(field_node(n.u2), depth + 1, prec + 1);
                return prec < parent_prec ? "(" + text + ")" : text;
            }
            case NT::COLON2: {
                const std::string left = n.u1.kind == PortableNodeFieldKind::none ? "" : field_expr(n.u1, depth + 1);
                return left.empty() ? field_id(n.u2) : left + "::" + field_id(n.u2);
            }
            case NT::COLON3:
                return "::" + field_id(n.u2);
            case NT::CREF:
                // NODE_CREF is lexical constant-resolution metadata (NEW_CREF(c,next)),
                // not a source-level construct. Preserve the current class/module when known.
                if (n.u1.kind != PortableNodeFieldKind::none) return field_expr(n.u1, depth + 1);
                return "Object";
            case NT::DMETHOD:
                return "__rgloader_dmethod__(" + field_expr(n.u3, depth + 1) + ")";
            case NT::BMETHOD:
                return "__rgloader_bmethod__(" + field_expr(n.u3, depth + 1) + ")";
            case NT::DEFINED:
                return "defined?(" + field_expr(n.u1, depth + 1) + ")";
            case NT::SPLAT:
                return "*" + field_expr(n.u1, depth + 1);
            case NT::TO_ARY:
            case NT::SVALUE:
                return field_expr(n.u1, depth + 1);
            case NT::ATTRSET:
                // NODE_ATTRSET is an internal writer-method body created by rb_attr().
                // The incoming method argument is implicit in this AST node, so use a
                // visible placeholder rather than inventing its original source name.
                return field_id(n.u1) + " = __rgloader_value";
            case NT::POSTEXE:
                // Normally consumed as NODE_ITER's iterator for END { ... }.
                return "__rgloader_postexe__";
            case NT::MASGN:
                return masgn_lhs(n, depth + 1) + " = " + field_expr(n.u2, depth + 1);
            case NT::OP_ASGN1: {
                const std::string recv = field_expr(n.u1, depth + 1);
                PortableNodeRef packed = field_node(n.u3);
                std::string rhs = "nil";
                std::string indexes;
                if (is_node_type(packed, NT::ARGSCAT)) {
                    rhs = field_expr(packed.ptr->u1, depth + 1);
                    indexes = args_expr(field_node(packed.ptr->u2), depth + 1);
                } else {
                    auto xs = array_item_exprs(packed, depth + 1);
                    if (!xs.empty()) { rhs = xs.back(); xs.pop_back(); indexes = join(xs, ", "); }
                }
                return recv + "[" + indexes + "] " + op_assignment_token(n.u2) + " " + rhs;
            }
            case NT::OP_ASGN2: {
                const std::string recv = field_expr(n.u1, depth + 1);
                PortableNodeRef meta = field_node(n.u3);
                if (is_node_type(meta, NT::OP_ASGN2)) {
                    return recv + "." + field_id(meta.ptr->u1) + " " + op_assignment_token(meta.ptr->u2) +
                           " " + field_expr(n.u2, depth + 1);
                }
                return recv + ".__attr " + field_expr(n.u2, depth + 1);
            }
            case NT::OP_ASGN_OR:
            case NT::OP_ASGN_AND: {
                PortableNodeRef assignment = field_node(n.u2);
                std::string lhs = lhs_node_expr(assignment, depth + 1);
                std::string rhs = "nil";
                if (assignment.is_node()) rhs = field_expr(assignment.ptr->u2, depth + 1);
                return lhs + (type == NT::OP_ASGN_OR ? " ||= " : " &&= ") + rhs;
            }
            case NT::IF: {
                std::string text = field_expr(n.u1, depth + 1) + " ? " + field_expr(n.u2, depth + 1) +
                                   " : " + field_expr(n.u3, depth + 1);
                return parent_prec > 5 ? "(" + text + ")" : text;
            }
            case NT::RESCUE: {
                // kRESCUE_MOD is encoded as NEW_RESCUE(lhs, NEW_RESBODY(0,rhs,0), 0).
                PortableNodeRef res = field_node(n.u2);
                if (options_.prefer_rescue_modifier && n.u3.kind == PortableNodeFieldKind::none &&
                    is_node_type(res, NT::RESBODY) && res.ptr->u1.kind == PortableNodeFieldKind::none &&
                    res.ptr->u2.kind == PortableNodeFieldKind::none &&
                    res.ptr->u3.kind == PortableNodeFieldKind::node) {
                    std::string text = field_expr(n.u1, depth + 1) + " rescue " + field_expr(res.ptr->u3, depth + 1);
                    return parent_prec > 4 ? "(" + text + ")" : text;
                }
                return "begin\n" + statement_string(field_node(n.u1), 1, depth + 1) +
                       "rescue\n" + statement_string(is_node_type(res, NT::RESBODY) ? field_node(res.ptr->u3) : PortableNodeRef::null(), 1, depth + 1) + "end";
            }
            case NT::ITER: {
                const PortableNodeRef iter = field_node(n.u3);
                std::ostringstream o;
                if (is_node_type(iter, NT::POSTEXE)) {
                    o << "END {\n";
                    o << statement_string(field_node(n.u2), 1, depth + 1);
                    o << "}";
                    return o.str();
                }
                const std::string call = field_expr(n.u3, depth + 1);
                const std::string vars = block_vars(field_node(n.u1), depth + 1);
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

    void emit_elsif_chain(std::ostringstream& o, const PortableNode& n, std::size_t level, std::size_t depth) {
        o << indent(level) << "elsif " << field_expr(n.u1, depth + 1) << "\n";
        emit_statement(o, field_node(n.u2), level + 1, depth + 1);
        PortableNodeRef e = field_node(n.u3);
        if (!e.is_null()) {
            if (options_.prefer_elsif && is_node_type(e, NT::IF)) {
                emit_elsif_chain(o, *e.ptr, level, depth + 1);
            } else {
                o << indent(level) << "else\n";
                emit_statement(o, e, level + 1, depth + 1);
            }
        }
    }

    void emit_if(std::ostringstream& o, const PortableNode& n, std::size_t level, std::size_t depth) {
        const PortableNodeRef t = field_node(n.u2);
        const PortableNodeRef e = field_node(n.u3);

        // NEW_UNLESS(c,t,0) becomes NODE_IF(c,0,t), so this shape can be
        // recovered without guessing. Cases with both branches remain ambiguous.
        if (options_.prefer_unless_when_unambiguous && t.is_null() && !e.is_null()) {
            o << indent(level) << "unless " << field_expr(n.u1, depth + 1) << "\n";
            emit_statement(o, e, level + 1, depth + 1);
            o << indent(level) << "end\n";
            return;
        }

        o << indent(level) << "if " << field_expr(n.u1, depth + 1) << "\n";
        emit_statement(o, t, level + 1, depth + 1);
        if (!e.is_null()) {
            if (options_.prefer_elsif && is_node_type(e, NT::IF)) {
                emit_elsif_chain(o, *e.ptr, level, depth + 1);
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
            case NT::OPT_N:
                // Internal wrapper used by Ruby's -n/-p modes: while rb_gets(); body; end.
                o << indent(level) << "while gets\n";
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
            case NT::UNTIL: {
                const char* kw = type == NT::WHILE ? "while" : "until";
                // nd_state==0 is the post-test form created from `begin ... end while/until cond`.
                // nd_state==1 is shared by ordinary loops and modifier loops, so those cannot
                // be distinguished from the AST alone and are emitted as block loops.
                const std::uint32_t state = field_numeric_id(n.u3, 1u);
                if (state == 0u) {
                    o << indent(level) << "begin\n";
                    emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                    o << indent(level) << "end " << kw << " " << field_expr(n.u1, depth + 1) << "\n";
                } else {
                    o << indent(level) << kw << " " << field_expr(n.u1, depth + 1) << "\n";
                    emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                    o << indent(level) << "end\n";
                }
                return;
            }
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
                o << indent(level) << masgn_lhs(n, depth + 1) << " = " << field_expr(n.u2, depth + 1) << "\n";
                return;
            case NT::OP_ASGN1:
            case NT::OP_ASGN2:
            case NT::OP_ASGN_OR:
            case NT::OP_ASGN_AND:
                o << indent(level) << expr(ref, depth + 1) << "\n";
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
                o << indent(level) << "alias " << method_fitem(field_node(n.u1), depth + 1)
                  << " " << method_fitem(field_node(n.u2), depth + 1) << "\n";
                return;
            case NT::VALIAS:
                o << indent(level) << "alias " << field_id(n.u1) << " " << field_id(n.u2) << "\n";
                return;
            case NT::UNDEF_NODE:
                o << indent(level) << "undef " << method_fitem(field_node(n.u2), depth + 1) << "\n";
                return;
            case NT::METHOD:
                emit_statement(o, field_node(n.u2), level, depth + 1);
                return;
            case NT::FBODY:
                emit_statement(o, field_node(n.u1), level, depth + 1);
                return;
            case NT::CFUNC:
            case NT::IFUNC:
            case NT::MEMO:
            case NT::ALLOCA:
                o << indent(level) << expr(ref, depth + 1);
                if (options_.emit_internal_node_comments)
                    o << " # internal Ruby 1.8 runtime node; not original source syntax";
                o << "\n";
                return;
            case NT::DMETHOD:
            case NT::BMETHOD:
                o << indent(level) << expr(ref, depth + 1);
                if (options_.emit_unknown_comments)
                    o << " # internal define_method body; method name lives outside this NODE";
                o << "\n";
                return;
            case NT::ITER: {
                const PortableNodeRef iter = field_node(n.u3);
                if (is_node_type(iter, NT::POSTEXE)) {
                    o << indent(level) << "END {\n";
                    emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                    o << indent(level) << "}\n";
                    return;
                }
                o << indent(level) << field_expr(n.u3, depth + 1) << " do";
                const std::string vars = block_vars(field_node(n.u1), depth + 1);
                if (!vars.empty()) o << " |" << vars << "|";
                o << "\n";
                emit_statement(o, field_node(n.u2), level + 1, depth + 1);
                o << indent(level) << "end\n";
                return;
            }
            case NT::RESCUE: {
                PortableNodeRef modifier_res = field_node(n.u2);
                if (options_.prefer_rescue_modifier && n.u3.kind == PortableNodeFieldKind::none &&
                    is_node_type(modifier_res, NT::RESBODY) && modifier_res.ptr->u1.kind == PortableNodeFieldKind::none &&
                    modifier_res.ptr->u2.kind == PortableNodeFieldKind::none &&
                    modifier_res.ptr->u3.kind == PortableNodeFieldKind::node) {
                    o << indent(level) << field_expr(n.u1, depth + 1) << " rescue "
                      << field_expr(modifier_res.ptr->u3, depth + 1) << "\n";
                    return;
                }
                o << indent(level) << "begin\n";
                emit_statement(o, field_node(n.u1), level + 1, depth + 1);
                PortableNodeRef res = field_node(n.u2);
                std::size_t rescue_guard = 0;
                while (is_node_type(res, NT::RESBODY) && rescue_guard++ < options_.max_depth * 8u) {
                    const PortableNode& r = *res.ptr;
                    o << indent(level) << "rescue";
                    PortableNodeRef exc = field_node(r.u2);
                    if (!exc.is_null()) o << " " << args_expr(exc, depth + 1);

                    PortableNodeRef body = field_node(r.u3);
                    std::string capture;
                    PortableNodeRef ignored;
                    const bool has_capture = exception_capture(body, capture, ignored);
                    if (has_capture) o << " => " << capture;
                    o << "\n";

                    if (has_capture) {
                        auto items = block_items(body);
                        emit_node_list(o, items, level + 1, depth + 1, 1);
                    } else {
                        emit_statement(o, body, level + 1, depth + 1);
                    }
                    res = field_node(r.u1);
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

std::string cleanup_ruby_source(std::string source) {
    std::istringstream in(source);
    std::ostringstream out;
    std::string line;
    std::size_t blank_run = 0;
    while (std::getline(in, line)) {
        while (!line.empty() && (line.back() == ' ' || line.back() == '\t' || line.back() == '\r')) line.pop_back();
        const bool blank = line.empty();
        if (blank) {
            ++blank_run;
            if (blank_run > 1) continue;
        } else {
            blank_run = 0;
        }
        out << line << '\n';
    }
    std::string cleaned = out.str();
    while (cleaned.size() >= 2 && cleaned[cleaned.size()-1] == '\n' && cleaned[cleaned.size()-2] == '\n')
        cleaned.pop_back();
    return cleaned;
}

} // namespace rgloader

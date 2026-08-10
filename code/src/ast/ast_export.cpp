#include "rgloader/ast_export.hpp"

#include "rgloader/node_model.hpp"
#include "rgloader/ruby18_node_types.hpp"
#include "rgloader/ruby18_types.hpp"

#include <cmath>
#include <iomanip>
#include <sstream>
#include <stdexcept>

namespace rgloader {
namespace {

std::string json_escape(const std::string& s) {
    std::ostringstream o;
    for (unsigned char c : s) {
        switch (c) {
            case '\\': o << "\\\\"; break;
            case '"': o << "\\\""; break;
            case '\b': o << "\\b"; break;
            case '\f': o << "\\f"; break;
            case '\n': o << "\\n"; break;
            case '\r': o << "\\r"; break;
            case '\t': o << "\\t"; break;
            default:
                if (c < 0x20) {
                    o << "\\u" << std::hex << std::setw(4) << std::setfill('0')
                      << static_cast<unsigned>(c) << std::dec;
                } else {
                    o << static_cast<char>(c);
                }
        }
    }
    return o.str();
}

void indent(std::ostringstream& o, std::size_t n, bool pretty) {
    if (pretty) o << std::string(n * 2u, ' ');
}

void newline(std::ostringstream& o, bool pretty) {
    if (pretty) o << '\n';
}

std::string id_to_string(const DecodedId& id) {
    if (id.form == DecodedId::Form::interned_name) return id.name;
    std::ostringstream o;
    o << "#<raw-id:0x" << std::hex << id.raw << std::dec << ">";
    return o.str();
}

class JsonWriter {
public:
    explicit JsonWriter(AstExportOptions options) : options_(options) {}

    std::string node_root(const PortableNodeRef& root) {
        std::ostringstream o;
        node(o, root, 0, 0);
        return o.str();
    }

    std::string value_root(const PortableValue& root) {
        std::ostringstream o;
        value(o, root, 0, 0);
        return o.str();
    }

private:
    void ensure_depth(std::size_t depth) const {
        if (depth > options_.max_depth) throw std::runtime_error("AST export depth exceeded");
    }

    void node(std::ostringstream& o,
              const PortableNodeRef& ref,
              std::size_t level,
              std::size_t depth) {
        ensure_depth(depth);
        switch (ref.kind) {
            case PortableNodeRefKind::null_node:
                o << "null";
                return;
            case PortableNodeRefKind::immediate_one:
                o << "{\"kind\":\"immediate_node_pointer\",\"value\":1}";
                return;
            case PortableNodeRefKind::immediate_minus_one:
                o << "{\"kind\":\"immediate_node_pointer\",\"value\":-1}";
                return;
            case PortableNodeRefKind::node:
                break;
        }
        if (!ref.ptr) {
            o << "null";
            return;
        }

        const PortableNode& n = *ref.ptr;
        o << "{"; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"kind\": \"node\","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"node_type\": \"" << ruby18_node_type_name(n.node_type) << "\","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"node_type_code\": " << static_cast<unsigned>(n.node_type) << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"line\": " << n.source_line << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"file\": \"" << json_escape(n.source_file) << "\","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"descriptor_raw\": " << n.descriptor_raw << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"serialized_flags\": " << n.serialized_flags << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"u1\": "; field(o, n.u1, level + 1, depth + 1); o << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"u2\": "; field(o, n.u2, level + 1, depth + 1); o << ","; newline(o, options_.pretty_json);
        indent(o, level + 1, options_.pretty_json);
        o << "\"u3\": "; field(o, n.u3, level + 1, depth + 1); newline(o, options_.pretty_json);
        indent(o, level, options_.pretty_json);
        o << "}";
    }

    void field(std::ostringstream& o,
               const PortableNodeField& f,
               std::size_t level,
               std::size_t depth) {
        ensure_depth(depth);
        switch (f.kind) {
            case PortableNodeFieldKind::none:
                o << "null";
                return;
            case PortableNodeFieldKind::node:
                node(o, f.node, level, depth + 1);
                return;
            case PortableNodeFieldKind::id:
                if (!f.id) { o << "null"; return; }
                o << "{\"kind\":\"id\",\"value\":\"" << json_escape(id_to_string(*f.id)) << "\"}";
                return;
            case PortableNodeFieldKind::value:
                if (!f.value) { o << "null"; return; }
                value(o, *f.value, level, depth + 1);
                return;
            case PortableNodeFieldKind::raw_long:
                o << "{\"kind\":\"raw_u32\",\"value\":" << f.raw_long << "}";
                return;
            case PortableNodeFieldKind::local_table: {
                o << "{\"kind\":\"local_table\",\"serialized_count\":"
                  << f.local_table.serialized_count << ",\"reserved\":[\"_\",\"~\"],\"user_ids\":[";
                for (std::size_t i = 0; i < f.local_table.user_ids.size(); ++i) {
                    if (i) o << ',';
                    o << '"' << json_escape(id_to_string(f.local_table.user_ids[i])) << '"';
                }
                o << "]}";
                return;
            }
            case PortableNodeFieldKind::global_entry_from_field1:
                o << "{\"kind\":\"global_entry_from_u1\"";
                if (f.global_entry.field1_id) {
                    o << ",\"id\":\"" << json_escape(id_to_string(*f.global_entry.field1_id)) << "\"";
                }
                o << "}";
                return;
        }
    }

    void value(std::ostringstream& o,
               const PortableValue& v,
               std::size_t level,
               std::size_t depth) {
        ensure_depth(depth);
        o << "{\"kind\":\"value\",\"type\":\"" << ruby18_type_name(v.type) << "\"";
        switch (v.type) {
            case Ruby18Type::nil:
            case Ruby18Type::true_value:
            case Ruby18Type::false_value:
            case Ruby18Type::undef:
                o << ",\"raw\":" << v.raw;
                break;
            case Ruby18Type::fixnum:
                o << ",\"value\":" << v.fixnum << ",\"raw\":" << v.raw;
                break;
            case Ruby18Type::string:
            case Ruby18Type::symbol:
                o << ",\"text\":\"" << json_escape(v.text) << "\"";
                break;
            case Ruby18Type::floating:
                if (std::isfinite(v.floating)) o << ",\"value\":" << std::setprecision(17) << v.floating;
                else o << ",\"value\":null";
                o << ",\"encoding\":{\"negative\":" << (v.float_encoding.negative ? "true" : "false")
                  << ",\"exponent_raw\":" << v.float_encoding.exponent_raw
                  << ",\"mantissa_word\":" << v.float_encoding.mantissa_word
                  << ",\"reserved_word\":" << v.float_encoding.reserved_word
                  << ",\"scale_is_inferred\":" << (v.float_encoding.scale_is_inferred ? "true" : "false") << "}";
                break;
            case Ruby18Type::regexp:
                o << ",\"pattern\":\"" << json_escape(v.regexp.pattern) << "\""
                  << ",\"serialized_flags\":" << v.regexp.serialized_flags
                  << ",\"effective_options\":" << v.regexp.effective_options
                  << ",\"reserved_word\":" << v.regexp.reserved_word;
                break;
            case Ruby18Type::bignum:
                o << ",\"positive\":" << (v.bignum.positive ? "true" : "false") << ",\"limbs\":[";
                for (std::size_t i = 0; i < v.bignum.limbs.size(); ++i) {
                    if (i) o << ',';
                    o << v.bignum.limbs[i];
                }
                o << ']';
                break;
            case Ruby18Type::klass:
                o << ",\"name\":\"" << json_escape(v.klass.name) << "\""
                  << ",\"serialized_flags\":" << v.klass.serialized_flags;
                break;
            case Ruby18Type::object:
                o << ",\"class_name\":\"" << json_escape(v.object.class_name) << "\""
                  << ",\"leading_word\":" << v.object.leading_word
                  << ",\"ivars\":[";
                if (!v.object.ivars.empty()) newline(o, options_.pretty_json);
                for (std::size_t i = 0; i < v.object.ivars.size(); ++i) {
                    indent(o, level + 1, options_.pretty_json);
                    o << "{\"name\":\"" << json_escape(v.object.ivars[i].name) << "\",\"value\":";
                    if (v.object.ivars[i].value) value(o, *v.object.ivars[i].value, level + 1, depth + 1);
                    else o << "null";
                    o << "}";
                    if (i + 1 != v.object.ivars.size()) o << ',';
                    newline(o, options_.pretty_json);
                }
                if (!v.object.ivars.empty()) indent(o, level, options_.pretty_json);
                o << ']';
                break;
            case Ruby18Type::node:
                o << ",\"node\":";
                node(o, v.node, level, depth + 1);
                break;
            default:
                o << ",\"raw\":" << v.raw;
                break;
        }
        o << "}";
    }

    AstExportOptions options_;
};

class TextWriter {
public:
    explicit TextWriter(AstExportOptions options) : options_(options) {}

    std::string node_root(const PortableNodeRef& root) {
        std::ostringstream o;
        node(o, root, 0, 0, "root");
        return o.str();
    }

    std::string value_root(const PortableValue& root) {
        std::ostringstream o;
        value(o, root, 0, 0, "root");
        return o.str();
    }

private:
    void ensure_depth(std::size_t depth) const {
        if (depth > options_.max_depth) throw std::runtime_error("AST export depth exceeded");
    }

    static void line(std::ostringstream& o, std::size_t level, const std::string& s) {
        o << std::string(level * 2u, ' ') << s << '\n';
    }

    void node(std::ostringstream& o,
              const PortableNodeRef& ref,
              std::size_t level,
              std::size_t depth,
              const std::string& label) {
        ensure_depth(depth);
        if (ref.kind == PortableNodeRefKind::null_node) { line(o, level, label + ": null"); return; }
        if (ref.kind == PortableNodeRefKind::immediate_one) { line(o, level, label + ": immediate-node-pointer(1)"); return; }
        if (ref.kind == PortableNodeRefKind::immediate_minus_one) { line(o, level, label + ": immediate-node-pointer(-1)"); return; }
        if (!ref.ptr) { line(o, level, label + ": null"); return; }

        const PortableNode& n = *ref.ptr;
        std::ostringstream h;
        h << label << ": " << ruby18_node_type_name(n.node_type)
          << " (type=" << static_cast<unsigned>(n.node_type)
          << ", line=" << n.source_line;
        if (!n.source_file.empty()) h << ", file=" << n.source_file;
        h << ", descriptor=0x" << std::hex << n.descriptor_raw << std::dec << ")";
        line(o, level, h.str());
        field(o, n.u1, level + 1, depth + 1, "u1");
        field(o, n.u2, level + 1, depth + 1, "u2");
        field(o, n.u3, level + 1, depth + 1, "u3");
    }

    void field(std::ostringstream& o,
               const PortableNodeField& f,
               std::size_t level,
               std::size_t depth,
               const std::string& label) {
        ensure_depth(depth);
        switch (f.kind) {
            case PortableNodeFieldKind::none:
                line(o, level, label + ": null");
                return;
            case PortableNodeFieldKind::node:
                node(o, f.node, level, depth + 1, label);
                return;
            case PortableNodeFieldKind::id:
                line(o, level, label + ": ID " + (f.id ? id_to_string(*f.id) : "<missing>"));
                return;
            case PortableNodeFieldKind::value:
                if (f.value) value(o, *f.value, level, depth + 1, label);
                else line(o, level, label + ": VALUE <missing>");
                return;
            case PortableNodeFieldKind::raw_long: {
                std::ostringstream s;
                s << label << ": raw_u32 " << f.raw_long << " (0x" << std::hex << f.raw_long << std::dec << ")";
                line(o, level, s.str());
                return;
            }
            case PortableNodeFieldKind::local_table: {
                std::ostringstream s;
                s << label << ": local_table count=" << f.local_table.serialized_count << " [_ ~";
                for (const auto& id : f.local_table.user_ids) s << ' ' << id_to_string(id);
                s << ']';
                line(o, level, s.str());
                return;
            }
            case PortableNodeFieldKind::global_entry_from_field1:
                line(o, level, label + ": global_entry_from_u1 " +
                     (f.global_entry.field1_id ? id_to_string(*f.global_entry.field1_id) : "<missing-id>"));
                return;
        }
    }

    void value(std::ostringstream& o,
               const PortableValue& v,
               std::size_t level,
               std::size_t depth,
               const std::string& label) {
        ensure_depth(depth);
        std::ostringstream s;
        s << label << ": " << ruby18_type_name(v.type);
        switch (v.type) {
            case Ruby18Type::nil: s << " nil"; break;
            case Ruby18Type::true_value: s << " true"; break;
            case Ruby18Type::false_value: s << " false"; break;
            case Ruby18Type::undef: s << " undef"; break;
            case Ruby18Type::fixnum: s << ' ' << v.fixnum; break;
            case Ruby18Type::string: s << " \"" << v.text << "\""; break;
            case Ruby18Type::symbol: s << " :" << v.text; break;
            case Ruby18Type::floating: s << ' ' << std::setprecision(17) << v.floating << " [scale inferred]"; break;
            case Ruby18Type::regexp: s << " /" << v.regexp.pattern << "/ options=" << v.regexp.effective_options; break;
            case Ruby18Type::bignum: s << " limbs=" << v.bignum.limbs.size(); break;
            case Ruby18Type::klass: s << " class=" << v.klass.name; break;
            case Ruby18Type::object: s << " class=" << v.object.class_name; break;
            case Ruby18Type::node:
                line(o, level, s.str());
                node(o, v.node, level + 1, depth + 1, "node");
                return;
            default: s << " raw=" << v.raw; break;
        }
        line(o, level, s.str());

        if (v.type == Ruby18Type::object) {
            for (const auto& iv : v.object.ivars) {
                if (iv.value) value(o, *iv.value, level + 1, depth + 1, "@" + iv.name);
                else line(o, level + 1, "@" + iv.name + ": null");
            }
        }
    }

    AstExportOptions options_;
};

} // namespace

std::string ast_to_json(const PortableNodeRef& root, AstExportOptions options) {
    return JsonWriter(options).node_root(root);
}

std::string value_to_json(const PortableValue& root, AstExportOptions options) {
    return JsonWriter(options).value_root(root);
}

std::string ast_to_text(const PortableNodeRef& root, AstExportOptions options) {
    return TextWriter(options).node_root(root);
}

std::string value_to_text(const PortableValue& root, AstExportOptions options) {
    return TextWriter(options).value_root(root);
}

} // namespace rgloader

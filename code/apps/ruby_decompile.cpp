#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/node_decoder.hpp"
#include "rgloader/ruby_source.hpp"

#include <fstream>
#include <iostream>
#include <iterator>
#include <stdexcept>
#include <string>
#include <vector>

using namespace rgloader;

namespace {

std::vector<std::uint8_t> read_all(const std::string& path) {
    std::ifstream f(path, std::ios::binary);
    if (!f) throw std::runtime_error("cannot open input file: " + path);
    return std::vector<std::uint8_t>(std::istreambuf_iterator<char>(f), {});
}

void usage(const char* argv0) {
    std::cerr
        << "Usage: " << argv0 << " <decoded_ast_payload.bin> [options]\n"
        << "Options:\n"
        << "  --value-root          Decode a serialized VALUE root instead of NODE\n"
        << "  --source FILE         Attach source filename metadata\n"
        << "  --format-version N    RGLoader AST format compatibility word\n"
        << "  --line-comments       Emit recovered source-line comments\n"
        << "  --no-fallback-comments  Suppress unsupported-node comments\n"
        << "  --no-cleanup          Disable whitespace cleanup\n"
        << "  --no-elsif            Keep nested else/if instead of compact elsif\n"
        << "  --no-unless           Do not recover unambiguous unless-shaped IF nodes\n\n"
        << "Input must already be an authorized/decoded AST payload. This CLI does\n"
        << "not expose license-validation bypasses, key discovery, or skip-validation\n"
        << "switches.\n";
}

} // namespace

int main(int argc, char** argv) {
    if (argc < 2) {
        usage(argv[0]);
        return 2;
    }

    const std::string input = argv[1];
    bool value_root = false;
    NodeDecoderOptions node_options;
    RubySourceOptions source_options;

    for (int i = 2; i < argc; ++i) {
        const std::string a = argv[i];
        if (a == "--value-root") value_root = true;
        else if (a == "--source" && i + 1 < argc) node_options.current_source_file = argv[++i];
        else if (a == "--format-version" && i + 1 < argc)
            node_options.format_version = static_cast<std::uint32_t>(std::stoul(argv[++i]));
        else if (a == "--line-comments") source_options.emit_line_comments = true;
        else if (a == "--no-fallback-comments") source_options.emit_unknown_comments = false;
        else if (a == "--no-cleanup") source_options.normalize_whitespace = false;
        else if (a == "--no-elsif") source_options.prefer_elsif = false;
        else if (a == "--no-unless") source_options.prefer_unless_when_unambiguous = false;
        else {
            usage(argv[0]);
            return 2;
        }
    }

    try {
        auto bytes = read_all(input);
        auto* ms = mstream_open_ex(bytes.data(), bytes.size(), MSTREAM_NOFREE);
        if (!ms) throw std::runtime_error("could not open memory stream");

        Decoder decoder(ms);
        NodeDecoder nodes(decoder, node_options);

        if (value_root) {
            auto value = nodes.value_decoder().decode_value();
            if (!value || !decoder.ok()) throw std::runtime_error("VALUE decode failed");
            std::cout << value_to_ruby(*value, source_options) << '\n';
        } else {
            auto root = nodes.decode_node();
            if (!root || !decoder.ok()) throw std::runtime_error("NODE decode failed");
            std::cout << ast_to_ruby(*root, source_options);
        }

        mstream_close(ms);
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "error: " << e.what() << '\n';
        return 1;
    }
}

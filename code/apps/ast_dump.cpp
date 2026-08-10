#include "rgloader/ast_export.hpp"
#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/node_decoder.hpp"

#include <fstream>
#include <iostream>
#include <iterator>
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
        << "Usage: " << argv0 << " <decoded_ast_payload.bin> [--json|--text]"
        << " [--value-root] [--source FILE] [--format-version N]\n\n"
        << "This CLI intentionally accepts an already-authorized/decoded AST payload.\n"
        << "Protected-container validation and key acquisition remain caller-provided in\n"
        << "PortableRGLoader rather than being exposed as bypass switches here.\n";
}

} // namespace

int main(int argc, char** argv) {
    if (argc < 2) {
        usage(argv[0]);
        return 2;
    }

    std::string input = argv[1];
    bool json = true;
    bool value_root = false;
    NodeDecoderOptions options;

    for (int i = 2; i < argc; ++i) {
        const std::string a = argv[i];
        if (a == "--json") json = true;
        else if (a == "--text") json = false;
        else if (a == "--value-root") value_root = true;
        else if (a == "--source" && i + 1 < argc) options.current_source_file = argv[++i];
        else if (a == "--format-version" && i + 1 < argc) options.format_version = static_cast<std::uint32_t>(std::stoul(argv[++i]));
        else {
            usage(argv[0]);
            return 2;
        }
    }

    try {
        auto bytes = read_all(input);
        auto* ms = mstream_open_ex(bytes.data(), bytes.size(), MSTREAM_NOFREE);
        if (!ms) throw std::runtime_error("could not open memory stream");
        Decoder d(ms);
        NodeDecoder nd(d, options);

        if (value_root) {
            auto v = nd.value_decoder().decode_value();
            if (!v || !d.ok()) throw std::runtime_error("VALUE decode failed");
            std::cout << (json ? value_to_json(*v) : value_to_text(*v));
        } else {
            auto n = nd.decode_node();
            if (!n || !d.ok()) throw std::runtime_error("NODE decode failed");
            std::cout << (json ? ast_to_json(*n) : ast_to_text(*n));
        }
        mstream_close(ms);
        return 0;
    } catch (const std::exception& e) {
        std::cerr << "error: " << e.what() << '\n';
        return 1;
    }
}

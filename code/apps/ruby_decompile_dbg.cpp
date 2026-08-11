#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/node_decoder.hpp"
#include "rgloader/ruby_source.hpp"

#include <fstream>
#include <iostream>
#include <iterator>
#include <vector>

using namespace rgloader;

static std::vector<std::uint8_t> read_all(const std::string& p) {
    std::ifstream f(p, std::ios::binary);
    return std::vector<std::uint8_t>(std::istreambuf_iterator<char>(f), {});
}

int main(int argc, char** argv) {
    if (argc < 2) { std::cerr << "usage: prog ast.bin [fmtver]\n"; return 2; }
    auto bytes = read_all(argv[1]);
    NodeDecoderOptions no;
    if (argc >= 3) no.format_version = (std::uint32_t)std::stoul(argv[2]);
    // auto-skip 4-byte size prefix if first u32 ~= total size
    std::size_t off = 0;
    if (bytes.size() >= 4) {
        std::uint32_t pfx = bytes[0] | (bytes[1]<<8) | (bytes[2]<<16) | ((std::uint32_t)bytes[3]<<24);
        if (pfx == bytes.size() || pfx == bytes.size()-4) off = 4;
    }
    auto* ms = mstream_open_ex(bytes.data()+off, bytes.size()-off, MSTREAM_NOFREE);
    Decoder decoder(ms);
    NodeDecoder nodes(decoder, no);
    RubySourceOptions so;
    // rgloader_load calls __decode_node exactly ONCE: payload is a single root.
    auto root = nodes.decode_node();
    if (root && decoder.ok()) std::cout << ast_to_ruby(*root, so);
    std::cerr << "size=" << bytes.size()
              << " ok=" << decoder.ok()
              << " error=" << (int)decoder.error()
              << " pos=" << ms->position
              << " has_root=" << (bool)root << "\n";
    mstream_close(ms);
    return 0;
}

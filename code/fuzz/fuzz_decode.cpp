#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/node_decoder.hpp"
#include <cstdint>
#include <fstream>
#include <iostream>
#include <iterator>
#include <vector>
using namespace rgloader;
int main(int argc,char**argv){
  if(argc!=2){std::cerr<<"usage: rgloader-fuzz-decode <bytes.bin>\n";return 2;}
  std::ifstream f(argv[1],std::ios::binary); if(!f)return 2;
  std::vector<std::uint8_t>b{std::istreambuf_iterator<char>(f),{}};
  if(b.size()>32u*1024u*1024u)return 0;
  MemoryStream*ms=mstream_open_ex(b.data(),b.size(),MSTREAM_NOFREE); if(!ms)return 0;
  Decoder d(ms); d.max_id_bytes=4096; d.max_string_bytes=4096; NodeDecoderOptions o; o.max_nodes=4096; o.max_depth=256; o.max_local_ids=4096;
  NodeDecoder n(d,o); n.value_decoder().max_string_bytes=4096; n.value_decoder().max_bignum_limbs=4096; n.value_decoder().max_object_ivars=4096; (void)n.decode_node(); mstream_close(ms); return 0;
}

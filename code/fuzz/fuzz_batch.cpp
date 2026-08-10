#include "rgloader/decode.hpp"
#include "rgloader/mstream.hpp"
#include "rgloader/node_decoder.hpp"
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace rgloader;
int main(int argc,char**argv){
  std::size_t cases=argc>1?static_cast<std::size_t>(std::strtoull(argv[1],nullptr,10)):1000;
  std::mt19937 rng(0x52474c44u); std::uniform_int_distribution<int> len(1,4096), byte(0,255);
  for(std::size_t i=0;i<cases;++i){
    std::vector<std::uint8_t>b(static_cast<std::size_t>(len(rng))); for(auto&x:b)x=static_cast<std::uint8_t>(byte(rng));
    MemoryStream*ms=mstream_open_ex(b.data(),b.size(),MSTREAM_NOFREE); if(!ms) continue;
    Decoder d(ms); d.max_id_bytes=4096; d.max_string_bytes=4096; NodeDecoderOptions o; o.max_nodes=4096; o.max_depth=256; o.max_local_ids=4096;
    NodeDecoder n(d,o); n.value_decoder().max_string_bytes=4096; n.value_decoder().max_bignum_limbs=4096; n.value_decoder().max_object_ivars=4096; (void)n.decode_node(); mstream_close(ms);
  }
  std::cout<<"phase15 fuzz-batch: OK cases="<<cases<<"\n"; return 0;
}

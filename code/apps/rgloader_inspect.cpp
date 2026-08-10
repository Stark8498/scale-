#include "rgloader/outer_format.hpp"
#include <fstream>
#include <iostream>
#include <iterator>
#include <stdexcept>
#include <string>
using namespace rgloader;
static std::string read_text(const std::string& p){std::ifstream f(p,std::ios::binary);if(!f)throw std::runtime_error("cannot open "+p);return {std::istreambuf_iterator<char>(f),{}};}
int main(int argc,char**argv){
  if(argc!=3 || std::string(argv[1])!="inspect-outer"){
    std::cerr<<"Usage: rgloader-inspect inspect-outer <base64-container.txt>\n"
             <<"This command only parses the outer envelope; it does not bypass validation or discover keys.\n"; return 2;}
  try{
    auto c=parse_outer_container(read_text(argv[2]));
    std::cout<<"payload_offset="<<c.payload_offset<<"\n";
    std::cout<<"payload_bytes="<<c.payload.size()<<"\n";
    if(c.header.selector) std::cout<<"selector="<<*c.header.selector<<"\n";
    if(c.header.option1_value) std::cout<<"option1_value="<<*c.header.option1_value<<"\n";
    if(c.header.payload_size) std::cout<<"declared_payload_size="<<*c.header.payload_size<<"\n";
    std::cout<<"option2="<<(c.header.option2?1:0)<<"\n";
    std::cout<<"option3="<<(c.header.option3?1:0)<<"\n";
    std::cout<<"extension_80_bytes="<<c.header.extension_80.size()<<"\n";
    return 0;
  }catch(const std::exception&e){std::cerr<<"error: "<<e.what()<<"\n";return 1;}
}

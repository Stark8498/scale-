cmake_minimum_required(VERSION 3.16)
project(rgloader_portable VERSION 0.15.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
option(RGLOADER_ENABLE_SANITIZERS "Enable ASan/UBSan for hardening tests" OFF)
if(RGLOADER_ENABLE_SANITIZERS AND NOT MSVC)
  add_compile_options(-fsanitize=address,undefined -fno-omit-frame-pointer)
  add_link_options(-fsanitize=address,undefined)
endif()

find_package(OpenSSL REQUIRED)

set(RGLOADER_SOURCES
  base64.cpp blowfish.cpp blowfish_decrypt.cpp blowfish_init.cpp checksum.cpp
  decode.cpp lzss_nrv2b.cpp mstream.cpp node_decoder.cpp node_schema.cpp
  outer_format.cpp portable_rgloader.cpp value_decoder.cpp ast_export.cpp ruby_source.cpp)

add_library(rgloader_portable STATIC ${RGLOADER_SOURCES})
target_include_directories(rgloader_portable PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(rgloader_portable PUBLIC OpenSSL::Crypto)
if(MSVC)
  target_compile_options(rgloader_portable PRIVATE /W4)
else()
  target_compile_options(rgloader_portable PRIVATE -Wall -Wextra -Wpedantic)
endif()

add_executable(rgloader-ast-dump ast_dump.cpp)
target_link_libraries(rgloader-ast-dump PRIVATE rgloader_portable)
add_executable(rgloader-ruby-decompile ruby_decompile.cpp)
target_link_libraries(rgloader-ruby-decompile PRIVATE rgloader_portable)
add_executable(rgloader-inspect rgloader_inspect.cpp)
target_link_libraries(rgloader-inspect PRIVATE rgloader_portable)
add_executable(rgloader-fuzz-decode fuzz_decode.cpp)
target_link_libraries(rgloader-fuzz-decode PRIVATE rgloader_portable)
add_executable(rgloader-fuzz-batch fuzz_batch.cpp)
target_link_libraries(rgloader-fuzz-batch PRIVATE rgloader_portable)

include(CTest)
if(BUILD_TESTING)
  add_executable(phase11-tests tests_phase11.cpp)
  target_link_libraries(phase11-tests PRIVATE rgloader_portable)
  add_test(NAME phase11 COMMAND phase11-tests)
  add_executable(phase15-tests tests_phase15.cpp)
  target_link_libraries(phase15-tests PRIVATE rgloader_portable)
  add_test(NAME phase15 COMMAND phase15-tests)
endif()

install(TARGETS rgloader_portable rgloader-ast-dump rgloader-ruby-decompile rgloader-inspect rgloader-fuzz-decode rgloader-fuzz-batch
        ARCHIVE DESTINATION lib RUNTIME DESTINATION bin)
install(FILES
  ast_export.hpp ast_types.hpp base64.hpp blowfish.hpp checksum.hpp decode.hpp
  lzss_nrv2b.hpp mstream.hpp node_decoder.hpp node_model.hpp node_schema.hpp
  outer_format.hpp portable_rgloader.hpp ruby18_node_types.hpp ruby18_types.hpp
  ruby_source.hpp value_decoder.hpp value_model.hpp
  DESTINATION include/rgloader_portable)

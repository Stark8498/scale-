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

# src/crypto/blowfish_init.cpp delegates the Blowfish key schedule to
# OpenSSL's BF_set_key; nothing else in the tree needs libcrypto.
find_package(OpenSSL REQUIRED)

# ---------------------------------------------------------------------------
# Library. Sources are grouped by responsibility; docs/ASM_TO_CPP.md maps each
# group back to the disassembly it was recovered from.
# ---------------------------------------------------------------------------
add_library(rgloader_portable STATIC
  src/core/portable_rgloader.cpp

  src/format/outer_format.cpp
  src/format/decode.cpp

  src/codec/base64.cpp
  src/codec/lzss_nrv2b.cpp

  src/io/mstream.cpp

  src/ast/value_decoder.cpp
  src/ast/node_decoder.cpp
  src/ast/node_schema.cpp
  src/ast/ast_export.cpp
  src/ast/ruby_source.cpp

  src/crypto/blowfish.cpp
  src/crypto/blowfish_init.cpp
  src/crypto/blowfish_decrypt.cpp
  src/crypto/checksum.cpp)

target_include_directories(rgloader_portable
  PUBLIC $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
         $<INSTALL_INTERFACE:include>)
target_link_libraries(rgloader_portable PUBLIC OpenSSL::Crypto)

if(MSVC)
  target_compile_options(rgloader_portable PRIVATE /W4)
else()
  target_compile_options(rgloader_portable PRIVATE -Wall -Wextra -Wpedantic)
endif()

# ---------------------------------------------------------------------------
# Executables: three inspection tools and two fuzz drivers.
# ---------------------------------------------------------------------------
foreach(app_pair
    "rgloader-ast-dump;apps/ast_dump.cpp"
    "rgloader-ruby-decompile;apps/ruby_decompile.cpp"
    "rgloader-inspect;apps/rgloader_inspect.cpp"
    "rgloader-fuzz-decode;fuzz/fuzz_decode.cpp"
    "rgloader-fuzz-batch;fuzz/fuzz_batch.cpp")
  list(GET app_pair 0 app_name)
  list(GET app_pair 1 app_src)
  add_executable(${app_name} ${app_src})
  target_link_libraries(${app_name} PRIVATE rgloader_portable)
endforeach()

# ---------------------------------------------------------------------------
# Tests. One binary per recovery phase, each linked against the whole library.
#
# The phase 7-10 tests write their recovered Ruby to the working directory
# (phase7_sample_recovered.rb and friends). No test READS a fixture, so they run
# in the build tree and that output lands there instead of in the source tree.
# ---------------------------------------------------------------------------
include(CTest)
if(BUILD_TESTING)
  set(RGLOADER_TESTS
    phase02:tests/test_phase02_primitives.cpp
    phase03:tests/test_phase03_container.cpp
    phase04:tests/test_phase04_values.cpp
    phase05:tests/test_phase05_nodes.cpp
    phase06:tests/test_phase06_pipeline.cpp
    phase07:tests/test_phase07_source_basic.cpp
    phase08:tests/test_phase08_source_advanced.cpp
    phase09:tests/test_phase09_source_misc.cpp
    phase10:tests/test_phase10_source_cleanup.cpp)

  foreach(entry ${RGLOADER_TESTS})
    string(REPLACE ":" ";" parts ${entry})
    list(GET parts 0 test_name)
    list(GET parts 1 test_src)
    add_executable(${test_name}-tests ${test_src})
    target_link_libraries(${test_name}-tests PRIVATE rgloader_portable)
    add_test(NAME ${test_name} COMMAND ${test_name}-tests
             WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR})
  endforeach()
endif()

# ---------------------------------------------------------------------------
install(TARGETS rgloader_portable
        rgloader-ast-dump rgloader-ruby-decompile rgloader-inspect
        rgloader-fuzz-decode rgloader-fuzz-batch
        ARCHIVE DESTINATION lib RUNTIME DESTINATION bin)
install(DIRECTORY include/rgloader DESTINATION include)

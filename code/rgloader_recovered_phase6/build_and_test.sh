#!/usr/bin/env bash
set -euo pipefail
cxx="${CXX:-g++}"
flags=(-std=c++17 -Wall -Wextra -pedantic)

"$cxx" "${flags[@]}" \
  mstream.cpp decode.cpp base64.cpp outer_format.cpp \
  blowfish.cpp blowfish_decrypt.cpp blowfish_init.cpp lzss_nrv2b.cpp \
  node_schema.cpp value_decoder.cpp node_decoder.cpp ast_export.cpp portable_rgloader.cpp \
  tests_phase6.cpp -lcrypto -o phase6_tests
./phase6_tests

"$cxx" "${flags[@]}" \
  mstream.cpp decode.cpp node_schema.cpp value_decoder.cpp node_decoder.cpp ast_export.cpp \
  ast_dump.cpp -o ast_dump

"$cxx" "${flags[@]}" \
  mstream.cpp decode.cpp node_schema.cpp value_decoder.cpp node_decoder.cpp \
  tests_phase5.cpp -o phase5_tests
./phase5_tests

"$cxx" "${flags[@]}" mstream.cpp decode.cpp value_decoder.cpp tests_phase4.cpp -o phase4_tests
./phase4_tests

"$cxx" "${flags[@]}" mstream.cpp decode.cpp base64.cpp outer_format.cpp node_schema.cpp tests_phase3.cpp -o phase3_tests
./phase3_tests

"$cxx" "${flags[@]}" mstream.cpp decode.cpp base64.cpp blowfish.cpp blowfish_decrypt.cpp blowfish_init.cpp lzss_nrv2b.cpp checksum.cpp tests.cpp -lcrypto -o phase2_regression_tests
./phase2_regression_tests

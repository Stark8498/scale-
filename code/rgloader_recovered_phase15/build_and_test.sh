#!/usr/bin/env bash
set -euo pipefail
cxx="${CXX:-g++}"
flags=(-std=c++17 -Wall -Wextra -pedantic)

"$cxx" "${flags[@]}" ruby_source.cpp tests_phase10.cpp -o phase10_tests
./phase10_tests
if command -v ruby >/dev/null 2>&1; then
  ruby -c phase10_sample_recovered.rb
fi

"$cxx" "${flags[@]}" ruby_source.cpp tests_phase9.cpp -o phase9_tests
./phase9_tests
if command -v ruby >/dev/null 2>&1; then
  ruby -c phase9_sample_recovered.rb
fi

"$cxx" "${flags[@]}" ruby_source.cpp tests_phase8.cpp -o phase8_tests
./phase8_tests
if command -v ruby >/dev/null 2>&1; then
  ruby -c phase8_sample_recovered.rb
  ruby -c phase8_syntax_sample.rb
fi

"$cxx" "${flags[@]}" ruby_source.cpp tests_phase7.cpp -o phase7_tests
./phase7_tests
if command -v ruby >/dev/null 2>&1; then
  ruby -c phase7_sample_recovered.rb
fi

"$cxx" "${flags[@]}" \
  mstream.cpp decode.cpp node_schema.cpp value_decoder.cpp node_decoder.cpp ruby_source.cpp \
  ruby_decompile.cpp -o ruby_decompile

python3 - <<'PY'
import struct
flags = (91 << 11) | (7 << 19)
open('phase8_nil_ast.bin', 'wb').write(struct.pack('<II', 0x80000000, flags))
PY
./ruby_decompile phase8_nil_ast.bin --source demo.rb --line-comments > phase8_nil.rb
if command -v ruby >/dev/null 2>&1; then
  ruby -c phase8_nil.rb
fi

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

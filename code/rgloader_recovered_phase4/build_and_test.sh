#!/usr/bin/env bash
set -euo pipefail
cxx="${CXX:-g++}"
flags=(-std=c++17 -Wall -Wextra -pedantic)
"$cxx" "${flags[@]}" mstream.cpp decode.cpp value_decoder.cpp tests_phase4.cpp -o phase4_tests
./phase4_tests
if [[ -x ./phase3_tests ]]; then ./phase3_tests; fi
if [[ -x ./phase2_regression_tests ]]; then ./phase2_regression_tests; fi

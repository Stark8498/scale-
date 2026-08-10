#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
build="${1:-$here/build}"
cmake -S "$here" -B "$build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$build" -j2
ctest --test-dir "$build" --output-on-failure
"$here/corpus_validate.py" "$here/fixtures" --decompiler "$build/rgloader-ruby-decompile" --report "$here/TEST_RESULTS_PHASE13.json"

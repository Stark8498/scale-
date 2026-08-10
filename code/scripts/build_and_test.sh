#!/usr/bin/env bash
# Configure, build and test the recovered loader.
#
# The pre-reorganization version of this script compiled each phase test by
# hand, naming source files that all sat in one flat directory. The tree is now
# laid out by responsibility (see docs/REPO_LAYOUT_DECISION.md) and CMake owns
# the source list, so this drives CMake instead of duplicating it.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="${BUILD_DIR:-$root/build}"
build_type="${BUILD_TYPE:-RelWithDebInfo}"

# Extra -D flags go in RGLOADER_CMAKE_ARGS, e.g.
#   RGLOADER_CMAKE_ARGS="-DRGLOADER_ENABLE_SANITIZERS=ON" scripts/build_and_test.sh
read -r -a extra_args <<< "${RGLOADER_CMAKE_ARGS:-}"

cmake -S "$root" -B "$build_dir" \
      -DCMAKE_BUILD_TYPE="$build_type" \
      "${extra_args[@]+"${extra_args[@]}"}"

cmake --build "$build_dir" --config "$build_type" --parallel

ctest --test-dir "$build_dir" --build-config "$build_type" --output-on-failure

# The Ruby port is checked separately: it has no C++ build step.
if command -v ruby >/dev/null 2>&1; then
  echo "--- ruby port"
  ruby -c "$root/ruby/rgloader_portable.rb"
  ruby "$root/ruby/test/test_rgloader_portable.rb"
else
  echo "--- ruby not found, skipping the Ruby port" >&2
fi

# Optional: prove the recovered C++ still agrees with the disassembly it came
# from. Needs the .asm listing, which is not part of this tree.
if [ -n "${RGLOADER_ASM:-}" ]; then
  echo "--- asm consistency"
  python3 "$root/tools/verify_asm_map.py" "$RGLOADER_ASM"
fi

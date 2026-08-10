# Why the tree is laid out this way

The recovery ran for fifteen phases, and for all fifteen it kept its working
habit: every new file landed at the top of `code/`, and each phase was preserved
by copying the whole directory to `rgloader_recovered_phaseN/`. That is a good
habit *while* reverse-engineering — a phase you can diff against is worth more
than a tidy directory — and a bad one afterwards.

What it cost by the end:

- **Fifteen near-identical snapshots**, plus five `.zip` archives of the same
  snapshots. Around 19 MB, of which the great majority was the same file
  fifteen times over.
- **No single answer to "where does X live?"** `decode.cpp` existed in fourteen
  places, and the copy at `code/decode.cpp` was *stale* — an earlier phase, not
  the newest one. Anyone reading the top-level copy was reading old code.
- **Committed build products.** 56 compiled test binaries (`phase6_tests`,
  `ast_dump`, …) tracked alongside their sources.
- **A build that referenced files that were not there.** The phase 15
  `CMakeLists.txt` declared `tests_phase11.cpp` and `tests_phase15.cpp`; neither
  file exists in any snapshot. A fresh checkout could not configure.
- **Flat includes.** Every header sat next to every `.cpp`, so
  `#include "decode.hpp"` resolved by accident of directory rather than by
  design, and there was no include root to hand to a consumer.

## What replaced it

**One copy of each file, at its newest version.** The tree is built from the
phase 15 snapshot, except the nine phase test sources, whose newest copies are in
phase 10 — phases 11–15 stopped carrying them. Nothing is lost by deleting the
snapshots: they are in Git history, at the commit before this one.

**`src/` grouped by responsibility, not alphabetically.** The groups are the ones
`docs/ASM_TO_CPP.md` already used to explain the recovery — `core`, `format`,
`codec`, `crypto`, `io`, `ast`. The disassembly is one file covering the whole
extension, so a reader needs *some* map from assembly responsibility to C++, and
the directory structure may as well be that map.

**`include/rgloader/` as the only public include root.** Includes are now
`#include "rgloader/decode.hpp"`: unambiguous, namespaced against a consumer's own
headers, and installable as a unit (`install(DIRECTORY include/rgloader)`).

**Tests named for what they test, not for when they were written.**
`tests_phase3.cpp` became `tests/test_phase03_container.cpp`. The phase number
stays — it is how the notes in `docs/recovery/phases/` refer to them — but the
name now says what is inside, and zero-padding makes them sort correctly.

**Recovery record kept, recovery debris dropped.** `docs/recovery/` keeps every
phase's notes and semantic maps, because they are the evidence behind the code.
What went away was per-phase *output*: `TEST_RESULTS_PHASE*.txt`,
`FUZZ_RESULTS_PHASE15.json`, `ASM_CONSISTENCY_PHASE*.txt`, the
`phaseN_sample_recovered.rb` files. Those are re-generable by running the tools;
the notes are not.

## The trade this makes

Losing the snapshots means you can no longer diff phase 11 against phase 12 by
looking at two directories side by side. You now do it with `git diff` against the
commit that removed them, which is the tool for the job and was always available.

The cost is real for one case: reproducing the *exact* build of an old phase,
whose `CMakeLists.txt` differed. If that matters, check out the parent commit.
It is a rarer need than "read the current code without wondering which copy is
current", which was previously impossible.

## What did not change

No recovered logic was edited. The reorganization moved files, rewrote `#include`
lines to carry the `rgloader/` prefix, and fixed two things that the move itself
broke: `ruby/test/test_rgloader_portable.rb` needed `require_relative
'../rgloader_portable'` once it sat one directory deeper, and
`scripts/build_and_test.sh` had hard-coded the flat file list, so it now drives
CMake instead of duplicating the source list. Behaviour is unchanged; all nine
phase tests and the Ruby port test pass.

# Primary source references used for Phase 9

Ruby 1.8.7 upstream source:

- `node.h` (node enum, field aliases, NEW_* constructors):
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/node.h
- `parse.y` (match generation, block-pass lowering, END lowering, flip-flop lowering):
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/parse.y
- `eval.c` (runtime semantics for MATCH*, backrefs, BLOCK_PASS, FLIP*, POSTEXE, ATTRSET):
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/eval.c

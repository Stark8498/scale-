# Primary source references — Phase 10

Ruby 1.8.7 source tree:

- `node.h` — node enum, field macros and constructors:
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/node.h
- `parse.y` — ALIAS/UNDEF grammar, modifier loop construction, `-n/-p` wrapping:
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/parse.y
- `eval.c` — `NODE_OPT_N`, WHILE/UNTIL `nd_state`, CREF runtime chain,
  `NODE_DMETHOD` / `NODE_BMETHOD` evaluation and `define_method` construction:
  https://raw.githubusercontent.com/ruby/ruby/ruby_1_8_7/eval.c

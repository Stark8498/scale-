# Phase 5 source map

Primary native source: `rgloader_asm/rgloader.mingw.asm`.

| Native area | Recovered behavior | Portable file |
|---|---|---|
| `0x6cd468f4` `__decode_node` | entry, sentinel words, allocation, descriptor mask | `node_decoder.cpp` |
| `0x6cd469c7` | `descriptor & 0x7fffffff` | `node_decoder.cpp` |
| `0x6cd46ab8` | flags -> node type `(flags >> 11) & 0xff` | `node_decoder.cpp` |
| `0x6cd46a1a..0x6cd46c3e` | u1 descriptor dispatch | `node_decoder.cpp` |
| `0x6cd46a43..0x6cd46c75` | u2 descriptor dispatch | `node_decoder.cpp` |
| `0x6cd46a63..0x6cd46d2e` | u3 descriptor dispatch | `node_decoder.cpp` |
| `0x6cd46c89` | `rb_global_entry(u1.id)` | `PortableGlobalEntryRef` |
| `0x6cd46d33..0x6cd46dc6` | local-table count + reserved IDs + decoded IDs | `PortableLocalTable` |
| `0x6cd46ca4..0x6cd46cdf` | version>4 + `NODE_ARRAY` iterative u3 chain | `decode_array_tail_chain()` |
| Ruby 1.8.7 `node.h` | NODE union interpretation / node type table | `node_model.hpp`, `ruby18_node_types.hpp` |

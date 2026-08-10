# Phase 9 reverse-engineering notes

## Back references

Ruby 1.8 `NEW_NTH_REF(n)` and `NEW_BACK_REF(n)` store the numeric index or
back-reference character in `u2` (`nd_nth`). Phase 9 emits the corresponding
Ruby globals (`$2`, `$&`, `$'`, `$+`, etc.).

## Regex match nodes

Ruby 1.8's parser uses specialized nodes when one operand is a regexp:

- `MATCH`: optimized implicit match against `$_` when a regexp literal is used
  as a condition.
- `MATCH2`: regexp is in `u1`, matched value in `u2`.
- `MATCH3`: regexp is in `u1`, but the original source had the non-regexp value
  on the left. The decompiler therefore emits `u2 =~ u1`.

This restores source orientation rather than simply following evaluator operand
order.

## BLOCK_PASS

`NEW_BLOCK_PASS(block)` begins with the block expression in `u2`. The parser's
`arg_blk_pass(args, block_pass)` fills `u1` with the normal argument list. The
call constructors then place the actual CALL/FCALL/SUPER node in `u3`.

Phase 9 therefore reconstructs:

```ruby
foo(a, b, &blk)
obj.foo(a, &blk)
super(a, &blk)
```

without treating `&blk` as a normal array argument.

## Flip-flop nodes

When a range is used as a condition, Ruby 1.8 changes `DOT2`/`DOT3` into
`FLIP2`/`FLIP3` and stores runtime state in `u3`. The source spelling is still
`beg..end` or `beg...end`, so Phase 9 prints that spelling and deliberately does
not expose the hidden VM state slot.

## POSTEXE / END

The parser lowers:

```ruby
END { body }
```

into an `ITER` node whose iterator is `NODE_POSTEXE`. The evaluator registers
the current block as an end proc. Phase 9 recognizes this enclosing shape and
prints `END { ... }` instead of a fictitious method call.

## ATTRSET limitation

`NODE_ATTRSET` is generated internally by `rb_attr` for an attribute writer and
contains the target ivar ID, not the original source-level writer parameter
name. Phase 9 emits:

```ruby
@name = __rgloader_value
```

The placeholder is intentionally explicit. It avoids inventing a variable name
that does not exist in the serialized node.

## Safety boundary

Phase 9 only changes AST-to-source reconstruction. The fail-closed validation
boundary introduced earlier remains unchanged; no key recovery or license
bypass path is added.

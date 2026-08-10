# Phase 10 reverse-engineering notes

## 1. ALIAS / UNDEF

Ruby 1.8.7 `node.h` defines:

```c
#define NEW_ALIAS(n,o) NEW_NODE(NODE_ALIAS,n,o,0)
#define NEW_UNDEF(i)   NEW_NODE(NODE_UNDEF,0,i,0)
```

In `parse.y`, both operands are `fitem`; `fitem` normally becomes
`NEW_LIT(ID2SYM(id))` or a dynamic symbol node. Therefore Phase 9's direct-ID
handling of `NODE_UNDEF.u2` was incorrect. Phase 10 follows the child node.

## 2. OPT_N

`NEW_OPT_N(body)` stores the body in `u2`. `eval.c` executes it as a loop around
`rb_gets()`. The portable source equivalent is emitted as:

```ruby
while gets
  # body
end
```

This also works for `-p` ASTs because the parser appends the `print` call to the
body before wrapping it in `NODE_OPT_N`.

## 3. WHILE / UNTIL nd_state

Ruby 1.8 evaluator checks `nd_state` before the first condition evaluation.
`nd_state == 0` is the post-test form produced from:

```ruby
begin
  body
end while condition
```

`nd_state == 1` is used by ordinary `while/until` and also by modifier loops.
Because those two source forms collapse to the same shape, Phase 10 emits the
safe block form and does not invent modifier syntax.

## 4. CREF

`NEW_CREF(c,next)` is runtime lexical constant lookup metadata, not a normal
source expression. When it appears in a portable tree, the decompiler preserves
its known class/module value and does not fabricate a constant path from the
linked CREF chain.

## 5. DMETHOD / BMETHOD

These nodes are created by `Module#define_method`: `NODE_DMETHOD` wraps an
UnboundMethod-like value and `NODE_BMETHOD` wraps a Proc/block value. The method
name is supplied separately to `rb_add_method`, so it is not recoverable from
this node alone. Phase 10 emits visible markers:

```ruby
__rgloader_dmethod__(payload)
__rgloader_bmethod__(payload)
```

instead of pretending a source `def` can be reconstructed.

## 6. Cleanup policy

The cleanup pass is deliberately conservative. It normalizes whitespace and the
writer prefers `elsif` / an unambiguous `unless`, but it does not rewrite calls,
operator trees, or arbitrary IF nodes into modifier syntax when the AST cannot
prove the original form.

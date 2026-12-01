# builder

Use this package when a type of yours should be constructible from a declarative block of elements, including move-only elements, without writing a result builder for it. Start from `Buildable`: a conformer supplies `init()` and `add(_:)` and gets an initializer that takes a `Builder<Component>` block. Use `Builder<Component>` directly as the attribute on your own initializer only when you want the collected elements as a buffer rather than fed one by one into a value. When the collection you are filling already ships its own nested result builder, use that one instead.

## Laws

- Elements come out in the order they are written, including elements from nested `if` blocks and every element of a Sequence expression, which contributes all its elements in sequence order.
- A bare `if` contributes only when its condition holds; `if`/`else` contributes only the taken branch.
- An empty block builds an empty buffer; through `Buildable` it yields the value of `init()` unchanged.
- `Buildable` starts from `init()`, runs the block, then passes every built element to `add(_:)` exactly once, in order. What an element does to the value is decided by `add(_:)` alone: a conformer that deduplicates in `add(_:)` deduplicates during the build.

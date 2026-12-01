# Dyokto style

How code in Dyokto is written. Most of the rules are taken from TigerBeetle's [TIGER_STYLE](https://github.com/tigerbeetle/tigerbeetle/blob/main/docs/TIGER_STYLE.md) and narrowed to what fits authorization software in three languages. The goal is the same as theirs: in order, safety, performance, then developer experience.

## Safety

1. **Assert.** Check arguments, return values, and invariants at function boundaries. Aim for at least two assertions per function on decision paths.
2. **Assert both sides.** Check a property where it is produced and again where it is consumed (before signing and after verifying, before encoding and after decoding).
3. **Split compound assertions.** `assert(a); assert(b);`, not `assert(a and b)`. An implication is `if (a) assert(b)`.
4. **Assert what must not happen**, not only what should. A deny path asserts that nothing was granted.
5. **Bound everything.** Every loop, queue, buffer, chain length, header count, and nesting depth has a fixed maximum, named as a constant and enforced on input. No recursion on untrusted input.
6. **Explicitly sized integers.** `u32` (Zig, Rust) or `uint32` (Go) over `usize` / `int` when the value crosses a boundary or goes on the wire.
7. **Handle every error.** Test the error paths, not just the happy path. An error that cannot be handled is an assertion failure, not a silent default.
8. **Fail closed.** Unknown, unparseable, or unverifiable means deny.

## Memory

| Language | Rule |
| --- | --- |
| Zig | Allocate at startup. Request work uses an arena reset after each request. No allocation after initialization on the request path. |
| Rust | Size buffers at startup (`with_capacity`) and reuse them. Parsers borrow (`&[u8]`, `&str`) instead of copying. A new allocation on a request path needs a benchmark. |
| Go | Bounded pools and preallocated slices on request paths. `go test -bench . -benchmem` reports `0 allocs/op` for the decision path, or the PR says why not. |

## Shape

1. **70 lines per function**, hard limit.
2. **Push `if`s up and `for`s down.** Branch in the parent; keep leaf functions pure and straight-line.
3. **Split compound conditions** into nested `if`s, and state invariants positively (`index < count`, not `!(index >= count)`).
4. **Every `if` asks about its `else`.** If the other branch cannot happen, assert it.
5. **100 columns**, hard limit.

## Naming

1. **No abbreviations** except those of the spec being implemented (`jwk`, `svid`, `pdp`).
2. **Units and qualifiers last**, most significant first: `latency_ms_max`, `chain_length_max`.
3. **Pairs have the same length** so they line up: `source` / `target`, `request` / `response`.
4. **Helpers carry their caller's name** as a prefix: `verify_chain_link` is called by `verify_chain`.
5. **Callbacks go last** in the argument list.
6. **Long flags** in scripts and docs: `--force`, not `-f`.

## Dependencies

Only the toolchain, where possible. Scripts are written in the project's language, not in a separate one. Each dependency that remains is listed in the repository with why the standard library was not enough.

## Comments

Comments are full sentences and say why, not what. Every wire format, claim, and error code cites the section of the spec it implements. A pull request description does not replace a commit message.

# Core types proposal

This is a design proposal for review. The selected baseline is static, strict, fully explicit typing. The types and syntax below remain open for approval and have no implementation yet.

## Basic types

| Type | Proposed meaning | Examples |
| --- | --- | --- |
| `Int` | Signed 64-bit integer with checked arithmetic | `0`, `42`, `-7` |
| `Bool` | Exactly two values | `true`, `false` |
| `Float` | IEEE 754 binary64 floating-point value | `0.0`, `3.14` |
| `String` | Immutable Unicode text, stored as UTF-8 | `""`, `"hello"` |
| `Unit` | A single value for operations with no useful result | `unit` |

A separate `Char` type can wait until character literals and text operations have a concrete use. If added, a Unicode scalar value is the proposed meaning.

## Numeric behavior

- Integer literals have type `Int` when within range. Reject out-of-range literals during checking.
- Integer overflow is an error. Diagnose constant overflow when detectable and report a runtime failure for overflow during execution.
- Integer division truncates toward zero. Division by zero and the minimum signed integer divided by negative one fail.
- Float arithmetic follows binary64 behavior, including infinities and NaN. Exact comparison and floating-point exception rules still need a specification.
- Do not implicitly convert between `Int` and `Float`. Introduce explicit conversions with defined failure and rounding behavior when needed.

## Lists

`(List T)` denotes a homogeneous, immutable, singly linked list of values of type `T`. An empty list carries its element type. Lists may be nested.

Candidate literal syntax supplies the element type explicitly.

```lisp
(let [numbers (List Int)] (list Int 1 2 3))
(let [empty (List Bool)] (list Bool))
(let [groups (List (List Int))]
  (list (List Int) (list Int 1 2) (list Int 3)))
```

A mixed list such as `(list Int 1 true)` is rejected. `(List Int)` and `(List Bool)` are distinct types.

Candidate operations include constructing an empty list, prepending an element, and inspecting the empty and nonempty cases. Pattern syntax and the exact operation names remain open. Prepending and accessing the first element can be constant time. Indexed access requires traversal.

The built-in `List` type constructor can be supported without user-defined generic functions. Memory management and the C representation remain undecided.

## Other compound types

| Type | Proposed role | Scope |
| --- | --- | --- |
| `(Pair A B)` | Two values with independently specified types | Candidate |
| `(Option T)` | A present value or absence | Candidate |
| `(Result T E)` | Success or an error value | Candidate |
| Records | Named fields with declared types | Candidate |
| Enums | Alternatives with declared payloads | Candidate |
| Function types | Parameter and result types for callable values | Candidate |
| Vectors and maps | Indexed sequences and key/value collections | Deferred until needed |

These type spellings are illustrative. User-defined generics, function type syntax, construction, pattern matching, and runtime representation need separate decisions.

## Decisions for review

1. Use signed 64-bit checked integers as the default `Int`.
2. Use binary64 for `Float` with explicit numeric conversions.
3. Include `Bool`, immutable `String`, and `Unit` in the initial set.
4. Use homogeneous immutable linked lists for `List`, with explicit element types at construction.
5. Decide whether `Pair`, `Option`, and `Result` belong in the first implementation.

# Core types

The initial type set has been selected. Types remain static, strict, and fully explicit. No compiler implementation exists for these types yet.

## Selected types

| Type | Role | Details still open |
| --- | --- | --- |
| `Int` | Integer | Width, signedness, overflow and division behavior |
| `Float` | Floating-point number | Width, rounding and exceptional values |
| `Bool` | Boolean | Literal spelling is proposed as `true` and `false` |
| `String` | Text | Encoding, representation and indexing |
| `Char` | Character | Whether a character is a Unicode scalar value, and literal syntax |
| `(Vector T)` | Indexed sequence of elements of type `T` | Indexing syntax, bounds behavior and representation |

## Numeric and text proposals

- Provide distinct integer types for checked and non-checking overflow behavior. Type names and widths remain open. Wrapping arithmetic is the recommended definition for the non-checking type. Consider 64-bit widths and binary64 floating point.
- Require explicit conversions between integer and floating-point values. Conversion and exceptional-value behavior need specification.
- Consider UTF-8 for strings and Unicode scalar values for characters. Specify how text operations handle byte offsets and character boundaries.

## Vectors

The user selected indexed arrays for the initial collection type. A vector has a declared element type, and all elements must match it. Empty vectors also have an explicit element type.

The following syntax is illustrative and remains open for review.

```lisp
(let [numbers (Vector Int)] (vector Int 10 20 30))
(let [flags (Vector Bool)] (vector Bool true false))
(let [empty (Vector Int)] (vector Int))
(let [rows (Vector (Vector Int))]
  (vector (Vector Int) (vector Int 1 2) (vector Int 3 4)))
```

A vector containing both `Int` and `Bool` values is rejected when its element type is `Int`. A built-in parameterized vector type can be supported without committing to user-defined generic functions.

Vectors have fixed length after creation. Their length may be chosen at runtime.

Vectors are immutable. An update returns a new vector of the same length, leaving the original unchanged. This rule also applies to nested vectors. Bindings are immutable in the initial language. The exact update syntax remains open.

```lisp
(let [original (Vector Int)] (vector Int 10 20 30))
(let [changed (Vector Int)] (updated original 1 99))
;; Intended behavior
;; original remains [10, 20, 30]
;; changed contains [10, 99, 30]
```

Vector indexing is zero-based and bounds-checked. For a vector of length `n`, a valid index satisfies `0 <= i < n`. Empty vectors have no valid indices. The rule applies to reads and functional updates.

A runtime bounds failure aborts the running process. The compiler can report provably invalid constant indices during checking. The diagnostic format remains open.

An initial contiguous implementation could share storage on reads and copy the element buffer on update. This gives constant-time indexing and linear-time updates. Construction can initialize fresh storage internally before exposing the vector. Memory management and the C representation remain open.

## Outside the initial selection

Structs, enums, generic types, options, results and tuples are desired. Sized signed and unsigned integers and refinement types are also desired. Their exact rules and implementation order remain open. Linked lists and maps have not been selected. See [feature selections](FEATURE-SELECTION.md).

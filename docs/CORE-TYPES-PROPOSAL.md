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
| `(Vector T)` | Indexed sequence of elements of type `T` | Length changes, mutation, bounds behavior and representation |

## Numeric and text proposals

- Consider signed 64-bit integers with checked overflow and binary64 floating point.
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

Consider zero-based indexing and checked bounds. Decide whether vectors have fixed length or can grow, whether element updates mutate or produce a new vector, and how out-of-bounds access is reported. A growable vector and a fixed-size array have different length guarantees. Memory management and the C representation remain open.

## Outside the initial selection

`Unit`, linked lists, pairs, options, results, and maps are outside the selected initial set. They can be reconsidered later. Records, enums, function types and user-defined generics remain separate design decisions.

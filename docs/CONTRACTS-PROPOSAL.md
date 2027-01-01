# Function contracts proposal

The initial language should provide an `assumes` clause for conditions on function arguments. The spelling is requested. The syntax and enforcement rules below are proposals for review.

## Example

```lisp
(fn nth [[xs (Vector Int)] [i Int] -> Int]
  (assumes (and (<= 0 i) (< i (length xs))))
  (get xs i))
```

The proposed clause is a precondition on a call to `nth`. The expression must have type `Bool` and can refer to the function's parameters. In this example, the index must be within the vector's bounds.

## Compile-time and runtime checks

A vector's length is fixed after creation, but it can be determined at runtime. The type `(Vector Int)` alone does not encode its length.

```lisp
(nth (vector Int 10 20 30) 2)  ;; known valid
(nth (vector Int 10 20 30) 3)  ;; known invalid
```

The proposed checker rejects a call when it can establish that the precondition is false using simple constant evaluation. It can omit a runtime precondition check when it establishes that the condition is true. When the outcome is unknown, the proposed default is to check the condition at function entry and report a clear failure if it is false. A failed runtime precondition aborts the running process. A condition proven false during compilation should produce a compilation error. The precise clause syntax and extent of compile-time evaluation remain open.

Initial checks can be limited to literals, comparisons, Boolean operations and known vector lengths. Full theorem proving, dependent types and general type inference are outside the initial scope.

## Related keywords

Blood uses `requires` for preconditions and `ensures` for postconditions. These distinguish entry conditions from result conditions. Compile-time versus runtime enforcement is a separate design question. The proposed Typed Lisp `assumes` clause is a precondition.

## Relationship to bounds checks

Vector reads and updates remain bounds-checked under DEC-012. An `assumes` clause must not make an unchecked access safe merely by asserting that an index is valid. A check may be eliminated only when its condition is established or enforced on every path reaching the access.

## Open decisions

- Final clause syntax and whether to support multiple clauses.
- Which expressions are permitted, and how to ensure checks do not introduce side effects.
- The extent of compile-time evaluation and the diagnostic for a failed precondition.
- How to format the diagnostic before aborting the process.

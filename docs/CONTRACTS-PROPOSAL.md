# Function contracts proposal

Function preconditions and postconditions are desired. The user now favors `requires` and `ensures`. Whether `requires` replaces the earlier `assumes` spelling remains open. Syntax and enforcement details are proposals.

## Example

```lisp
(fn nth [[xs (Vector Int)] [i Int] -> Int]
  (requires (and (<= 0 i) (< i (length xs))))
  (get xs i))
```

The proposed `requires` clause is a precondition on a call to `nth`. The expression must have type `Bool` and can refer to the function's parameters. In this example, the index must be within the vector's bounds.

## Compile-time and runtime checks

A vector's length is fixed after creation, but it can be determined at runtime. The type `(Vector Int)` alone does not encode its length.

```lisp
(nth (vector Int 10 20 30) 2)  ;; known valid
(nth (vector Int 10 20 30) 3)  ;; known invalid
```

The proposed checker rejects a call when it can establish that the precondition is false using simple constant evaluation. It can omit a runtime precondition check when it establishes that the condition is true. When the outcome is unknown, the proposed default is to check the condition at function entry and report a clear failure if it is false. A failed runtime precondition aborts the running process. A condition proven false during compilation should produce a compilation error. The precise clause syntax and extent of compile-time evaluation remain open.

Initial checks can be limited to literals, comparisons, Boolean operations and known vector lengths. Full theorem proving, dependent types and general type inference have no selected design. Refinements are desired, and the policy for unprovable conditions remains open.

## Related keywords

Blood uses `requires` for preconditions and `ensures` for postconditions. These distinguish entry conditions from result conditions. Compile-time versus runtime enforcement is a separate design question. The earlier `assumes` proposal was a precondition; `requires` is now preferred for discussion.

## Relationship to bounds checks

Vector reads and updates remain bounds-checked under DEC-012. A `requires` clause must not make an unchecked access safe merely by asserting that an index is valid. A check may be eliminated only when its condition is established or enforced on every path reaching the access.

## Open decisions

- Final clause syntax and whether to support multiple clauses.
- Which expressions are permitted, and how to ensure checks do not introduce side effects.
- The extent of compile-time evaluation and the diagnostic for a failed precondition.
- How to format the diagnostic before aborting the process.

## Compile-time and runtime policy

The user wants both compile-time and runtime forms where applicable, with a way to avoid runtime check costs. The following policies describe the selected direction and remaining candidates. Spellings remain open.

| Policy | Behavior |
| --- | --- |
| Checked | Reject known-false conditions during compilation. Check unknown conditions at runtime. |
| Static only | Require the compiler to establish the condition. Reject when it cannot. No runtime contract check is emitted. |
| Runtime checks disabled | Preserve compile-time checks, but omit unproved runtime contract checks. This is an explicit trust choice and does not establish the condition. |

The checked policy is the recommended default. Unchecked mode is now selected in principle. It may omit runtime contract checks even when the compiler cannot prove the condition. The programmer accepts that the condition is unverified. Whether to offer a static-only mode and whether selection is per clause, function or build remain open. An unchecked contract cannot justify removing a memory-safety check or treating an unvalidated value as a valid refinement.

Possible spellings are `static-requires` and `static-ensures` for mandatory compile-time proof, and `requires` and `ensures` for checks that may run at runtime. A single syntax with an explicit policy is another option. No spelling is finalized.

Refined values need a separate construction rule. A checked conversion can validate an unknown input at runtime. A static-only conversion rejects inputs that cannot be established at compilation. Disabling runtime contracts alone must not silently create an invalid refined value. Runtime contract failure aborts the process under the selected failure policy.

## Candidate clause syntax

Use the ordinary clause for checked behavior and a visible prefix for other policies.

```lisp
(fn identity-nonnegative [[x Int] -> Int]
  (requires (>= x 0))
  (ensures (>= result 0))
  x)

(fn static-identity [[x Int] -> Int]
  (static-requires (>= x 0))
  (static-ensures (>= result 0))
  x)

(fn trusted-identity [[x Int] -> Int]
  (unchecked-requires (>= x 0))
  (unchecked-ensures (>= result 0))
  x)
```

Ordinary clauses check known conditions at compilation and check unresolved conditions at runtime. Static clauses require proof and reject a program when the required condition cannot be established. Static preconditions are obligations at call sites. Static postconditions must hold on every normal return path.

Unchecked clauses opt out of runtime checks without requiring proof. The proposed rule still rejects conditions known to be false during compilation. An unchecked clause does not establish a fact for memory-safety checks or construct a valid refined value. Exact spelling and whether policy can also be selected at function or build level remain open.

The name `result` in a postcondition is a proposed binding for the returned value. All clause examples remain provisional.

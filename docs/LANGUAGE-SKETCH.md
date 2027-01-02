# Language sketch

This sketch records the current direction and candidate syntax. Examples are not accepted grammar and cannot be compiled by the current V stub.

## Surface direction

Use parenthesized S-expressions and readable forms such as `fn`, `let`, `struct`, `enum`, and `match`. Bracketed name/type pairs are the current syntax proposal. The role of brackets in runtime collections remains open.

```lisp
(fn add [[a Int] [b Int] -> Int]
  (+ a b))

(let [answer Int] (add 20 22))
(let [active Bool] true)
```

Here the signature groups parameters and the result type. An arrow after the parameter group remains another candidate. Neither spelling is final.

## Type-system direction

The initial baseline is static, strict, and fully explicit typing. The proposed declarations show parameter types, result types, and binding types written out. The precise rules for annotations and expression checking still need a specification.

The initial types are `Int`, `Float`, `Bool`, `String`, `Char`, and fixed-length indexed `Vector`. Vectors and bindings are immutable. Vector updates produce a new vector of the same length. Indexing is zero-based and bounds-checked. Update syntax and the bounds diagnostic format remain open. The [core types design](CORE-TYPES-PROPOSAL.md) records the selection and open semantic and syntax questions. Structs, enums, exhaustive matching, `Option`, `Result`, and generic types are desired. Their implementation order remains open. Explicit type parameters are the starting proposal.

```lisp
(fn identity [T] [[x T] -> T]
  x)
```

The syntax and call-site rules for generics remain open. Refinements, traits, ownership, linear types and service requirements are desired or under consideration. Their initial scope remains open. See [feature selections](FEATURE-SELECTION.md).

## Function preconditions

Preconditions and postconditions are desired. `requires` and `ensures` are preferred names for discussion. The [contracts proposal](CONTRACTS-PROPOSAL.md) describes candidate syntax and checking behavior.

## Macro timing candidate

One candidate is to expand syntactic macros before type checking, then type
check the expanded program. This gives the checker one core language to
validate and is likely simpler for an initial compiler. Source locations must
survive expansion so errors can point back to user code. Typed macros are
substantially more complex and should be considered only after the core type
system is stable.

No macro system or macro phase is decided yet.

## Unresolved syntax and semantics

- What counts as a call, special form, and value expression?
- Which syntax should represent vector literals, indexing, and functional updates?
- Are function parameter lists bracketed, parenthesized, or both?
- Which declarations require annotations in the fully explicit core?
- How should `requires` and `ensures` be enforced when their values are unknown at compile time?
- What syntax should functional vector updates use, and how should bounds errors be reported? Zero-based bounds-checked indexing is decided.
- What numeric widths, overflow rules, and floating-point behavior exist?
- How are strings represented, escaped, concatenated, and formatted?
- How do modules and imports work?
- What runtime and memory-management behavior is observable?
- What compile-time boundary and hygiene guarantees do macros have?

Use [OPEN-QUESTIONS.md](OPEN-QUESTIONS.md) to work through these in small,
guided decisions rather than treating this draft as a specification.


## Compile-time-only functions

The `comp` keyword marks a function whose arguments must all be available during compilation. The compiler evaluates calls and reports an error when an argument is only available at runtime. A result can be used as a constant in runtime code when its type has a runtime representation.

The candidate declaration syntax uses `comp` in place of `fn`.

```lisp
(comp square [[x Int] -> Int]
  (* x x))

(let [nine Int] (square 3))  ;; evaluated during compilation

(fn invalid [[x Int] -> Int]
  (square x))  ;; error when x is available only at runtime
```

Calls may be nested when every argument is available at compile time. A compile-time-only function has no runtime entry point in this proposal. Availability follows language rules rather than optional optimizer constant folding.

The exact grammar, which ordinary functions can be evaluated, permitted effects, recursion and evaluation budgets, and diagnostics remain open. A conservative starting proposal is deterministic operations with a limit on evaluation work. An evaluation failure is a compilation error.

## Staged resources

An explicit build-time evaluation form could process authorized file or HTTP responses during compilation. The candidate `comptime` expression and phase-specific `needs` providers are described in [staged resources](STAGED-RESOURCES-PROPOSAL.md). Runtime calls remain runtime operations unless explicitly staged.

Resource snapshots could be cached indefinitely by default, with an optional TTL declared on a resource. Expiry is checked when a build needs the resource. See [resource caching](RESOURCE-CACHING-PROPOSAL.md) for candidate syntax and behavior.

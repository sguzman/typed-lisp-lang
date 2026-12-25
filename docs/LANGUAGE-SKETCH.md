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

The initial types are `Int`, `Float`, `Bool`, `String`, `Char`, and fixed-length indexed `Vector`. Vectors and bindings are immutable. Vector updates produce a new vector of the same length. Indexing is zero-based and bounds-checked. Update syntax and bounds-error behavior remain open. The [core types design](CORE-TYPES-PROPOSAL.md) records the selection and open semantic and syntax questions. Product types, sum types, exhaustive matching, `Option`, and `Result` remain candidates. Generic types are of interest, with their initial scope still undecided. If generics are included, explicit type parameters are the starting proposal.

```lisp
(fn identity [T] [[x T] -> T]
  x)
```

The syntax and call-site rules for generics remain open. Type inference, typeclasses, higher-rank types, dependent types, refinements, effects, and ownership or linear types are outside the initial design scope. Revisit them only after the core is established.

## Function preconditions

An `assumes` clause is desired for conditions on function arguments. The [contracts proposal](CONTRACTS-PROPOSAL.md) describes candidate syntax and compile-time and runtime checks. Enforcement details remain open.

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
- How should `assumes` conditions be enforced when their values are unknown at compile time?
- What syntax should functional vector updates use, and how should bounds errors be reported? Zero-based bounds-checked indexing is decided.
- What numeric widths, overflow rules, and floating-point behavior exist?
- How are strings represented, escaped, concatenated, and formatted?
- How do modules and imports work?
- What runtime and memory-management behavior is observable?
- What compile-time boundary and hygiene guarantees do macros have?

Use [OPEN-QUESTIONS.md](OPEN-QUESTIONS.md) to work through these in small,
guided decisions rather than treating this draft as a specification.


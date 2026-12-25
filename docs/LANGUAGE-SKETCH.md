# Language sketch

This document preserves the initial design conversation as a set of
illustrative candidates. The examples are **not accepted grammar** and cannot
be compiled by the current V stub.

## Surface direction

The language is intended to keep parenthesized S-expressions while using
readable names such as `fn`, `let`, `struct`, `enum`, and `match` instead of
older Lisp conventions. The colon form `name: Type` is a candidate for type
annotations. Parentheses are the current syntax direction; the exact roles of
`[]`, `{}`, quoting, and literals remain undecided.

Illustrative sketch:

```lisp
;; Candidate algebraic data type syntax
(enum Option [T]
  (Some T)
  (None))

;; Candidate product type syntax
(struct User
  [id: Int
   name: String
   email: (Option String)])

;; Candidate typed function and pattern matching syntax
(fn greet [user: User] -> String
  (match user.email
    [(Some addr) (fmt "Hi {}, sent to {}" user.name addr)]
    [(None)      (fmt "Hi {}" user.name)]))

;; Candidate immutable local binding
(let msg (greet (User 1 "Ada" (None))))
```

This sketch is useful for discussing shape and readability only. It leaves
questions about constructor syntax, record field access, type application,
function calls, formatting, and expression return values unanswered.

## Candidate type-system capabilities

- Statically check function arguments, local bindings, and results.
- Provide algebraic data types, including product and sum types.
- Support generic type parameters.
- Check `match` expressions for missing cases.
- Prefer explicit `Option` and `Result` types over implicit null values.

These are design targets to investigate, not implemented features. The
inference strategy (Hindley–Milner, bidirectional checking, or a carefully
scoped combination) has not been selected. Higher-rank types, traits or
typeclasses, refinement types, effects, and ownership or linear types are
future research topics rather than v1 requirements.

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
- Are lists, vectors, maps, and records all needed in the first language
  version, and which delimiters should represent them?
- Are function parameter lists bracketed, parenthesized, or both?
- How much type inference is desired, and which annotations are required?
- Are bindings immutable by default? What explicit form introduces mutation?
- What numeric widths, overflow rules, and floating-point behavior exist?
- How are strings represented, escaped, concatenated, and formatted?
- How do modules and imports work?
- What runtime and memory-management behavior is observable?
- What compile-time boundary and hygiene guarantees do macros have?

Use [OPEN-QUESTIONS.md](OPEN-QUESTIONS.md) to work through these in small,
guided decisions rather than treating this draft as a specification.

## Explicit typing and bracketed bindings

The current direction is explicit, strict static typing for the first version, with room to evolve. The annotation rules and syntax below remain candidates for review.

```lisp
(fn add [[a Int] [b Int]] -> Int
  (+ a b))

(let [answer Int] (add 20 22))

(fn identity [T] [[x T]] -> T
  x)
```

A typed binding pairs a name with its type. The outer brackets group value parameters, and the arrow introduces the result type. In the generic example, `[T]` introduces a type parameter in the signature. These examples are not accepted grammar. Whether local bindings always require annotations and whether calls require explicit type arguments remain open.

An alternative result spelling is `(fn add [[a Int] [b Int]] Int (+ a b))`. The arrow makes the result easier to identify when signatures grow. Compare both forms before fixing the grammar.

For an initial generic design, consider first-order type parameters and a small set of generic data types and functions. Checking generic definitions once and specializing at use sites is one possible C-backend strategy. Specialization can increase compilation time and output size as distinct instantiations grow. Measure those costs on representative programs before choosing a backend strategy. Runtime representation and separate compilation remain open.

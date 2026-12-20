# Vision

## One-sentence direction

Build a language with Lisp's regular, parenthesized syntax and a carefully
designed static type system, using a small compiler written in V and initially
emitting C for native compilation.

## Goals

1. Keep the syntax structurally regular and easy to read, parse, transform,
   and extend.
2. Make types a central part of the language rather than optional comments.
3. Give programs useful compile-time feedback, including precise source
   locations and clear type errors.
4. Keep the compiler pipeline modular so that the surface language, typed
   intermediate representation, and output backend can evolve independently.
5. Start with a practical route to executable programs by generating C and
   delegating machine-code compilation to an installed C compiler.
6. Keep implementation and development dependencies reproducible with Nix.

## Current commitments

- **Implementation language: V.** This is the language used to build the
  compiler, not the language being designed.
- **Initial backend: C.** The working plan is to emit C, compile it, and run
  the resulting executable. A later backend may replace or supplement C.
- **Development environment: Nix flake.** The flake pins the toolchain and
  reuses the existing V RSCode profile.

These choices constrain the bootstrap, not every future version of the
language.

## Design principles

- Prefer a small, coherent core over a long list of fashionable features.
- Keep syntax, typing rules, runtime behavior, and backend representation
  distinct in the documentation and compiler.
- Choose memory and mutation semantics deliberately before they leak into the
  language surface or generated C.
- Treat macros as a compile-time language feature with explicit phase and
  hygiene rules; do not assume ordinary Lisp macro behavior automatically
  works with static typing.
- Make source spans and error reporting part of the front-end design from the
  beginning.
- Preserve room for a later backend without promising that every feature will
  map identically to C.

## Out of scope for the bootstrap

The first bootstrap does not try to settle syntax, implement a REPL, create a
package manager, choose a garbage collector, or prove type soundness. It only
establishes the project structure, V entry point, Nix shell, reusable editor
profile, and written design record.

## Name

“Typed Lisp” is a working description taken from the repository. A public
language name has not been chosen.

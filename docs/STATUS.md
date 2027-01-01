# Project status

**Checkpoint date:** 2026-12-25

## Current phase

**Stage 0: repository bootstrap.** The repository started as an empty Git
checkout. This bootstrap adds the V module entry point, Nix environment, shared
editor-profile integration, and a documentation set.

## Implemented in the repository

- `src/main.v` prints a bootstrap message and states that the compiler stages
  do not exist yet.
- `v.mod` defines the V module.
- `flake.nix` reuses the pinned `v-basics` Fish development shell and exposes
  its RSCode V launcher.
- `.vscode/` provides run, check, vet, format, and debug task definitions.
- `docs/` records the proposed design, architecture, feature inventory,
  roadmap, decisions, and future questions.

## Scaffolded, not implemented

- `typed_lisp/` has module stubs for compiler coordination, source input,
  reading, type checking, a possible IR boundary, and C output. The stubs have
  no APIs or runtime behavior; see
  [CODE-ORGANIZATION.md](CODE-ORGANIZATION.md).

## Not implemented

- Source lexer, reader, or parser.
- Macro expander or language-level desugaring.
- Type checker or type inference.
- Typed intermediate representation.
- C code generator, runtime, or compile-and-run command.
- Language formatter, REPL, module system, or package manager.

The `reader`, `typecheck`, and `cgen` directories name intended work areas;
they do not mean those stages are implemented. The `ir` directory is only a
possible seam, not an accepted representation design.

## Design decisions still needed

The language name, full grammar, detailed type semantics,
pattern-matching rules, mutation and memory model, macro semantics, module
system, and CLI are all open. The initial C backend is selected as a working
plan; its runtime and C ABI are not designed.

## Verification record

No implementation checks or language tests have been run for this bootstrap
checkpoint. The README contains the commands for entering the environment,
running the stub, and launching the editor profile. Mark the related feature
rows **Verified** only after those commands are exercised and their results
recorded here.

## Design progress

Stage 1 has begun. Static, strict, fully explicit typing is the selected baseline. The initial types are `Int`, `Float`, `Bool`, `String`, `Char`, and fixed-length indexed `Vector`. See [core types](CORE-TYPES-PROPOSAL.md), DEC-010, DEC-011, and DEC-012. Vector indexing is zero-based and bounds-checked. Vectors have fixed length and are immutable. Updates produce a new vector. Initial bindings are immutable. Bracketed bindings, return-arrow placement, and generic signatures remain proposals. An `assumes` clause for function preconditions is requested. Its proposed enforcement is described in [contracts](CONTRACTS-PROPOSAL.md). Runtime precondition and bounds failures abort the running process. Integer types will distinguish overflow policies; names and widths remain open. No compiler implementation has been added by this design update.

## Next work

Specify `assumes` syntax and compile-time evaluation, integer type names and overflow semantics, numeric behavior, text and character semantics, vector update syntax, and bounds-error behavior. Settle literal and indexing syntax, then define the annotation and checking rules.

The [Blood feature comparison](BLOOD-FEATURE-COMPARISON.md) is a selection list. Its features have not been adopted as a group.

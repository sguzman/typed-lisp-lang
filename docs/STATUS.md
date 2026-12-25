# Project status

**Checkpoint date:** 2026-12-24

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

The language name, full grammar, type inference strategy, type constructors,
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

Stage 1 has begun. Static, strict, fully explicit typing is the selected baseline. Advanced type-system machinery is deferred. Bracketed bindings, return-arrow placement, and generic signatures remain proposals. A [core types proposal](CORE-TYPES-PROPOSAL.md) covers scalars and lists for review. No language implementation has been added by this design update.

## Next work

Review the core types proposal, specify annotation and checking rules, settle binding and return syntax, and decide whether simple explicit generics belong in the first version. Record accepted choices before implementing the reader and checker.

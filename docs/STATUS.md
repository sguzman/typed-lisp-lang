# Project status

**Checkpoint date:** 2026-12-19

## Current phase

**Stage 0: repository bootstrap.** The repository started as an empty Git
checkout. This bootstrap adds the V module entry point, Nix environment, shared
editor-profile integration, and a documentation set.

## Implemented in the repository

- `src/main.v` prints a bootstrap message and states that the compiler stages
  do not exist yet.
- `v.mod` defines the V module.
- `flake.nix` defines a pinned Nix development shell and exposes the RSCode V
  launcher from the pinned `v-basics` flake input.
- `.vscode/` provides run, check, vet, format, and debug task definitions.
- `docs/` records the proposed design, architecture, feature inventory,
  roadmap, decisions, and future questions.

## Not implemented

- Source lexer, reader, or parser.
- Macro expander or language-level desugaring.
- Type checker or type inference.
- Typed intermediate representation.
- C code generator, runtime, or compile-and-run command.
- Language formatter, REPL, module system, or package manager.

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

## Next work

Begin Stage 1 with a short guided design session. Start with user goals and
tradeoffs, then update this status and the decision log as choices are made.

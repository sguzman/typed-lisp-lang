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

Stage 1 has begun. Static, strict, fully explicit typing is the selected baseline. The initial types are `Int`, `Float`, `Bool`, `String`, `Char`, and fixed-length indexed `Vector`. See [core types](CORE-TYPES-PROPOSAL.md), DEC-010, DEC-011, and DEC-012. Vector indexing is zero-based and bounds-checked. Vectors have fixed length and are immutable. Updates produce a new vector. Initial bindings are immutable. Bracketed bindings and return-arrow placement remain proposals. Generic types are desired, with syntax open. Preconditions and postconditions are desired, with `requires` and `ensures` preferred for discussion. See [contracts](CONTRACTS-PROPOSAL.md). Explicit trait implementations are selected. Compile-time and runtime checks are desired where applicable, with an option to avoid runtime contract costs. An explicit unchecked mode may skip unproved runtime contracts. Its syntax and scope remain open. Runtime precondition and bounds failures abort the running process. Integer types will distinguish overflow policies; names and widths remain open. No compiler implementation has been added by this design update.

## Next work

Specify refinement and contract checking policies, including unchecked-mode scope and `requires`/`ensures` syntax. Choose integer widths and overflow types, then settle the first implementation subset and remaining syntax.

[Feature selections](FEATURE-SELECTION.md) records desired, tentative and deferred features from the [Blood comparison](BLOOD-FEATURE-COMPARISON.md). Their implementation order and first-release scope remain open.

Compile-time-only functions using `comp` are selected in principle under DEC-018. Their grammar and evaluation limits remain open. No compiler code has been added.

Staged resource evaluation is a design direction under DEC-019. The [proposal](STAGED-RESOURCES-PROPOSAL.md) covers build and runtime providers, dependencies, freshness, failures and open safety rules. No resource evaluator has been implemented.

Staged resource caching has a design direction under DEC-020. [The cache proposal](RESOURCE-CACHING-PROPOSAL.md) specifies indefinite reuse by default and optional TTLs. Cache keys, controls and storage remain to be specified. No cache implementation exists.

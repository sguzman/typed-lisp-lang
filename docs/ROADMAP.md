# Roadmap

The sequence is intentionally staged around decisions and evidence, not dates.
Each stage should leave a reviewable checkpoint before the next stage expands
the implementation.

## Stage 0 — Repository bootstrap

**Goal:** make the project easy to enter and keep the initial design record.

- V compiler stub and module manifest.
- Provisional V module layout with documentation-only stubs.
- Nix flake with a pinned V/C development shell.
- Reuse the existing V RSCode profile.
- Vision, design sketch, architecture, feature list, decisions, questions, and
  status documents.

**Exit condition:** a fresh project checkout has documented commands and the
bootstrap entry point is present. This stage is scaffolded; run the commands
listed in the README before marking the environment verified.

## Stage 1 — Guided language decisions

**Goal:** choose the smallest coherent v0.1 language surface.

- Pick the reader model, identifier and literal syntax, and core expression
  forms.
- Decide which types and functions can be written in the first spec.
- Decide the first type-checking and inference rules.
- Set the intended error and exit behavior for a first compiler CLI.
- Decide the minimum memory and runtime behavior needed for executable
  examples.

**Exit condition:** a versioned language sketch includes grammar examples,
typing rules, runtime boundaries, and explicit exclusions.

## Stage 2 — Reader and core syntax

**Goal:** turn source text into a location-aware syntax tree and a small core
language.

- Lexer and reader/parser with source spans.
- Structured syntax errors.
- A small set of core forms and lowering rules.
- Parser examples or fixtures with valid and invalid input.

**Exit condition:** the accepted v0.1 examples parse, and malformed examples
produce stable source-located diagnostics.

## Stage 3 — Types and typed IR

**Goal:** make the selected static type system executable and inspectable.

- Type environments and name resolution.
- Function signatures and local bindings.
- Chosen inference/checking strategy.
- Minimum product/sum types and pattern matching, if retained in v0.1.
- Typed IR with explicit operations and source provenance.

**Exit condition:** accepted well-typed programs are represented in the IR;
ill-typed programs are rejected with useful diagnostics.

## Stage 4 — C output and execution

**Goal:** compile a small typed program to a native executable through C.

- Specify C ABI and C compiler invocation.
- Select the minimal runtime and memory strategy required by v0.1.
- Emit C from typed IR and compile it.
- Define CLI behavior for building, reporting errors, and running output.

**Exit condition:** representative programs compile and run with behavior
matching the written language specification.

## Stage 5 — Modules, macros, and developer experience

**Goal:** expand the language only after the core pipeline has boundaries and
tests.

- Decide and implement module/import semantics.
- Revisit syntactic macros, hygiene, and expansion diagnostics.
- Add formatting and better errors.
- Consider REPL, package management, and additional backends individually.

**Exit condition:** each added feature has a design record, acceptance
examples, and a clear interaction with types and backends.

## Stage 6 — Stabilization

**Goal:** define what v1 compatibility means.

- Version the language spec and CLI.
- Document supported platforms and C compilers.
- Maintain end-to-end examples and regression coverage.
- Record known limits and any future backend experiments.

**Exit condition:** a user can install the compiler, understand the supported
language subset, and reproduce the documented examples.

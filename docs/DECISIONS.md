# Decision log

Record choices that shape implementation. “Decided” means the choice guides
the current plan; it does not prevent a later documented revision.

## DEC-001 — Implement the compiler in V

- **Status:** Decided
- **Decision:** Write the language implementation and compiler in V.
- **Reason:** This is the implementation language selected for this project.
- **Consequence:** The initial toolchain and editor setup must provide V, VLS,
  formatting, and native debugging.

## DEC-002 — Use C as the initial output backend

- **Status:** Decided
- **Decision:** The first execution route is to emit C, compile it, and run the
  resulting executable.
- **Reason:** It offers a direct path to native executables while allowing
  the project to postpone machine-code generation and register allocation.
- **Consequence:** The typed IR should not be defined as C syntax. Runtime
  layout, memory behavior, ABI, and compiler invocation remain open.
- **Revisit when:** the language's runtime requirements make C an awkward fit,
  or another backend better serves the project's goals.

## DEC-003 — Use a Nix flake for the development environment

- **Status:** Decided
- **Decision:** Pin project dependencies and expose a `nix develop` shell.
- **Reason:** Reproducible tools are part of the requested workflow.
- **Consequence:** The project reuses the pinned `v-basics` development shell,
  including its packaged Fish environment and shell startup behavior.
  Toolchain updates are reviewed through the flake inputs and lock file.

## DEC-004 — Reuse the existing V RSCode profile

- **Status:** Decided
- **Decision:** Expose the published `v-basics` RSCode profile as this
  project's `rscode-v` app, pinned to revision
  `b7609706b79ad2e15972c2402ab656aebbbd574f` in `flake.lock`.
- **Reason:** The V profile already packages the V compiler, VLS, extensions,
  and launcher for arbitrary V project directories.
- **Consequence:** Profile updates are controlled by the flake lock. The
  profile can be launched directly from GitHub for other V projects too.

## DEC-005 — Preserve a modular compiler pipeline

- **Status:** Proposed
- **Decision under consideration:** Separate reading, expansion, lowering,
  type checking, typed IR, and backends.
- **Reason:** This protects the language front end from changes to the initial
  C target and keeps source spans available for diagnostics.
- **Open point:** Choose concrete representations only as the first stage is
  implemented.

## DEC-006 — Start with explicit, strict static typing

- **Status:** Decided
- **Decision:** Use static, strict, fully explicit typing for the initial language.
- **Direction:** Require programmers to state types at declarations. Define the exact annotation and checking rules as the core grammar is specified.
- **Scope:** Defer type inference, typeclasses, higher-rank types, dependent types, and other advanced type-system machinery. Revisit them only if a concrete need arises.
- **Generics:** Interest in generic types remains open. If included in the initial core, use explicit type parameters and decide how callers supply type arguments. No specialization strategy has been selected.

## DEC-007 — Decide macro phase and hygiene after core typing

- **Status:** Proposed
- **Decision under consideration:** Evaluate syntactic expansion before type
  checking as the likely first macro model.
- **Reason:** It may let macros lower to a single checked core language.
- **Open point:** Define hygiene, provenance, compile-time evaluation, and
  whether macros belong in the first language version.

## DEC-008 — License the project under MIT

- **Status:** Decided
- **Decision:** Use the MIT License for the project.
- **Consequence:** The repository includes the license text and declares
  `MIT` in `v.mod`.

## DEC-009 — Typed binding and generic syntax candidates

- **Status:** Proposed
- **Proposal:** Use a bracketed name/type pair such as `[a Int]` or `[b Bool]` for typed bindings. A parameter list could contain pairs, as in `[[a Int] [b Int]]`.
- **Return type candidates:** Place the arrow inside the signature brackets as in `(fn add [[a Int] [b Int] -> Int] (+ a b))`, or after the parameter list as in `(fn add [[a Int] [b Int]] -> Int (+ a b))`.
- **Generic candidate:** An explicit type-parameter list before the value parameters, as in `(fn identity [T] [[x T] -> T] x)`. Generic types are desired for exploration; exact syntax and implementation are open.
- **Open point:** Review readability, disambiguation, generic argument passing, and compilation strategy before accepting these forms. Brackets here denote syntax groups and do not settle runtime collection syntax.

## DEC-010 — Select initial basic types and indexed vectors

- **Status:** Decided
- **Decision:** Start with `Int`, `Float`, `Bool`, `String`, `Char`, and `Vector`.
- **Collection direction:** Use indexed arrays as the initial collection. Linked lists are outside the initial selection.
- **Open point:** Numeric widths and behavior, character and string representation, and literal syntax still need specification. Vector semantics are recorded in DEC-011 and DEC-012. See [core types](CORE-TYPES-PROPOSAL.md).

## DEC-011 — Use fixed-length immutable vectors

- **Status:** Decided
- **Decision:** A vector has fixed length after creation and is immutable. Initial bindings are immutable. Vector updates return a new vector of the same length, leaving the original unchanged.
- **Open point:** Whether length is known at compile time, update syntax, indexing, bounds errors, and storage management remain open. See [core types](CORE-TYPES-PROPOSAL.md).

## DEC-012 — Use zero-based, bounds-checked vector indexing

- **Status:** Decided
- **Decision:** Vector indices start at zero. For length `n`, valid indices satisfy `0 <= i < n`. Reads and functional updates require bounds checks.
- **Failure behavior:** An invalid index at runtime aborts the running process. Indexing syntax and the diagnostic format remain open.

## DEC-013 — Add function argument conditions

- **Status:** Proposed
- **Direction:** Provide function preconditions and postconditions. `requires` and `ensures` are now preferred names for discussion; replacement of `assumes` remains open.
- **Proposed behavior:** Check Boolean preconditions at compile time when their truth is established by simple evaluation. Check at runtime when the outcome is unknown.
- **Failure behavior:** A failed runtime precondition aborts the running process. A proven false condition should be a compilation error.
- **Open point:** Final syntax, allowed expressions, diagnostic format, and the extent of compile-time evaluation remain open. See the [contracts proposal](CONTRACTS-PROPOSAL.md).

## DEC-014 — Distinguish integer overflow policies by type

- **Status:** Decided
- **Decision:** Provide different integer types for checked and non-checking overflow behavior.
- **Open point:** Choose names, widths, conversion rules, and exact non-checking semantics. Wrapping is recommended.

## DEC-015 — Expand the desired feature set

- **Status:** Design direction selected
- **Decision:** Explore sized signed and unsigned integers, refinements, preconditions and postconditions, structs, enums, exhaustive matching, generic types, traits, methods, options, results, tuples, derivation and compile-time evaluation.
- **Additional direction:** Typed failures, `defer`, explicit cloning, service requirements through `needs`, C interoperability, performance and developer tooling. WebAssembly is a later target.
- **Tentative:** Ownership and moves, trait matching rules, namespaces and visibility, error propagation and `provide`. Read-only views and linear resource types are desired. Exceptions are excluded.
- **Deferred:** Concurrency. Assume single-threaded execution initially.
- **Open point:** Select a coherent first implementation subset and specify each feature's rules. Earlier deferrals in DEC-006 are superseded for the features selected here. See [feature selections](FEATURE-SELECTION.md).

## DEC-016 — Use explicit trait implementations

- **Status:** Decided
- **Decision:** Types declare their trait implementations explicitly.
- **Open point:** Implementation syntax, overlap and coherence rules, and how derivation supplies implementations remain to be specified.

## DEC-017 — Support compile-time, runtime and unchecked contracts

- **Status:** Decided in principle
- **Decision:** Provide compile-time and runtime checking where applicable. Allow a way to avoid runtime contract-checking costs.
- **Unchecked mode:** An explicit opt-in may skip runtime contract checks even when the compiler cannot prove the condition. The programmer accepts that the contract is unverified.
- **Open point:** Choose syntax, scope and default policy. Define the interaction with memory safety and refinement validity. See [contracts](CONTRACTS-PROPOSAL.md).

## DEC-018 — Add compile-time-only functions

- **Status:** Decided in principle
- **Decision:** Add the `comp` keyword for functions whose calls require compile-time-available arguments. Evaluate calls during compilation.
- **Consequence:** A runtime-only argument is a compile error, even if the function would ignore it. Evaluated results may be used in runtime code when representable there.
- **Open point:** Final declaration grammar, evaluation limits, permitted operations and compile-time value representation remain open. See [language sketch](LANGUAGE-SKETCH.md).

## DEC-019 — Explore staged resource evaluation

- **Status:** Design direction selected
- **Decision:** Support explicitly choosing build-time or runtime evaluation for resource-dependent computations where their inputs and capabilities are available.
- **Proposal:** Evaluate authorized build-time operations, process their results and embed representable values in the target program. Runtime operations use runtime providers.
- **Open point:** Syntax, capability authorization, dependency tracking, freshness, failure handling and effect limits remain open. See [staged resources](STAGED-RESOURCES-PROPOSAL.md).

## DEC-020 — Cache staged resource snapshots

- **Status:** Design direction selected
- **Decision:** Reuse successful resource snapshots indefinitely by default. Allow a resource to specify a time-to-live after which a build must retrieve or revalidate it.
- **Consequence:** Derived artifacts depend on snapshot content. Expiry affects subsequent builds and does not change an existing executable.
- **Open point:** Syntax, cache identity, refresh controls, authorization and failure policies remain open. See [resource caching](RESOURCE-CACHING-PROPOSAL.md).

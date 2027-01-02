# Staged resources and effects

This proposal formalizes an opt-in way to execute resource operations during compilation and use their results in the compiled program. The direction is selected for exploration. Syntax and detailed semantics remain open. No compiler implementation exists yet.

## Motivation

A program may need information from a file, HTTP endpoint, database or other source only after that information becomes available. When a resource operation is explicitly authorized for the build, the compiler could perform it, process its result, and embed the resulting value. The executable then need not perform that operation at runtime.

The same computation may instead run at runtime when it depends on runtime input, current state, or an effect that belongs to execution. Resource access is not implicitly moved between phases.

## Candidate surface syntax

The following examples are schematic. Resource APIs and exact declaration syntax are not finalized.

```lisp
(fn highest-points [-> (Result Int FetchError)]
  (needs Http)
  (fetch-and-max-points))

(let [snapshot (Result Int FetchError)]
  (comptime (highest-points)))

(fn current-highest [-> (Result Int FetchError)]
  (needs Http)
  (highest-points))
```

`comptime` explicitly requests evaluation during the build. A build-authorized HTTP provider supplies `Http` for the first call. The second call uses a runtime provider. The first result is a snapshot, including a possible typed error; it can be inspected during compilation or embedded if its representation permits it. A program can handle an error explicitly or make a failed build-time operation fail the build.

For Hacker News, `fetch-top-stories` would fetch a defined set of stories and `highest-story-points` would compute the maximum score in that set. The API must define the set, empty-input behavior and failures. Scores can change between builds.

## Phases and capabilities

- A `comp` function is callable only with compile-time-available arguments and is evaluated during compilation under DEC-018.
- A `comptime` expression is a candidate way to evaluate an ordinary function at build time when its arguments and required resources are available there.
- A `needs` declaration lists required capabilities. A provider supplies the implementation for the current phase. Build and runtime providers can differ.
- A resource operation is legal only in a phase with the required capability explicitly authorized. Missing capabilities produce a diagnostic. A compile-time request never silently falls back to runtime.
- Compile-time values may cross into runtime code only through a defined representation. Resource handles, live connections and host paths with process-local meaning cannot be embedded as values.

## Evaluation model

Use the following notation as a proposed specification skeleton.

```text
Gamma; E |- e : T
BuildCaps authorize E
e evaluated in BuildCaps => v, dependencies
lift(T, v) is defined
------------------------------------------
Gamma; BuildCaps |- (comptime e) : T = lift(T, v)
```

The type checker checks the expression and required capabilities. The build evaluator executes authorized operations, records their inputs and results, and evaluates dependent computations in dependency order. A value is lifted into the target program only when it has a supported representation. Build evaluation happens on the build host, which may differ from the target platform.

The rule describes successful evaluation. An unhandled evaluation failure, missing provider, unsupported value or exhausted evaluation budget is a build error with a source location. A typed failure handled by the program can instead yield a valid value. Ordinary runtime calls retain runtime failure behavior.

## Dependencies and scheduling

The evaluator can postpone an operation until its input values are available. Dependent operations wait for their inputs. Independent operations need no specified relative order unless the program or provider establishes one. The initial design can evaluate sequentially.

Track resource dependencies so a build system can identify affected results. File contents can be hashed. Resource snapshots are retained indefinitely by default in the proposed design. A resource can declare a freshness duration. See [resource caching](RESOURCE-CACHING-PROPOSAL.md) for refresh and invalidation rules. A URL alone does not identify immutable content. Reproducible builds require fixed inputs or recorded snapshots.

Reading can still be nondeterministic. Clocks, random sources, environment variables, changing files and HTTP responses may produce different values on another build. Record relevant provenance without recording secrets. Avoid placing credentials or sensitive response content in artifacts or logs.

## Effects and safety

Read-only requests can still reveal information or consume external resources. Build capabilities should be explicitly granted, restricted to approved locations or services, and subject to time and size limits. Treat external data as data. Do not execute it as compiler code by default.

Automatically moving writes, notifications or other externally visible actions across phases changes program behavior. The initial proposal keeps them at runtime unless a build step explicitly requests such effects and their semantics are specified. A write followed by a read requires an ordering relationship and a provider that models the same state. A build-host file is not automatically a target-runtime file.

An explicit build-time write may be non-repeatable or irreversible. The behavior on retries, cache hits and repeated builds must be specified before supporting such operations. No guarantee of automatic replay is made here.

## Open decisions

- Final syntax for `comptime`, phase-specific providers and capability declarations.
- Which resource operations may be used at build time and how authorization is configured.
- Cache identity details, refresh tooling, offline builds and reproducibility defaults.
- Which types may be lifted, how values are serialized, and how diagnostics retain provenance.
- Whether explicit build-time writes belong in a later version.

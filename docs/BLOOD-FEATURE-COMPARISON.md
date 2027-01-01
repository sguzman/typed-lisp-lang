# Blood feature comparison

Source review for choosing features for Typed Lisp. These are candidates for discussion. No feature is adopted by appearing here. Blood is pre-alpha and its design can change.

Sources include the [Blood language guide](https://github.com/anomalyco/blood/blob/main/docs/guide/language.md), [ownership guide](https://github.com/anomalyco/blood/blob/main/docs/guide/ownership.md), [effects guide](https://github.com/anomalyco/blood/blob/main/docs/guide/effects.md), [performance guide](https://github.com/anomalyco/blood/blob/main/docs/guide/perf.md), [testing guide](https://github.com/anomalyco/blood/blob/main/docs/guide/testing.md), [concurrency guide](https://github.com/anomalyco/blood/blob/main/docs/guide/concurrency.md), and [repository](https://github.com/anomalyco/blood).

## Types and language

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B01 | Sized signed and unsigned integers and floats | Desired signed and unsigned widths; exact widths open |
| B02 | Checked arithmetic and per-function wrapping via `@overflow` | Distinct overflow policies desired |
| B03 | Refinement types with value predicates | Desired; compile-time enforcement wanted |
| B04 | Preconditions with `requires` | Desired preconditions; `requires` preferred for discussion |
| B05 | Postconditions with `ensures` | Desired postconditions |
| B06 | Structs and enums with payloads | Desired |
| B07 | Exhaustive pattern matching and guards | Desired exhaustive matching; guards open |
| B08 | Generic functions and types | Desired generic types; functions and syntax open |
| B09 | Traits and derived implementations | Desired; explicit implementation versus structural matching open |
| B10 | Methods and field access | Desired; syntax open |
| B11 | Closures and function values | Undecided |
| B12 | Tuples, Option and Result | Desired |
| B13 | Compile-time derivation with `@derive` | Desired; debug, copy, clone and possible JSON |
| B14 | Compile-time constant evaluation | Desired, including chained constant computations |
| B15 | Visibility and namespaces | Under consideration |
| B16 | Explicit numeric conversions | Conversion rules open |

## Memory and errors

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B17 | Ownership and moves | Tentative; evaluate complexity |
| B18 | Borrowed views with inferred origins | Read-only views desired |
| B19 | Linear types for resources | Linear types desired; scope open |
| B20 | Explicit cloning and shared ownership | Explicit cloning desired; sharing open |
| B21 | Typed failures with `fails` and `fail` | Desired typed failures |
| B22 | Error propagation, defaults and catch | Tentative propagation for typed failures; no exceptions |
| B23 | `defer` and `errdefer` cleanup | `defer` desired; `errdefer` open |
| B24 | Service requirements with `needs` | Desired service declarations |
| B25 | Replaceable service providers with `provide` | Under consideration |

## Concurrency and tools

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B26 | Scoped tasks and automatic joining | Deferred; single-threaded initially |
| B27 | Race, timeout and cancellation | Deferred |
| B28 | Channels, mutexes and atomics | Deferred |
| B29 | Built-in tests and assertions | Tooling desired; exact testing facilities open |
| B30 | Property testing, shrinking and replay | Under consideration |
| B31 | Finite model checking and simulation library | Under consideration |
| B32 | Incremental checking and test caching | Undecided |
| B33 | Native and WebAssembly targets | WebAssembly desired later |
| B34 | Profiling, benchmarks and allocation budgets | Desired |
| B35 | C interoperability | Desired |
| B36 | Package manager, formatter, linter and language server | Desired |

See [feature selections](FEATURE-SELECTION.md) for the user's choices and unresolved details. Blood uses different defaults in several areas, including mutable bindings and type argument inference.

# Blood feature comparison

Source review for choosing features for Typed Lisp. These are candidates for discussion. No feature is adopted by appearing here. Blood is pre-alpha and its design can change.

Sources include the [Blood language guide](https://github.com/anomalyco/blood/blob/main/docs/guide/language.md), [ownership guide](https://github.com/anomalyco/blood/blob/main/docs/guide/ownership.md), [effects guide](https://github.com/anomalyco/blood/blob/main/docs/guide/effects.md), [performance guide](https://github.com/anomalyco/blood/blob/main/docs/guide/perf.md), [testing guide](https://github.com/anomalyco/blood/blob/main/docs/guide/testing.md), [concurrency guide](https://github.com/anomalyco/blood/blob/main/docs/guide/concurrency.md), and [repository](https://github.com/anomalyco/blood).

## Types and language

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B01 | Sized signed and unsigned integers and floats | Widths and signedness open |
| B02 | Checked arithmetic and per-function wrapping via `@overflow` | Distinct overflow types selected; names and semantics open |
| B03 | Refinement types with value predicates | Not selected |
| B04 | Preconditions with `requires` | `assumes` requested; enforcement details open |
| B05 | Postconditions with `ensures` | Not selected |
| B06 | Structs and enums with payloads | Candidates |
| B07 | Exhaustive pattern matching and guards | Candidates |
| B08 | Generic functions and types | Undecided; explicit types required in initial design |
| B09 | Traits and derived implementations | Deferred |
| B10 | Methods and field access | Not specified |
| B11 | Closures and function values | Not specified |
| B12 | Tuples, Option and Result | Outside selected initial types |
| B13 | Compile-time derivation with `@derive` | Not selected |
| B14 | Compile-time constant evaluation | Limited evaluation proposed for checks |
| B15 | Visibility and namespaces | Not specified |
| B16 | Explicit numeric conversions | Proposed; rules open |

## Memory and errors

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B17 | Ownership and moves | Not selected |
| B18 | Borrowed views with inferred origins | Not selected |
| B19 | Linear types for resources | Deferred |
| B20 | Explicit cloning and shared ownership | Not selected |
| B21 | Typed failures with `fails` and `fail` | Not selected |
| B22 | Error propagation, defaults and catch | Not selected |
| B23 | `defer` and `errdefer` cleanup | Not selected |
| B24 | Service requirements with `needs` | Effects deferred |
| B25 | Replaceable service providers with `provide` | Not selected |

## Concurrency and tools

| ID | Blood feature | Typed Lisp status |
| --- | --- | --- |
| B26 | Scoped tasks and automatic joining | Not selected |
| B27 | Race, timeout and cancellation | Not selected |
| B28 | Channels, mutexes and atomics | Not selected |
| B29 | Built-in tests and assertions | Not selected |
| B30 | Property testing, shrinking and replay | Not selected |
| B31 | Finite model checking and simulation library | Not selected |
| B32 | Incremental checking and test caching | Not selected |
| B33 | Native and WebAssembly targets | C backend selected; WebAssembly not selected |
| B34 | Profiling, benchmarks and allocation budgets | Not selected |
| B35 | C interoperability | Not selected as a language feature |
| B36 | Package manager, formatter, linter and language server | Future tooling |

Select individual IDs before changing the language scope. Blood uses different defaults in several areas, including mutable bindings and type argument inference.

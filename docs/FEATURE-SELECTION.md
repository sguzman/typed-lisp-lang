# Feature selections

These are design directions for Typed Lisp. Selection means the feature is wanted, not that it is implemented or that every feature belongs in v0.1. The compiler remains a V bootstrap stub.

## Selected directions

- Sized signed and unsigned integers, with distinct checked and non-checking overflow policies. Widths, names, conversions and non-checking semantics still need specification.
- Refinement types for subsets of a base type, including ranges and predicates such as evenness. Compile-time and runtime checking are desired. The policy for values not provable at compile time and the ability to disable runtime checks remain open.
- Function preconditions and postconditions, with `requires` and `ensures` as the current preferred names. These describe entry and exit conditions. Either can be checked statically when provable or at runtime otherwise. Whether to replace the earlier `assumes` spelling is open.
- Structs, enums, exhaustive pattern matching, generic types, methods, options, results and tuples.
- Traits for shared operations with explicit implementations. Types declare which traits they implement.
- Derivation for operations such as debug display, copy, clone and possibly JSON serialization. Copy must respect the eventual ownership rules.
- Compile-time constant evaluation, including chains of computations. Evaluation limits, allowed operations and diagnostics remain open.
- Explicit cloning, typed failures, and `defer` for cleanup.
- `needs` to declare required services. The scope of the effect system remains open.
- Performance tooling, C interoperability and developer tools. WebAssembly is a later target.

## Under consideration

- Namespaces and visibility are being considered. A simple package-level public/private rule is a candidate.
- Ownership and moves are appealing but their complexity needs evaluation. Read-only borrowed views are desired; linear resource types are also desired. The interaction with immutable bindings needs design.
- Error propagation may be useful for typed failures. Exceptions are excluded from the desired design.
- `provide` for replacing services is a possibility.
- Verification tooling is of interest. Property tests, shrinking and finite model checking need explanation and selection.

## Deferred and open

Concurrency is deferred. Assume single-threaded execution for the initial design. Closures, incremental compilation and the syntax and coherence rules for trait implementations have not been selected. Choose the implementation order after specifying a coherent core.

## Examples for discussion

```lisp
;; Illustrative refinement syntax
(type SmallEven
  (refine Int (and (<= 1 self) (<= self 20) (even? self))))

;; Illustrative contracts
(fn half [[n SmallEven] -> Int]
  (requires (> n 0))
  (ensures (= (* result 2) n))
  (/ n 2))
```

The example syntax is provisional. Arithmetic in the postcondition must follow the selected overflow rules. See [the Blood comparison](BLOOD-FEATURE-COMPARISON.md) for the feature IDs.

## Checking policy under discussion

The user wants compile-time and runtime versions of applicable checks, with an option to avoid runtime checking costs. See [contracts](CONTRACTS-PROPOSAL.md) for proposed modes and the distinction between optional contracts and memory-safety checks. Explicit trait implementations are selected. Their syntax and coherence rules remain open.

Unchecked contracts are explicitly desired as an opt-in. The compiler need not prove a condition before omitting its runtime check in this mode. Violating an unchecked contract may produce incorrect behavior. The policy's spelling and scope remain open. Memory safety and construction of valid refined values need separate rules.

Compile-time-only functions are selected in principle under `comp`. All arguments must be available during compilation. See DEC-018 and the [language sketch](LANGUAGE-SKETCH.md) for candidate syntax.

Explicitly staged resource operations are desired. A build may evaluate authorized resources and embed processed results, while runtime calls use runtime resources. See DEC-019 and [staged resources](STAGED-RESOURCES-PROPOSAL.md) for the proposed rules and open questions.

# Feature registry

This is the cross-project inventory. “Proposed” means the feature is a
candidate, not an implementation commitment. Move an item to **In progress**
only when work starts; move it to **Verified** only when its acceptance
condition has been checked and the evidence is recorded.

“Scaffolded” means a location or documentation stub exists, but there is no
working feature behavior.

| ID | Feature | Status | Initial acceptance condition |
| --- | --- | --- | --- |
| BOOT-001 | V implementation entry point | Implemented | `v run src` prints the bootstrap message |
| BOOT-002 | Pinned Nix development environment | Implemented | `nix develop` opens the same Fish shell and tools as pinned `v-basics` |
| BOOT-003 | Reusable RSCode V profile | Implemented | `nix run .#rscode-v -- .` opens this workspace with the V profile |
| BOOT-004 | Provisional V module layout | Scaffolded | Module boundaries and import paths are documented; package files contain no language implementation |
| LANG-001 | S-expression based syntax | Decided | A written grammar covers the accepted core forms |
| LANG-002 | Readable modern form names | Proposed | Keyword and identifier conventions are specified |
| LANG-003 | Source locations on syntax nodes | Proposed | Parser retains spans and diagnostics identify source ranges |
| LANG-004 | Literal and collection syntax | Proposed | Literal forms and collection delimiters are specified and parsed |
| TYPE-001 | Static type checking | Decided | Well-typed examples pass and documented ill-typed examples fail |
| TYPE-002 | Explicit typing policy | Decided | Explicit typing policy selected; declaration and checking rules still need specification |
| TYPE-003 | Product types / records | Decided | Construction, field access, and type errors are specified |
| TYPE-004 | Sum types / ADTs | Decided | Constructors and representation rules are specified and checked |
| TYPE-005 | Generic types and functions | Proposed | Type parameter scope and application are specified and checked |
| TYPE-006 | Exhaustive pattern matching | Decided | Missing and redundant cases are diagnosed |
| TYPE-007 | Option and Result types | Decided | Error/absence behavior is specified without implicit null |
| TYPE-008 | Mutation and memory model | Proposed | Observable aliasing, mutation, and reclamation rules are documented |
| TYPE-009 | Basic scalar types | Decided | Literal types, arithmetic, text behavior, and errors are specified |
| TYPE-010 | Indexed vectors | Decided | Element typing, indexing, bounds, construction, and mutation rules are specified and checked |
| TYPE-011 | Function contracts | Proposed | `requires` and `ensures` checking rules and failure behavior are specified |
| TYPE-012 | Integer overflow policies | Decided | Distinct types for checked and non-checking arithmetic; names and semantics remain open |
| MACRO-001 | Syntactic macros | Proposed | Expansion phase, source mapping, and hygiene behavior are specified |
| MOD-001 | Modules and imports | Proposed | Module names, visibility, and compilation boundaries are specified |
| COMP-001 | Lexer and reader/parser | Proposed | Valid forms parse and malformed input gets span-based diagnostics |
| COMP-002 | Typed intermediate representation | Proposed | Checked programs lower to a documented, backend-neutral IR |
| COMP-003 | C backend | Decided | Supported core programs emit valid C and preserve documented semantics |
| COMP-004 | Compile-and-run CLI | Proposed | A source file can be compiled and its executable run end to end |
| COMP-005 | C runtime support | Proposed | Runtime values, memory behavior, and linking requirements are documented |
| TOOL-001 | Formatter and diagnostics UX | Proposed | Formatting and representative errors have stable, usable output |
| TOOL-002 | REPL | Idea | Product goal and semantics are decided before implementation |
| TOOL-003 | Package manager | Idea | Distribution and dependency needs justify a design |

## Status notes

- `BOOT-001` is implemented as a stub only; it does not implement language
  behavior.
- `BOOT-002` and `BOOT-003` are configuration work and still need a future
  execution check before they can be marked **Verified**.
- The S-expression direction, static typing, and initial C backend are recorded
  as current project decisions. Their detailed rules are still open.
- Most language features remain proposals. Do not infer that a Gemini example
  is part of the accepted grammar.

[Core types](CORE-TYPES-PROPOSAL.md) records the selected scalar types and indexed vectors. Fixed-length immutable vectors and functional updates are decided in DEC-011. Zero-based, bounds-checked indexing is decided in DEC-012. Runtime bounds failures abort the process. Update syntax, diagnostic format, and implementation remain open. DEC-006 records the fully explicit baseline. Additional desired and tentative features are recorded in [feature selections](FEATURE-SELECTION.md). Bracketed bindings and return-arrow placement remain proposals in LANGUAGE-SKETCH.md. Generic types are desired; syntax remains open. No type checking or generics have been implemented.

`DEC-018` selects compile-time-only functions with the `comp` keyword. The [language sketch](LANGUAGE-SKETCH.md) describes the candidate syntax. No compiler support exists yet.

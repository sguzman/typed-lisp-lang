# Open questions for guided design

These are a backlog for future conversations, not a questionnaire to answer
all at once. Work through one design area at a time, capture the tradeoffs and
examples, and update the decision log when the user chooses a direction.

## 1. What should the language feel like?

- Is the main goal to make Lisp syntax more approachable, explore type theory,
  build a practical compiled language, or combine these in a particular
  priority order?
- Which languages should it feel familiar to, and which syntax or behavior
  should it avoid?
- Is uniform prefix syntax more important than readable infix operators and
  conventional declaration syntax?

## 2. How should programs look?

- Should `(...)` represent both function calls and special forms?
- Which delimiters should be used for lists, vectors, maps, parameters, and
  records?
- Are type annotations required everywhere, inferred where possible, or
  somewhere between those options?
- Which forms should be expressions that return values?
- How should comments, strings, symbols, and numeric literals work?

## 3. What remains in the explicit type system?

- Which declaration forms require annotations, and what would explicit generic calls look like?
- The initial basic types and indexed vectors are selected. What numeric and text semantics should they have?
- How should generic functions and types be declared and instantiated?
- How should explicit trait implementations handle overlap and derivation? How should ownership and read-only views work?
- What expressions may appear in `requires` and `ensures`? What should happen when a refinement or contract cannot be proved statically?
- Should pattern matching be exhaustive from the first ADTs?
- Are `Option` and `Result` sufficient for absence and failure in v1?

## 4. What runtime behavior matters?

- With fixed-length immutable vectors and zero-based bounds-checked indexing selected, what update syntax and bounds-error behavior should be used?
- What should users expect for memory ownership and reclamation?
- Are closures, recursion, tail calls, and first-class functions core needs?
- Should generated executables be self-contained, or may they depend on a
  runtime library?
- Which C compilers and target platforms matter first?

## 5. What compile-time power belongs in the language?

- Are macros a core reason for choosing Lisp syntax?
- Is syntax-only expansion enough at first, or must macros inspect types?
- What hygiene and source-location guarantees should macro authors receive?
- Should the first release have macros at all?

## 6. What should a first useful program do?

- Should the compiler offer `check`, `build`, and `run` commands, or one simple
  command at first?
- Is a REPL a primary requirement or a later convenience?
- What should the first example demonstrate: functions, ADTs, pattern
  matching, generic collections, or C interoperability?
- How should modules and external dependencies be organized?
- What distribution model should the project use?

## Suggested first session

Start by ranking the goals in section 1, then settle on two or three tiny
example programs that represent the intended style. Use those examples to
compare syntax and type-system options before writing a formal grammar.

## Check policies

- Unchecked contracts may omit runtime checks without a proof. How should this opt-in be spelled and scoped?
- Should checking policies be selected per clause, function or build?
- How should runtime refinement construction preserve validity when contract checks are disabled?

### Candidate syntax

Review `requires`/`ensures`, `static-requires`/`static-ensures`, and `unchecked-requires`/`unchecked-ensures` in [contracts](CONTRACTS-PROPOSAL.md). Clause-level spelling is proposed. Decide whether wider policy selection is needed after reviewing these forms.

# Compiler architecture

The compiler is expected to be implemented in V. The stages below are a
proposed architecture, not existing code. Keeping them explicit will make it
possible to revise parsing, type checking, and code generation separately.

```text
source text
  -> lexer with source spans
  -> reader/parser and syntax tree
  -> macro expansion and desugaring
  -> core syntax
  -> type checking and elaboration
  -> typed intermediate representation
  -> C code generation
  -> C compiler and linker
  -> executable
```

## Proposed stage boundaries

| Stage | Input | Output and responsibility |
| --- | --- | --- |
| Lexer | Source text | Tokens with file, line, and column spans |
| Reader/parser | Tokens | Syntax tree preserving grouping and source locations |
| Expansion | Syntax tree | Expanded syntax, with expansion provenance retained |
| Lowering | Expanded syntax | Small core language that later passes can reason about |
| Type checker | Core syntax and environment | Typed tree or structured diagnostics |
| Typed IR | Checked program | Explicit types, resolved names, and backend-relevant operations |
| C backend | Typed IR | C translation units and runtime declarations |
| Native build step | Generated C | Executable linked with the selected runtime support |

The first implementation should establish boundaries without over-designing
every representation. In particular, the source tree should preserve spans
even if early grammar rules are simple, and generated C should be an output
artifact rather than the compiler's source of truth.

## Backend independence

The typed IR should represent language semantics rather than mirror C syntax.
The C backend is the first practical route to native executables. A different
backend can be explored later if the IR and runtime boundary remain useful.
Backend replacement is an option, not a promised migration.

## Runtime questions to resolve

C code generation makes runtime choices visible early. Before implementing
nontrivial values, decide how strings, heap objects, closures, and ADTs are
represented; how memory is reclaimed; what panic or error behavior means; and
which C compiler/runtime assumptions are supported. An arena, reference
counting, tracing GC, or explicit ownership each changes language behavior and
debugging. No choice is made here.

## Current implementation boundary

The V module layout lives in [CODE-ORGANIZATION.md](CODE-ORGANIZATION.md).
Its `compiler`, `source`, `reader`, `typecheck`, `ir`, and `cgen` modules are
empty organizational stubs. The `ir` folder preserves an architectural seam
without requiring that a specific IR be adopted. At bootstrap, `src/main.v`
only prints that the compiler is not implemented. There is no lexer, AST,
intermediate representation, type checker, code generator, runtime, or
compilation command.

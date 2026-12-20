# Code organization

This document maps the V code scaffold and records where future work can go.
It does not add language features or settle the choices that are still open
in the design documents.

## V project layout

V groups source files into modules by directory. Files in one module directory
declare the same module name, and modules are imported by their path from the
project root anchored by `v.mod`. This repository keeps the runnable bootstrap
in `src/` and puts reusable project modules under `typed_lisp/`:

```text
.
├── src/
│   └── main.v                    # Bootstrap entry point (module main)
├── typed_lisp/
│   ├── compiler/
│   │   └── compiler.v            # Future compiler coordination
│   ├── source/
│   │   └── source.v              # Future source input/origin support
│   ├── reader/
│   │   └── reader.v              # Future Lisp-like source reader
│   ├── typecheck/
│   │   └── typecheck.v           # Future static type checking
│   ├── ir/
│   │   └── ir.v                  # Possible internal representation seam
│   └── cgen/
│       └── cgen.v                # Initial C output path
└── docs/
    └── CODE-ORGANIZATION.md      # This map and its module conventions
```

For example, files under `typed_lisp/reader/` declare `module reader`; their
project import path is `typed_lisp.reader`. V module directories must be
located under the project module root, so new project modules belong under
`typed_lisp/` rather than under a generic `modules/` folder. The current
bootstrap command remains `v run src`.

## Module responsibilities

| Module | Intended boundary | Deliberately left open |
| --- | --- | --- |
| `compiler` | Coordinate compiler work across modules | CLI commands, pass ordering, and error policy |
| `source` | Hold input and, if selected, source-origin information | File model, spans, source maps, and diagnostic types |
| `reader` | Read Lisp-like source into a representation for later work | Exact grammar, delimiters, syntax tree, and error recovery |
| `typecheck` | Enforce the language's statically typed design | Type rules, inference, polymorphism, and checking algorithm |
| `ir` | Possible boundary between checking and output generation | Whether an IR is needed, and its nodes, passes, and invariants |
| `cgen` | Produce the initial C output | C dialect, ABI, runtime, data layout, and build invocation |

Each `.v` file currently declares only its V module and documents its intended
boundary. These are organizational stubs, not callable APIs or implemented
compiler stages. In particular, the `ir` directory keeps an option visible;
it does not decide that a particular IR design must exist.

## Adding code

- Add V files to the directory for the responsibility they belong to and use
  that directory's module declaration.
- Keep module dependencies pointed toward shared inputs and earlier stages;
  avoid circular imports, which V does not allow.
- Put design choices and examples in the relevant design document before
  exposing a public module API.
- Add a feature-registry entry or update its status when implementation work
  begins. A directory or stub alone does not count as an implemented feature.
- Add another module only when an accepted design or implementation need gives
  it a clear responsibility. Macros, runtime support, module/import semantics,
  and a CLI do not have code modules yet because their designs remain open.

## Current implementation boundary

Only `src/main.v` has executable behavior, and it prints a bootstrap message.
The module stubs do not yet parse a program, check a type, or emit C. See
[status](STATUS.md), [features](FEATURES.md), and the
[architecture proposal](ARCHITECTURE.md) for progress and design state.

# Typed Lisp

An experimental, statically typed Lisp-like language. The compiler is being
implemented in V. The current bootstrap is only a runnable V stub; it does not
parse or compile programs yet.

The project is licensed under the MIT License; see [LICENSE](LICENSE).

The working direction is S-expression syntax with modern, readable forms and a
first code-generation target of C. C is an initial backend choice, not a
promise that the language will always use it. The language name, grammar, type
system details, runtime model, and command-line interface remain open design
work. See [the language sketch](docs/LANGUAGE-SKETCH.md) for what is proposed
and what is still undecided.

## Start here

From the repository root, enter the pinned development environment:

```sh
nix develop
```

Run the bootstrap stub:

```sh
v run src
```

Open this project in the V-configured RSCode profile:

```sh
nix run .#rscode-v -- .
```

The `rscode-v` app reuses the V profile from the inspected `v-basics` commit,
pinned in `flake.lock`. To upgrade the profile, intentionally update that
flake input. You can also launch the profile directly:

```sh
nix run github:sguzman/v-basics#rscode-v -- .
```

The `nix develop` shell directly reuses the pinned `v-basics` development
shell. It opens the same packaged Fish environment, including Starship,
McFly with fuzzy/Vim settings, fzf, zoxide, `fd`, eza/`exa`, `nom`, and the V,
C, Nix, and formatting tools. Fish loads your usual home configuration. For a
single noninteractive command, use `nix develop --command v version`.

Launching RSCode is separate from entering the shell. The pinned profile
provides V, VLS, formatting, Nix editing, and native debugging support. The
current flake outputs target `x86_64-linux`, matching the upstream profile.

## Repository map

- `src/` — bootstrap entry point, still only a message-printing stub.
- `typed_lisp/` — provisional V module scaffold for compiler coordination,
  source handling, reading, type checking, a possible IR boundary, and C
  output. These directories do not implement language stages.
- `docs/` — vision, design sketch, architecture, code organization, decisions,
  roadmap, status, feature tracking, and questions to guide later design
  sessions.
- `.vscode/` — project tasks and launch settings for the reusable RSCode V
  profile.
- `flake.nix` — pinned Nix development shell and `rscode-v` launcher.
- `flake.lock` — exact Nixpkgs and V editor-profile revisions.

## Project state

This repository is at bootstrap stage. The module files under `typed_lisp/`
are organizational stubs only; there is no language reader, parser, macro
expander, type checker, C emitter, runtime, or language test suite yet.
The docs use explicit status labels so that proposals and future work are not
mistaken for implemented behavior.

Read [docs/README.md](docs/README.md) for the documentation map,
[docs/CODE-ORGANIZATION.md](docs/CODE-ORGANIZATION.md) for the V module map,
then [docs/STATUS.md](docs/STATUS.md) for the current checkpoint.

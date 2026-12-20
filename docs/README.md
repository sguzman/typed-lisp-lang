# Documentation guide

These documents are the working record for the language and compiler. They
separate current implementation facts from design proposals and undecided
choices.

| Document | Purpose |
| --- | --- |
| [VISION.md](VISION.md) | Goals, constraints, and scope of the project |
| [LANGUAGE-SKETCH.md](LANGUAGE-SKETCH.md) | Provisional surface syntax and type-system ideas |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Proposed compiler stages and their boundaries |
| [CODE-ORGANIZATION.md](CODE-ORGANIZATION.md) | Provisional V module tree and boundaries of its stubs |
| [FEATURES.md](FEATURES.md) | Feature inventory with status and acceptance notes |
| [ROADMAP.md](ROADMAP.md) | Staged work and completion conditions |
| [STATUS.md](STATUS.md) | Evidence-based snapshot of what exists now |
| [DECISIONS.md](DECISIONS.md) | Accepted project choices and open decisions |
| [OPEN-QUESTIONS.md](OPEN-QUESTIONS.md) | Guided prompts for future language-design sessions |

## Status vocabulary

- **Idea** — an option worth recording, without a commitment.
- **Proposed** — a candidate direction that needs design or user review.
- **Scaffolded** — a location or documentation stub exists, without working behavior.
- **Decided** — selected for the current plan; revisit only with a reason.
- **In progress** — implementation or design work has started.
- **Implemented** — code or documentation for the item exists.
- **Verified** — the stated acceptance condition has been checked.
- **Deferred** — intentionally postponed, with the reason recorded.
- **Rejected** — considered and not selected.

“Implemented” and “Verified” are deliberately separate. A feature is not
verified merely because a file or partial implementation exists.

## Updating the record

When a design choice changes, update `DECISIONS.md`, the relevant feature row,
and any affected roadmap or architecture notes in the same change. Keep
`STATUS.md` factual and dated. Add no implementation claims until they are
visible in the repository and the listed acceptance condition has evidence.

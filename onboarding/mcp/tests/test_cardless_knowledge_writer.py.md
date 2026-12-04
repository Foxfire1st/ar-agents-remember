# mcp/tests/test_cardless_knowledge_writer.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Check that the public knowledge writer plans and commits a leaf's first entries on a fresh repository before any onboarding Markdown card exists, while reference-bearing sidecars still need their card, absent worklists recompute on demand in memory without persisting `knowledge-worklist.json`, and unchanged replayed history rows stay byte-idempotent.

## Code Commentary

The fixture builds a fresh repository with `fresh_repository()`, writes a code identity test and a task document, runs `memory_quality_check` to persist the worklist, and asserts the memory worktree has no `onboarding/` directory. The parametrized plan-and-commit case checks that planning writes nothing, that committing writes `onboarding/app.py.json` with empty references and one realization, that a requested proof adds a `proves` sidecar for the code test, that no Markdown is created, and that a repeated commit is byte-stable. A sidecar given references without a Markdown card is refused with `R22.3-sidecar-without-markdown` and the tree is unchanged. Without a persisted worklist, the cardless leaf recomputes the worklist on demand in memory during both dry-run and commit without persisting `knowledge-worklist.json`. Replaying an unchanged history row skips `_fill_items` for byte-idempotency while editing a row refreshes its matched worklist item IDs.

## Evidence

- The fresh fixture starts from a cardless memory worktree with a persisted worklist. [1]
- Planning writes nothing; committing writes an entries-only realization sidecar without Markdown. [2]
- A requested proof adds a `proves` entry and no references. [3]
- A sidecar with references still needs its Markdown card. [4]

- Without a persisted worklist, the cardless leaf recomputes it on demand in memory during both dry-run and commit without persisting `knowledge-worklist.json`. [5]
- Replaying an unchanged history row skips `_fill_items` for exact byte idempotency while editing a row refreshes its matched worklist item IDs. [6]

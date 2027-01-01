# dashboard/src/panels/settings/SettingsSecondarySections.test.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Vitest, Testing Library, and `axe-core` integration test suite covering all secondary Settings sections (`Curator Pipeline`, `Workflow & Gates`, `Installation` with `Read-only` tag), non-vacuous local validation gating across switches, `dirty-0` retention, and `Discard` reset, synchronous profile drawer closure on `Discard`, horizontal tablist keyboard navigation, narrow responsive layout, host-offline locking, and accessibility.

## Code Commentary

- Exercises Curator Pipeline CRUD (`openai_compatible` and `host_seat`), live `effective_max_tokens` readout, `apiKeyEnv` env-var validation, lifted `extraBody` JSON validation preserved across profile switches, referential integrity guard on rename/delete with atomic reference update, and copyable `agents-remember curate --check --profile <id>` command.
- Exercises Workflow & Quality Gates numeric validation (including non-vacuous `dirtyCount >= 1` Save blocking across section switches, retention of invalid raw input when sibling edits revert to `dirtyCount === 0`, and `Discard` reset), `masterFullCheck` switch, `memoryCapBytes` GiB readout, and read-only preserved-keys disclosure.
- Exercises Installation Read-Only redaction (confirming zero editable inputs and zero secret values), keyboard arrow/Home/End tablist navigation, narrow (`<= 40rem`) responsive layout, host-offline lock across sections, synchronous `ProfileActionDrawer` closure on `Discard`, and zero `axe-core` violations.

## Relationships

Sibling of `SettingsPanel.test.tsx` and `draftOps.test.ts` under `dashboard/src/panels/settings/`. Uses `secondaryState` fixture matching `SettingsStateResponse`.

## Evidence

- Secondary Settings test suite exercises Curator Pipeline CRUD, referential guards, lifted validation gating, drawer reset, Workflow & Quality Gates, Installation redaction, keyboard nav, host-offline lock, and `axe-core`. [1]

# dashboard/src/panels/settings/SettingsSecondarySections.test.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Vitest, Testing Library, and `axe-core` integration test suite covering all secondary Settings sections (`Curator Pipeline`, `Workflow & Gates`, `Installation` with `Read-only` tag), in-place Curator `DetailSubpage` swap and scroll/focus/draft preservation, non-vacuous local validation gating and local-edit diff/validation invalidation, synchronous inline `ProfileActionPanel` reset, one-shot `Fix error` jump consumption, horizontal tablist keyboard navigation, narrow responsive layout, host-offline locking, and accessibility.

## Code Commentary

Contains 11 integration tests under `SettingsPanel secondary sections (Curator Pipeline, Workflow & Quality Gates, Installation)`:

- Exercises Curator Pipeline CRUD (`openai_compatible` and `host_seat`), resting menu state (hidden detail and collapsed `+ Add profile` form), live `effective_max_tokens` readout, `apiKeyEnv` env-var validation, lifted `extraBody` JSON validation preserved across profile switches, referential integrity guard on rename/delete with atomic reference update, and copyable `agents-remember curate --check --profile <id>` command.
- Exercises Workflow & Quality Gates numeric validation (including non-vacuous `dirtyCount >= 1` Save blocking across section switches, retention of invalid raw input when sibling edits revert to `dirtyCount === 0`, and `Discard` reset), `masterFullCheck` switch, `memoryCapBytes` GiB readout, and collapsed-by-default read-only `Preserved on disk` disclosure.
- Exercises Installation Read-Only redaction (confirming zero editable inputs and zero secret values), keyboard arrow/Home/End tablist navigation, narrow (`<= 40rem`) responsive layout, host-offline lock across sections, synchronous `ProfileActionPanel` closure on `Discard`, and zero `axe-core` violations.
- Exercises one-shot `Fix error` Curator profile jump consumption; error-aware Curator `Advanced` recovery/reopen/focus and discoverable `low budget` roster badge; in-place Curator detail swap without `inert` overlays returning via `← Back to Curator Profiles`, `Escape`, or active-tab click with `active={false}` Escape gating; immediate diff dismissal and delayed validation reply isolation after local invalid workflow edits; and Curator menu `scrollTop` capture/restore, lower-row `scrollIntoView`, and `Add profile` draft preservation across swaps.

## Relationships

Sibling of `SettingsPanel.test.tsx` and `draftOps.test.ts` under `dashboard/src/panels/settings/`. Uses `secondaryState` fixture matching `SettingsStateResponse`.

## Evidence

- Secondary Settings test suite exercises Curator Pipeline CRUD, in-place `DetailSubpage` swap and scroll/focus/draft preservation, referential guards, lifted validation gating and local-edit validation invalidation, synchronous `ProfileActionPanel` reset, Workflow & Quality Gates, Installation redaction, keyboard nav, host-offline lock, and `axe-core`. [1]

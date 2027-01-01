# dashboard/src/panels/settings/SettingsMasterDetail.test.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Vitest, Testing Library, and `axe-core` integration suite verifying the v2 native Mission Control Master–Detail Settings console across desktop and narrow (`<= 40rem`) layouts.

## Code Commentary

Mounts `SettingsPanel` against a realistic `RICH_AGENTS` / `richState` backend fixture (`antigravity-acp`, `claude`, `codex`, `auto_accept` permission feature, `bypassPermissions` and `full-access` caution modes, repo provenance on `architect`, and Step-Up with `afterTries: 3` on `worker`) across three integration cases:

- Verifies absence of `settings-section-rail` and `sidebar-toggle-settings-left`, horizontal `role="tablist"` with roving `tabIndex`, `ArrowRight`/`ArrowLeft` switching, spelled-out `Read-only` Installation badge, hoisted `Refresh catalog` button, copyable slim `settings-user-path` footer, catalog freshness stamp, and zero `axe-core` violations.
- Verifies clean `Role Inspector` heading (no repeated `Worker (worker)` slug, `· explainer` subtitle on `Review Presenter`), quiet `user` vs explicit `repo` provenance badges, amber caution cells on `bypassPermissions`/`full-access`, Fleet Roster `ArrowDown`/`Home` traversal, amber-caution tri-state `Auto Accept` + `Clear override`, isolated `Revert Worker edits` vs `Clear overrides`, numeric `type="number"` `afterTries`, and `More step-up options` disclosure.
- Verifies byte-safe `Append`/`Overwrite` toggle behavior (no dirty mark on same-mode click, live empty-`<overwrite>` alert blocking Save, `Fix error` jump back from `Workflow & Gates`), `Escape` closing the non-modal JSON diff with focus return to `Review JSON diff`, and `<= 40rem` drill-in resetting `tabpanel` `scrollTop` (`220 -> 0`), `Back to roles` restoring scroll (`220`) and row focus, and section switches resetting `scrollTop` (`215 -> 0`).

## Relationships

Sibling of [`SettingsPanel.test.tsx`](SettingsPanel.test.tsx.md), [`SettingsSecondarySections.test.tsx`](SettingsSecondarySections.test.tsx.md), and [`draftOps.test.ts`](draftOps.test.ts.md) under `dashboard/src/panels/settings/`.

## Evidence

- Covers single-row horizontal tablist, Fleet Roster keyboard traversal and caution modes, amber tri-state permission features, Revert vs Clear overrides, numeric Step-Up After Tries, byte-safe Append/Overwrite, Escape diff focus return, Fix error jump, `<= 40rem` scroll-resetting drill-in, and zero `axe-core` violations. [1]

# dashboard/src/panels/settings/SettingsMasterDetail.test.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Vitest, Testing Library, and `axe-core` integration suite verifying the centered single-column progressive-disclosure Settings console and in-place `DetailSubpage` swap across desktop and narrow (`<= 40rem`) layouts.

## Code Commentary

Mounts `SettingsPanel` against a realistic `RICH_AGENTS` / `richState` backend fixture (`antigravity-acp`, `claude`, `codex`, `auto_accept` permission feature, `bypassPermissions` and `full-access` caution modes, repo provenance on `architect`, and Step-Up with `afterTries: 3` on `worker`) across seven integration cases under `Settings centered single-column & progressive-disclosure console`:

- Verifies centered resting state with absence of `settings-section-rail` and `sidebar-toggle-settings-left`, horizontal `role="tablist"` with roving `tabIndex`, `ArrowRight`/`ArrowLeft` switching, spelled-out `Read-only` Installation badge, hoisted `Refresh catalog` button, copyable slim `settings-user-path` footer, catalog freshness stamp, and zero `axe-core` violations.
- Verifies in-place Role `DetailSubpage` swap on click (no simultaneous menu table, zero eyebrow kickers, clean display heading, `· explainer` subtitle on `Review Presenter`, quiet `user` vs explicit `repo` provenance badges, amber caution cells on `bypassPermissions`/`full-access`, Fleet Roster `ArrowDown`/`Home` traversal, amber-caution tri-state `Auto Accept` + `Clear override`, isolated `Revert Worker edits` vs `Clear overrides`, numeric `type="number"` `afterTries`, collapsed `More step-up options`), and return via `← Back to Agent Roles`, `Escape`, and active-tab click restoring row focus.
- Verifies byte-safe `Append`/`Overwrite` toggle behavior (no dirty mark on same-mode click, live empty-`<overwrite>` alert blocking Save, `Fix error` jump back from `Workflow & Gates`), `Escape` closing the non-modal JSON diff with focus return to `Review JSON diff`, and narrow Back focus return.
- Verifies error-aware Step-Up and Advanced disclosures stay open mid-keystroke on recovery and reopen + focus collapsed errors on `Fix error`.
- Verifies keep-alive `active={false}` ignores `Escape` and moves focus into swapped Role detail without `inert` overlays.
- Verifies synchronous pre-unmount menu `scrollTop` capture/restore and lower-row `scrollIntoView({ block: 'nearest' })` across Back, Escape, and active-tab returns.
- Verifies pending `Global Defaults` custom-harness draft survives role detail swap and resets on Done, submit, and Reload.

## Relationships

Sibling of [`SettingsPanel.test.tsx`](SettingsPanel.test.tsx.md), [`SettingsSecondarySections.test.tsx`](SettingsSecondarySections.test.tsx.md), and [`draftOps.test.ts`](draftOps.test.ts.md) under `dashboard/src/panels/settings/`.

## Evidence

- Covers centered single-column resting state, horizontal tablist, in-place Role `DetailSubpage` swap and Back/Escape/active-tab return, scroll capture and lower-row focus restoration, lifted Global Defaults draft preservation, error-aware disclosures, keep-alive `active={false}` Escape gating, byte-safe Append/Overwrite, Escape diff focus return, Fix error jump, and zero `axe-core` violations. [1]

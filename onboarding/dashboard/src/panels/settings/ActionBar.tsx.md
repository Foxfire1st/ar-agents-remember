# dashboard/src/panels/settings/ActionBar.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Compact Settings utility bar, non-modal Escape-closable JSON diff preview panel, and slim bottom status footer.

## Code Commentary

`SettingsActionBar` renders live host status (`HostStatusCluster`: `Host Online`/`Host Offline`), at-rest protection chip (`ProtectionStatus`: `Protected at rest` / `Unlocked` with tooltip and zero click-to-chmod), hoisted global `Catalog ↻` refresh button, `Review JSON diff` toggle (wired to `diffTriggerRef`), conditional amber `N unsaved` pill, conditional `Fix error` jump button when `saveBlockedReason` is active, `Discard` (gated by `canDiscard`, defaulting to `dirtyCount > 0` so lone local invalid drafts can be discarded), `Reload`, and `Save` / `Save all · N` (solid amber only when valid unsaved changes exist).

`SettingsDiffPanel` starts closed (`0` vertical height) and displays the unified diff returned by `POST /api/settings/user/validate` inline with line-level add/del/hunk styling, a `Hide diff` button, and a window `Escape` key handler that closes the panel while caller focus returns to the trigger button without obscuring `Save`.

`SettingsFooter` renders the slim bottom status strip with a copyable middle-truncated `userPath` button (`data-testid="settings-user-path"`), concise at-rest protection reassurance (`444/555`), and `Catalog: <source> · HH:MM:SS` freshness readout (`data-testid="settings-catalog-freshness"`).

## Invariants And Boundaries

Presentation-only chrome; save enablement, validation sequencing, and token transmission belong to `SettingsPanel` and `useSettingsController`.

## Evidence

- `SettingsActionBar`, `ProtectionStatus`, and `SettingsFooter` render live host/protection chips, hoisted `Catalog ↻` refresh, `Review JSON diff`, `Fix error`, `canDiscard`-gated `Discard`, `Reload`, `Save`, and the copyable slim status footer. [1]
- `SettingsDiffPanel` renders the closed-by-default non-modal JSON diff preview from server validation and closes on `Escape`. [2]

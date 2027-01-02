# dashboard/src/panels/settings/ActionBar.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Compact aligned Settings utility bar, non-modal active-gated Escape-closable JSON diff preview panel, and slim aligned bottom status footer.

## Code Commentary

`SettingsActionBar` renders live host status (`HostStatusCluster`: `Host Online`/`Host Offline`), at-rest protection chip (`ProtectionStatus`: `Protected at rest` / `Unlocked` with tooltip and zero click-to-chmod), hoisted global `Catalog ↻` refresh button, `Review JSON diff` toggle (wired to `diffTriggerRef`), conditional amber `N unsaved` pill, conditional `Fix error` jump button when `saveBlockedReason` is active, `Discard` (gated by `canDiscard`, defaulting to `dirtyCount > 0` so lone local invalid drafts can be discarded), `Reload`, and `Save` / `Save all · N` (solid amber only when valid unsaved changes exist).

`SettingsDiffPanel` starts closed (`0` vertical height), wraps inside centered `diffWrap` aligned with the `57.5rem` column, displays the unified diff returned by `POST /api/settings/user/validate` inline with line-level add/del/hunk styling and a `Hide diff` button, and gates its window `Escape` key handler on `active && open` so keep-alive inactive tabs ignore `Escape` while active dismissal returns focus to the trigger button without obscuring `Save`.

`SettingsFooter` renders the slim bottom status strip inside centered `statusFooterInner` with a copyable middle-truncated `userPath` button (`data-testid="settings-user-path"` with an `sr-only` copy hint matching its visible label for WCAG 2.5.3), concise at-rest protection reassurance (`444/555`, hidden at `<= 40rem`), and `Catalog: <source> · HH:MM:SS` freshness readout (`data-testid="settings-catalog-freshness"`).

## Invariants And Boundaries

Presentation-only chrome; save enablement, validation sequencing, and token transmission belong to `SettingsPanel` and `useSettingsController`.

## Evidence

- `SettingsActionBar`, `ProtectionStatus`, and `SettingsFooter` render live host/protection chips, hoisted `Catalog ↻` refresh, `Review JSON diff`, `Fix error`, `canDiscard`-gated `Discard`, `Reload`, `Save`, and the aligned copyable slim status footer. [1]
- `SettingsDiffPanel` renders the centered closed-by-default non-modal JSON diff preview from server validation and closes on `Escape` only when `active && open`. [2]

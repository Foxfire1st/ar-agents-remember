# dashboard/src/panels/settings/ActionBar.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Sticky Settings action bar and inline collapsible JSON diff preview panel.

## Code Commentary

`SettingsActionBar` renders the shared `SidebarToggle` for the `settings` left rail outside the section rail, the active user settings file path, live host online/offline and file-protection chips (`ProtectionChip`), the dirty change count, and the `Review JSON diff`, `Discard`, `Reload`, and amber primary `Save` actions. `canDiscard` (defaulting to `dirtyCount > 0`) enables `Discard` even when `dirtyCount === 0` if a lone local invalid draft exists.

`SettingsDiffPanel` displays the unified diff returned by `POST /api/settings/user/validate` inline with line-level add/del/hunk styling and a Close button, avoiding any forced modal.

## Invariants And Boundaries

Presentation-only chrome; save enablement, validation sequencing, and token transmission belong to `SettingsPanel` and `useSettingsController`.

## Evidence

- `SettingsActionBar` renders file path, host/protection status, dirty count, sidebar toggle, and Review JSON diff / Discard (via `canDiscard`) / Reload / Save controls. [1]

- `SettingsDiffPanel` renders the inline collapsible JSON diff preview from server validation. [2]

# dashboard/src/panels/settings/Banners.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Safety and diagnostic banners for the Settings panel: host-offline lock, corrupt `loadError`, `409` external conflict inspection, persistent `protectionRestoreError`, durability warnings, and validation/dependent-clear prompts.

## Code Commentary

`SettingsBanners` composes `OfflineBanner` (status notice locking edits while host is offline with a `Refresh` button), `LoadErrorBanner` (`role="alert"` diagnostic with path on corrupt JSON), `RestoreErrorBanner` (persistent amber alert with copyable `closeCommand` when file protection could not be restored after saving), `ConflictBanner` (`409 settings-modified-externally` offering `Reload from disk` and `Inspect fresh state` without discarding unsaved edits), `DeferredExtraArgsBanners`, `ValidationBanner` (field/catalog errors, warnings, and one-click `Apply suggested clears`), and `StatusNoticeBanners`.

## Invariants And Boundaries

Renders structured server/controller state only; never mutates drafts directly except through caller callbacks.

## Evidence

- `SettingsBanners` renders host-offline lock, corrupt loadError, persistent protectionRestoreError, 409 external conflict, deferred extraArgs, and validation/dependent-clear banners. [1]

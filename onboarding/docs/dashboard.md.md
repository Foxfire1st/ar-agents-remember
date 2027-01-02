# docs/dashboard.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Explains how to use the dashboard and the scope of its controls.

## Code Commentary

The launcher guide distinguishes available model inventory from options for the shown model. The pane can reuse a pair's options through a post-Start reread. Refresh clears those answers and renews the provider snapshot before the shown pair is queried again.

The launcher offers nine roles, Bootstrap first and taskless: it shows no sprint, master or task selector. On a machine whose host is not installed or not running, the launcher's first view performs the one host-install step and then shows the host's real harness, model, effort and mode choices; the row names that step rather than presenting a static catalog.

A matching saved model list stays selectable when fresh inventory is unavailable or loading. An eligible new Start preserves the selection and omits explicit feature overrides while shown-model options are unavailable or pending. Retry uses the saved request.

The guide documents all five tabs (`Chats`, `Operations`, `Knowledge`, `File Viewer`, and `Settings`), including the Settings tab's centered `920 px` single-column shell with sticky horizontal section tabs (`Agent Roles`, `Curator Pipeline`, `Workflow & Gates`, and `Installation` with a `Read-only` badge), aligned utility bar (`Catalog ↻`, non-modal Escape-closable JSON diff preview, `Fix error`, conditional `Discard`, `Reload`, and `Save`), slim aligned bottom status footer, in-place menu-to-detail swaps on `Agent Roles` (`← Back to Agent Roles`) and `Curator Pipeline` (`← Back to Curator Profiles`) returning via back button, `Escape`, or active-tab click with row focus restoration, single-column hairline-divided `Workflow & Gates` (collapsed `Preserved on disk`) and `Installation`, narrow `40rem` table column hiding, host-offline read-only locking, dirfd save/protection flow, and live-loopback-only `/api/settings/*` backend route exclusion in replay or simulation mode.

## Evidence

- The guide describes ordered Refresh, selectable saved inventory, separate feature-override handling on Start and Retry, and the five-tab cockpit including the Settings tab's centered `920 px` single-column progressive-disclosure shell, in-place `Agent Roles` and `Curator Pipeline` detail swaps, single-column `Workflow & Gates` and `Installation` layouts, keyboard shortcuts, and live-loopback-only `/api/settings/*` routes. [1]

- The dashboard guide identifies controls by their visible labels or accessible names and explains role starts, chats, tasks and repository knowledge. [4]

- The pane waits for current metadata, caches each shown pair, and sends feature overrides on new Start only with fresh options. [2]

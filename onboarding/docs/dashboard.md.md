# docs/dashboard.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Explains how to use the dashboard and the scope of its controls.

## Code Commentary

The launcher guide distinguishes available model inventory from options for the shown model. The pane can reuse a pair's options through a post-Start reread. Refresh clears those answers and renews the provider snapshot before the shown pair is queried again.

The launcher offers nine roles, Bootstrap first and taskless: it shows no sprint, master or task selector. On a machine whose host is not installed or not running, the launcher's first view performs the one host-install step and then shows the host's real harness, model, effort and mode choices; the row names that step rather than presenting a static catalog.

A matching saved model list stays selectable when fresh inventory is unavailable or loading. An eligible new Start preserves the selection and omits explicit feature overrides while shown-model options are unavailable or pending. Retry uses the saved request.

The guide documents all five tabs (`Chats`, `Operations`, `Knowledge`, `File Viewer`, and `Settings`), including the Settings tab's four sections (Agent Roles, Curator Pipeline, Workflow & Quality Gates, Installation Read-Only), sticky action bar, inline JSON diff preview, host-offline read-only locking, dirfd save/protection flow, and live-loopback-only `/api/settings/*` backend route exclusion in replay or simulation mode.

## Evidence

- The guide describes ordered Refresh, selectable saved inventory, separate feature-override handling on Start and Retry, and the five-tab cockpit including the Settings tab and live-loopback-only `/api/settings/*` routes. [1]

- The dashboard guide identifies controls by their visible labels or accessible names and explains role starts, chats, tasks and repository knowledge. [4]

- The pane waits for current metadata, caches each shown pair, and sends feature overrides on new Start only with fresh options. [2]

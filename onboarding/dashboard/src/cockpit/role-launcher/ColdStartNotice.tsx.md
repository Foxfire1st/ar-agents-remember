# dashboard/src/cockpit/role-launcher/ColdStartNotice.tsx

## Governing Overview

[Route overview](../../overview.md)

## Purpose

The one host-install step a Bootstrap launcher view shows after it provisioned the host.

## Code Commentary

`ColdStartNotice` renders `COLD_START_TEXT` in a `role="status"` line with the shared `role-launcher-cold-start` test id and the className the launcher passes. The text says the host was not installed or not running, that this view installed and started it, and that the user now chooses the harness, model, effort and mode the host offers.

## Invariants And Boundaries

The notice reports the step the launcher ran; it is not an error, a retry and does not claim the host's catalog is ready. It holds no polling or launch logic.

## Evidence

| Finding | Anchor | Source |
| --- | --- | --- |
| The notice renders the one-step sentence for a cold Bootstrap launcher view. | `export function ColdStartNotice` | dashboard/src/cockpit/role-launcher/ColdStartNotice.tsx:1-11 |

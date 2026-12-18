# mcp/src/agents_remember/cli/paseo_role_registry.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Recover the Paseo plug-in's role registry before the dashboard reconciles host activity.

## Code Commentary

- `recover_role_registry` reads the host's registry inventory through the bridge and lays it against the plug-in's registry file; AR launch receipts come from the caller's reader, so this module reads no receipt itself. When `baseline` is empty (`not baseline`), it still invokes `read_facts` with `find_active = history.complete and bool(missing)` so verified live detached guided-pipeline seats (`facts.detached`) recover after an empty-registry restart even when `missing` is empty, while preserving zero receipt scans (`no-unneeded-scan`) when `baseline` is non-empty and `missing` is empty. `_registry_changes` recovers allowlisted `facts.detached` IDs absent from `baseline` without admitting ordinary `starting` or replayable seats.
- `RegistryRecovery` records the recovered inventory, the changed rows and the exact host reads the recovery used.
- `RoleRegistryActivityReader` adapts the recovery to the projector's host-activity refresh: its attempt restores missing receipt-backed role records before a qualified boot reads the activity snapshot.

## Evidence


- Recovery reads the host inventory and the plug-in registry, not AR receipts. [1]

- The recovery result records the inventory and the changed rows. [2]
- The activity reader adapts recovery to the projector's refresh. [3]

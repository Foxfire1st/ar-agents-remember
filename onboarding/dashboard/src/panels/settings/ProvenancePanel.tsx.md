# dashboard/src/panels/settings/ProvenancePanel.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Displays per-field future-launch provenance for the selected role: configured-repository `system/settings.json` overrides and exact Paseo host-profile matches.

## Code Commentary

`ProvenancePanel` renders the configured-repository selector (`availableRepos`) that triggers `onSelectRepo` to inspect repo-layer overrides without discarding unsaved user edits. `RepoOverridesBlock` filters `provenance.repoOverrides.fields` to matching flat and effective-level prefixes and surfaces any repo settings error via `role="alert"`. `HostProfileBlock` displays exact Paseo host-profile fields for the role, clearly labeled as future-launch precedence.

## Invariants And Boundaries

Read-only provenance display; editing repo overrides or host profiles is outside this surface.

## Evidence

- `ProvenancePanel` selects a configured repo layer and displays repo overrides alongside exact Paseo host-profile matches for future launches. [1]

# docs/reference/runtime-layout.md

## Governing Overview

[Repository overview](../../overview.md)

## Purpose

Reference inventory of the directories and files Agents Remember creates or manages on disk—under `<coordination-root>/`, in the Paseo host's XDG install and home folders, in per-role and `/var/tmp/agents-remember/` scratch folders, and at external config and handover-locator paths—together with `runtime_install`'s write, remove, and preserve rules.

## Code Commentary

- Maps `<coordination-root>/` scaffold folders and runtime-created paths (`logs/dashboard/`, `logs/observer/`, `runtime/servers/<pid>.json`, `runtime/server-bindings/<pid>.json` with `detached` exclusions, create-mode 1.0-second settled outside-roots detached seat-server confirmation fallback, and capability-protected same-UID ancestor skipping disclosed in `skippedAncestors`, `runtime/knowledge-index/`, `controlplane/`, `temp/tool-reports/`).
- Documents `<home>/agents-remember/` host-home files including `role-agents.json`, `host-activity.json`, `provider-limits.json` (active unsuppressed limits, last recheck attempts, recomputed `until` on partial suppression, and early clear release), `provider-limit-suppressions.json` (sibling sidecar under `provider-limits.lock` storing per-window `recordedAt` timestamps and window-scoped `auto-tool-call` / `operator` suppressions pruned once `resetsAt` passes), and `turn-ends.jsonl`.
- Separates Worker/Reviewer/Curator enclosure scratch and report folders from non-leaf `<workspace-root>/.agents-remember/role-executions/<request-id>/`, `/var/tmp/agents-remember/` outside scratch, `~/.config/agents-remember/settings.json` (written by both Bootstrap `user_settings_init` create-only and the live dashboard **Settings** tab `POST /api/settings/user` via pinned `dirfd` atomic swap under the `444`/`555` read-only protection contract, locked read-only when the Paseo host is offline), `~/.local/state/agents-remember/grammars` (`AR_LANGUAGE_CACHE`) hash-verified unpacked grammar wheels, `~/.cache/agents-remember/verification/` (`AR_VERIFICATION_CACHE` or under `XDG_CACHE_HOME`) pinned Bend2 + Lean `bendtt` verification toolchain (`toolchain/`) and tamper-checked `install-receipt.json` (written only by explicit `agents-remember verification bootstrap` and inspected read-only by `verification {readiness, manifest, check}` and `runtime_install`'s `verificationReady`), and `~/projects/.agents-remember/handover-locators/`.

## Relationships

- Complements `docs/tool-details.md` (`runtime_install` arguments and behavior) and `docs/reference/settings-json.md`.

## Evidence

- Coordination root scaffold and runtime-created dashboard, observer, server-registry, controlplane, `.cache/skill-corpus/`, and paseo-native-executions paths. [1]

- Host-home files under `<home>/agents-remember/` include `role-agents.json`, `host-activity.json`, `provider-limits.json`, and its sibling sidecar `provider-limit-suppressions.json`. [5]

- Per-role scratch and report folders (including `role-launch/` nested `<stem>.details/` and offload sidecars), `/var/tmp/agents-remember/` outside scratch, `~/.config/agents-remember/settings.json` dual writers (`user_settings_init` create-only and live dashboard Settings tab `POST /api/settings/user` under `444`/`555` dirfd protection and host-offline lock), `~/.local/state/agents-remember/grammars` (`AR_LANGUAGE_CACHE`), `~/.cache/agents-remember/verification/` (`AR_VERIFICATION_CACHE`), and handover-locator paths. [3]

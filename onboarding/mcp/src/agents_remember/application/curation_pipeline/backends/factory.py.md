# mcp/src/agents_remember/application/curation_pipeline/backends/factory.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Adapts parsed kernel `CuratorProfileSettings` into rank-2 profile configs and builds the live `CurationModelBackend` (`HostSeatBackend` or `OpenAICompatBackend`).

## Code Commentary

`build_backend(settings, config, name=None)` resolves `name` or `settings.curator_pipeline.default_profile`, failing loud with `CurationBackendError` when no default/name is given, the profile name is absent, the kind is unsupported, or required kind-specific fields are missing (`host_seat` requires both `harness` and `maxContext`; `openai_compatible` requires `baseUrl`, `model`, and `maxContext`). Both `_host_seat_profile` and `_openai_profile` forward `profile.effective_max_tokens` (as `max_tokens`) and `max_items_per_batch` into their rank-2 profile configs; `_openai_profile` also validates `profile.structured_output` against `STRUCTURED_OUTPUT_MODES` and forwards `structured_output`. For `host_seat`, `_backend_for` rejects any harness other than `SUPPORTED_HOST_SEAT_HARNESS` (`unsupported_host_seat_reason`), and `_forbidden_roots(config)` collects, resolves, and deduplicates `workspace_root`, `coordination_root`, `transcript_root`, and every configured repository's `path` and `memory_root`, passing them into `HostSeatOptions(forbidden_roots=...)` so production scratch directories cannot land inside any repository or coordination tree.

`build_backend` delegates exact case-sensitive profile lookup to `preflight.resolve_profile_name`, optionally runs `verify_host_seat_preflight` before seat creation (`verify_exclusion=True`), and forwards `on_seat_change` into `HostSeatOptions` so native executions persist minted/lost/archived inner Cloud seat IDs.

## Relationships

The single meeting point between rank-1 `kernel.agentic_settings` (`CuratorProfileSettings`) / `kernel._agentic_settings_core` (`STRUCTURED_OUTPUT_MODES`) and rank-2 `models.curation_pipeline` (`HostSeatProfileConfig`, `OpenAICompatProfileConfig`), preventing any `kernel -> models.curation_pipeline` dependency edge.

## Evidence

- `build_backend` resolves named or default profiles, refuses missing/malformed configurations or unsupported `host_seat` harnesses via `unsupported_host_seat_reason` with `CurationBackendError`, forwards `effective_max_tokens` and `max_items_per_batch`, and validates/forwards `structured_output` on `openai_compatible` profiles. [1]

- `_forbidden_roots` populates resolved workspace, coordination, transcript, repository, and memory roots for production `HostSeatBackend` confinement. [2]

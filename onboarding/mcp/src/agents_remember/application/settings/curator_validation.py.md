# Candidate Curator Profile Validation

## Governing Overview

onboarding/overview.md

## What this file owns

`validate_candidate_curator_profiles` takes an already-parsed `AgenticSettings` object and returns a tuple of `SettingsIssueDTO` findings for every profile under `orchestration.curatorPipeline.profiles`. It never re-reads the settings file, so it is safe to call inside the save path where the candidate document is already in memory.

## Two refusal classes

Each profile is checked by `_check_one_curator_profile` for two conditions. First, a `host_seat` profile is passed to `preflight.host_seat_exclusion_error`; when the host port is unbound and the harness is not the supported host-seat harness, `preflight.unsupported_host_seat_reason` produces a `host-seat-exclusion-refused` error. Second, the profile's prompt budget is computed via `compute_prompt_budget`, with `harness_overhead_tokens` counted only for `host_seat` profiles; a missing `maxContext` or a budget below the fail-closed minimum yields a `curator-profile-prompt-budget` error.

## Error shape

Both `CurationBackendError` and `ValueError` raised by the budget computation are converted into structured issues bound to the dotted path `orchestration.curatorPipeline.profiles.<name>.maxContext`, so the Dashboard can render them as field-level errors rather than a generic failure.

## Evidence

- Candidate curator profiles are validated in memory without re-reading the settings file. [1]
- Host-seat exclusion is refused when the harness is not the supported host-seat harness. [2]
- Harness overhead tokens count toward the budget only for host_seat profiles. [3]

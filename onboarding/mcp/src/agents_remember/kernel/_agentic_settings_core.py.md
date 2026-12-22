# mcp/src/agents_remember/kernel/_agentic_settings_core.py

## Governing Overview

[overview](../../../overview.md)

## Purpose

Typed agentic settings models, constants, and validation primitives. The settings family (``orchestration.*``) is merged from a global and an optional repo-local settings file. This module owns the typed models, the fail-loud key vocabularies, the shared shape/type validators, and the seeded defaults; the parsers live in responsibility-split siblings and the loader in :mod:`agents_remember.kern...

Defines typed role knobs and inherited agentic settings defaults. There are no expectation or notifier models: their old family keys, harness execution fields and role launch/session fields are accepted but not read or checked, and `unused_orchestration_keys` reports their dotted names. `KNOWN_ROLES` holds the nine lifecycle roles (including `consolidator`); the removed role names in `UNUSED_ROLES` (`designer`, `strategist`) and a `portfolio` loop posture of `strategist` are accepted the same way and reported by their dotted names. `AgenticSettings` carries effective harness IDs, not native adapter objects; settings compatibility never restores a launch implementation. Unknown keys outside the declared active-or-unused vocabularies still fail loud.

Defines role defaults and LandingSettings.commit_check_timeout_seconds=900 with the sole commitCheckTimeoutSeconds key.

## Code Commentary

`KNOWN_ORCHESTRATION_FIELDS` admits `roleMessageLimit`, and `AgenticSettings.role_message_limit` uses the shared `DEFAULT_ROLE_MESSAGE_LIMIT` of 1000. This bound counts role-message wake text, not sender/file pointer lines or full-file payloads. The core owns the typed setting/default; the loader validates it and the message facade reads the effective limit per call.

`KNOWN_QUALITY_GATE_FIELDS` contains `memoryCapBytes` and `masterFullCheck`, and `QualityGateSettings` carries `memory_cap_bytes: int | None = None` and `master_full_check: bool = False` -- executor identity belongs to the repository certification profile, not to agentic settings.

`KNOWN_ORCHESTRATION_FIELDS` also admits `curatorPipeline` (user-layer only). This core module owns its single-statement curated-pipeline default constants (`DEFAULT_HARNESS_OVERHEAD_TOKENS = 32_768`, `DEFAULT_MAX_TOKENS = 65_536`, `DEFAULT_SMALL_CONTEXT_MAX_TOKENS = 16_384`, `STRUCTURED_OUTPUT_MODES = ("json_schema", "json_object", "none")`, `DEFAULT_STRUCTURED_OUTPUT = "json_schema"`, `DEFAULT_TIMEOUT_SECONDS = 300.0`, `DEFAULT_MAX_ITEMS_PER_BATCH_OPENAI = 4`, `DEFAULT_MAX_ITEMS_PER_BATCH_HOST_SEAT = 16`) and adaptive selector `default_max_tokens_for_context(max_context, overhead_tokens=0)` (returning `65_536` when context leaves at least `32_768` room with positive overhead or `12_288` with zero overhead, else `16_384`) — imported by rank-2 `models.curation_pipeline.profiles` so the kernel never imports `models.curation_pipeline` (`_agentic_settings_core` still imports `canonical_role` from `models.role_identity`) — plus closed field vocabularies (`KNOWN_CURATOR_PIPELINE_FIELDS`, `KNOWN_CURATOR_PROFILE_FIELDS` including `maxTokens`, `maxItemsPerBatch`, and `structuredOutput` on `openai_compatible`), kernel-local frozen dataclasses (`CuratorProfileSettings` with `reuse_session: bool = True`, `max_tokens: int | None = None`, `max_items_per_batch: int | None = None`, `structured_output: str = DEFAULT_STRUCTURED_OUTPUT`, and `effective_max_tokens`; `KernelCuratorPipelineSettings`), and `AgenticSettings.curator_pipeline`. `KNOWN_ROLE_KNOB_FIELDS` and `default_agentic_settings_seed()` stay untouched. `_require_string` rejects empty or whitespace-only strings (`not raw.strip()`).

- `AgenticSettingsError`
- `LoopComplexity`
- `LoopDefaults`
- `LoopSettings`
- `RoleKnobs`
- `ConcurrencySettings`
- `QualityGateSettings` (optional `orchestration.qualityGate.memoryCapBytes` and user-layer-only `orchestration.qualityGate.masterFullCheck: bool = False`; absent `memoryCapBytes` means host-managed RAM and swap; no `executor` field -- the profile owns the adapter)
- `AgenticSettings`
- `agentic_settings_path`
- `default_agentic_settings_seed`
- `default_agentic_settings_seed_text`
- `merge_settings`
- `_refuse_unknown`
- `_require_object`
- `_require_string`
- `_require_positive_int`
- `_require_harness_id`

### Role Runtime and Scope

RoleKnobs carries optional service_tier. resolved_role_knobs merges tier independently of harness/model/effort, so a lower-level model or effort does not erase a role/altitude tier. Legacy role launch/session fields remain accepted-unused; the independent tier/default facts here are not execution-argument authority. RoleKnobs also carries `mode`, `feature_values` and `notes` with per-choice `origins`: `NON_PERMISSION_FEATURES` (`service_tier`, `fast_mode`) marks speed authority while unknown features carry permission authority until classified, `role_feature_values` retains the configured tier spelling. Fresh catalog resolution, rather than settings parsing, matches IDs then labels without case when the offering is known. `agentic_settings_path` names the repository-local file only; `user_agentic_settings_path` and `require_user_agentic_settings_path` resolve and guard the single user file.


## Quality-Gate Settings

The module owns the `orchestration.qualityGate` family:
`KNOWN_QUALITY_GATE_FIELDS` contains `memoryCapBytes` and `masterFullCheck`; the frozen `QualityGateSettings` model uses `None` for the adapter-runtime-managed `memory_cap_bytes` default and `False` for `master_full_check`; and the generated settings seed deliberately omits the family. An explicit positive
integer remains available for a constrained full-gate run, and `masterFullCheck` is user-layer only. Unknown keys fail loud through
the shared `_refuse_unknown` machinery exactly like every other orchestration
family.

## Invariants And Boundaries

- The card mirrors the source file one-to-one at `mcp/src/agents_remember/kernel/_agentic_settings_core.py`.

## Current Contract — Scoped Launch And Settings Changes

KNOWN_ROLE_LAUNCH_FIELDS isolates the ordinary launch fields; KNOWN_ROLE_KNOB_FIELDS adds stepUp only at the outer role row. RoleKnobs carries optional RoleStepUp(choices, after_tries, source, key); nesting is a parser refusal, not another escalation ladder.

require_distinct_step_up rejects an effective no-op alternative after role/spawn scope using the stated feature/tier values; it performs no fast/priority alias normalization. It compares stated ordinary fields, effective features and tier; it does not validate the host’s offered model/mode/features.

resolved_role_knobs preserves normal flat/per-level field and feature/origin merges and inherits/replaces step_up as an alternative object. It validates distinctness both without an altitude override and after effective merging, so an altitude may not turn an inherited alternative into the role’s own choices.

Only completed failing code review rounds count for Worker; only completed failing memory review rounds count for Curator. Record-only checks of the unchanged candidate do not add a try; no legacy mixed-code row is reinterpreted as a Curator round. The optional user alternative defaults to afterTries=3 for these roles, not to extra review authority.

Existing review maxRounds, roleMessageLimit, landing timeout, optional profile-owned quality memory cap, user-settings location guard and active-versus-unused key vocabulary remain independent.


Defines synthetic `CURATOR_PIPELINE_HARNESS = 'curator-pipeline'` (never in `HARNESS_IDS`), admitted by `_require_harness_id` only when `allow_curator_pipeline=True` on user-layer `roles.curator.harness` or `rolesPerLevel.*.curator.harness`. In `resolved_role_knobs`, a curator override resolving `curator-pipeline` isolates its choices without inheriting unrelated host role fields.

## Evidence


- Separate ordinary launch vocabulary from outer stepUp. [3]


- Typed alternative has choices, count and provenance. [4]

- No-op validation compares the effective stated feature and tier values without a local fast/priority alias. [5]

- Effective flat/altitude merge rechecks distinctness. [6]

- Test source checks no-op alternatives from altitude or equal effective values; host-offered spelling is resolved at launch. [7]



- Three is the counted-role threshold default, not a new review budget. [8]



- Worker and Curator read independent persisted lanes. [9]


- Only recorded rounds ending with findings in the role’s kind count. [10]


### Repo-Internal References

The module's own top-level surface is listed in Code Commentary; no cross-file citation rows are needed for this split module.

### Runtime Source References


- `RoleKnobs` holds one role's frozen knob overrides; `None` means the role-file default. [1]

- `AgenticSettings` is the merged, typed agentic settings value for one read (global <- local). [2]

## Quality Executor Ownership

Quality settings carry no executor field: the one adopted acceptance
adapter comes from the repository's certification profile. Optional resource policy configures the
graph; agentic settings cannot select or constrain a second runner.

## Dagger Resource Ownership

Executor identity belongs to the repository certification profile, not to these agentic settings. This module declares an optional positive memory cap; its omitted value is runtime-managed. The adapter runtime and fallback policy are owned outside this module.

## Review Budget And Loop Defaults

The review budget uses the settings number `orchestration.loops.defaults.maxRounds`. `DEFAULT_LOOP_MAX_ROUNDS` is the fallback used by `LoopDefaults` and the reference seed when no number is named. Any positive whole number is accepted by the parser. The settings/transition owners, not role prose, determine the number in force. `DEFAULT_LOOP_PER_LEVEL` seeds only `leaf` (`scored`) and `master` (`seam-required`); `portfolio` remains a known loop level with no default posture.

- The nine known roles and the removed role names kept as inert keys [12]
- Per-level loop defaults name only leaf and master [13]
- Unused-key report names removed role rows and a portfolio strategist posture [14]


- `CAPABILITY_IDS` names the non-seat capabilities that carry a launch block (`review-presenter`): their choices live under `orchestration.roles.<capability>` with the same per-field provenance and refusal rules as a seat, while the capsule, dispatch and level tables stay seat-only. [11]

- Single-owned curated-pipeline default constants (including adaptive `DEFAULT_MAX_TOKENS = 65_536` / `DEFAULT_SMALL_CONTEXT_MAX_TOKENS = 16_384` via `default_max_tokens_for_context` and `STRUCTURED_OUTPUT_MODES` / `DEFAULT_STRUCTURED_OUTPUT`), closed profile vocabularies (`structuredOutput`), and kernel-local `CuratorProfileSettings` (`reuse_session=True`, `max_items_per_batch`, `structured_output`, `effective_max_tokens`) / `KernelCuratorPipelineSettings` dataclasses hang off `AgenticSettings.curator_pipeline` without importing `models.curation_pipeline`. [15]

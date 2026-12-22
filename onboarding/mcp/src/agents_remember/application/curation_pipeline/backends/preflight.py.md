# mcp/src/agents_remember/application/curation_pipeline/backends/preflight.py

## Governing Overview

[Application overview](../../overview.md)

## Purpose

Owns exact case-sensitive `orchestration.curatorPipeline` profile resolution, pre-mutation Claude-only `host_seat` `serverExclusion` verification on pinned Paseo, OpenAI-compatible structured-output capability probing, and the read-only `agents-remember curate --check` pre-flight report.

## Code Commentary

`resolve_profile_name` matches explicit profile names or `defaultProfile` strictly by exact profile ID (supporting `infer_sole=True` only when requested and never fuzzy-matching or substituting another profile on outage). `SUPPORTED_HOST_SEAT_HARNESS` reads `agent_binding.exclusion_supported_harness()`, and `unsupported_host_seat_reason` delegates refusal wording to `agent_binding.unsupported_host_seat_exclusion_reason` with `pinned_paseo_version()` (`PASEO_VERSION`) so preflight keeps no raw harness literal outside the `RULE6_MODULES` owner. `host_seat_exclusion_error` and `verify_host_seat_preflight` refuse any `host_seat` harness other than `SUPPORTED_HOST_SEAT_HARNESS` and probe `HostPort.build_launch` plus `keeps_tool_copy_out` before any seat or memory mutation. `probe_openai_structured_output` validates `structuredOutput` against `STRUCTURED_OUTPUT_MODES` and, when `probe_live=True` and mode is not `"none"`, posts a minimal `{"ok": true}` completion probe to `<baseUrl>/chat/completions`, validating HTTP 200 chat-completion shape (`choices[0].message.content`), redacting configured API secrets before `extract_json` and before clipping, requiring an extracted JSON dict whose `ok` member is Boolean `True` (extra keys and a single outer Markdown fence can pass, while non-boolean values such as `1` fail), detecting `finish_reason == "length"` (`reasoning_exhausted_tokens`) and HTTP-400 context overflow (`prompt_budget_exceeded`), and probing the explicit `json_schema` -> `json_object` fallback on HTTP-400 schema rejection. `run_profile_preflight` produces `ar-curate-check/v1`, verifying user settings sources, `compute_prompt_budget` (using `profile.effective_max_tokens`), either Claude exclusion plus `HostPort.configured_host`/`read_role_profiles` for `host_seat` or `GET <baseUrl>/models` (redacting API secrets) followed by `probe_openai_structured_output` (`checks["structuredOutput"]`) for `openai_compatible`.

## Relationships

Called by [factory.py](factory.py.md) (`resolve_profile_name`, `verify_host_seat_preflight` at `factory.py:71`), [curate.py](../../../cli/curate.py.md) (`run_profile_preflight`), [options.py](../../../cli/pipeline/options.py.md) (`host_seat_exclusion_error` at `:51` and `resolve_profile_name` at `:82`), and [dispatch.py](../../../cli/pipeline/dispatch.py.md) (`resolve_profile_name` at `:83`, delegating to `options.profile_validation_error` at `:91`). Reads `PASEO_VERSION` from `kernel/primitives/paseo_host_contract.py`, `STRUCTURED_OUTPUT_MODES` from `kernel/_agentic_settings_core.py`, `compute_prompt_budget` from `token_gate.py`, `extract_json` from `json_extract.py`, and HTTP-400 error classifiers from `openai_compat.py`.

## Evidence

- Enforces exact profile ID matching and delegates `host_seat` exclusion harness lookup and refusal wording to `agent_binding` with the pinned Paseo version. [1]
- Verifies `serverExclusion` through `HostPort.build_launch` and `keeps_tool_copy_out` before mutation, probes OpenAI-compatible `structuredOutput` capability with HTTP-400 `json_schema`->`json_object` fallback (checking HTTP 200 chat-completion shape and an extracted JSON dict with Boolean `ok` is `True` while redacting API secrets before extraction and clipping), and runs read-only `ar-curate-check/v1` pre-flight checks for `host_seat` and `openai_compatible` profiles. [2]

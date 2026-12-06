# mcp/tests/test_mcp_build_staleness.py

## Governing Overview

[overview](overview.md)

## Purpose

Proves that an installed MCP server whose loaded build is stale refuses the declared publication operations before their handler runs while reads, messages, planning calls, dry runs and unknown tool names keep answering with the stale reading attached, and proves that mixed-version lazy-import failures (`ImportError` and `LazyToolLookupError`) on stale installed or checkout builds recover with structured `server-build-stale` refusals that emit `"Nothing was published or changed"` with retry advice only for pre-handler, lazy-lookup, or read-only/non-writing calls and warn fail-safely to verify and reconcile possible partial side effects when a mutating handler had already started, while non-stale errors and unrelated `AttributeError`s re-raise unmodified.

## Code Commentary

The module patches `agents_remember.mcp.server.build_currentness` with a fixed `installed`/`stale` reading carrying two distinct digests, then calls tools registered on a real `AgentsRememberMCP` instance, once over the in-memory MCP client transport and otherwise through `call_tool`. A stale publication answers `ok: false` with code `server-build-stale`, both digests, the restart-or-reconnect remedy and the `buildCurrentness` payload, and the handler is never entered; the same call with `dry_run: true` enters the handler and carries the stale annotation. The publication set is checked from both sides through `is_stale_build_write`: `knowledge_write` counts only with `commit: true`, `curator_coherence` only for `action: publish`, `citation_fix` not in `poll` mode, and every `task_doc` operation except `linkage_report` and except a dry run. A non-publication call answers under a stale, absent or `unknown` reading, and only the stale reading adds the annotation.

Two answer-shaping cases sit beside the gate: the stale annotation survives the overflow short form within a 400-token bound, and a `runtime_install` dry-run preview with 50 host actions keeps all of them in the call's named log rather than a `reportPath`. Another case shows `run_runtime_install` planning the dashboard with `plan_running_dashboard` on a dry run (never `ensure_running_dashboard`) and, on a real run, reporting a failed dashboard restart as `ok: false` with its detail and pid, and `test_an_import_refusal_without_a_cause_is_punctuated_and_warns_by_default` directly checks that `stale_build_import_refusal(..., error=None)` closes the sentence cleanly without a dangling colon and defaults fail-safely to the partial-side-effects warning. Builds, installs and the dashboard are fakes; no live server restarts.

`StaleImportRecoveryTests` constructs servers with `enforce_read_only_marks=True` so read tools carry production read-only annotations and mutating tools do not, and exercises mixed-version lazy-import recovery through `AgentsRememberMCP.call_tool`: stale sync reads (for both standalone and `seat server` serving ways) and stale async reads, a lazy `task_doc_tools` import failure inside `is_stale_build_write`, typed `LazyToolLookupError(AttributeError)` from `registration/lazy.py` and its stale dispatch refusal on both read and mutating (`role_start`) tools (all keeping `"Nothing was published or changed"` and safe retry advice), entered sync and async mutating handlers (`role_start`) on stale installed own/seat servers and changed editable checkouts (warning that partial side effects may have occurred and instructing verifying and reconciling state before retrying without `"Nothing was published or changed"`, `"before publishing changes"`, or `"call the tool again"`), an editable checkout read inside the 30 s digest cache window (where `build_currentness()` returns `None` and the cached reading still says `current`), unmodified re-raise for both failure types on `current` and `unknown` readings, unmodified re-raise of unrelated runtime `AttributeError` on a stale build, and `call_tool` `finally:` cleanup surviving a stale `heap_diag` `ImportError`.

## Evidence

- Every declared publication refuses before its handler with both digests and the remedy; its dry run answers [2]

- Reads, messages, planning calls and unknown tools are not publication; unknown or absent readings add no annotation [3]

- Every task-document operation except `linkage_report` and dry runs is publication [4]
- A runtime-install preview keeps every host action in its named log [5]
- The stale annotation survives answer overflow [6]
- The publication predicate under test [8]

- A stale refusal emits compact single-line JSON text without `structured_content` over the real MCP transport and the handler is not entered. [1]

- Runtime install previews the dashboard without restarting it and reports a failed restart [7]
- `StaleImportRecoveryTests` uses production read-only marks (`enforce_read_only_marks=True`) and proves stale pre-handler, `LazyToolLookupError` (read and mutating), and read-only failures emit `"Nothing was published or changed"` with retry advice while entered mutating handlers (sync/async, installed own/seat server and changed checkout) warn to verify and reconcile possible partial side effects, current/unknown failures and unrelated `AttributeError`s re-raise, and `heap_diag` cleanup survives `ImportError`. [9]
- `test_an_import_refusal_without_a_cause_is_punctuated_and_warns_by_default` proves `stale_build_import_refusal(..., error=None)` closes cleanly without a dangling colon and defaults fail-safely to the partial-side-effects warning. [10]

# mcp/tests/test_settings_http_api.py

## Governing Overview

overview.md

## Purpose

`test_settings_http_api.py` (260715-CFGUI-L1) pins the Dashboard Settings HTTP surface end to end: the four loopback routes exist only on a live dashboard, every settings response carries `Cache-Control: no-store`, installation secrets never leave the backend, and an offline host refuses a save before any permission change.

The cases are integration-lane members (`mcp/tests/test-evidence-lanes.toml`). The lifecycle catalog declares this module as an exact consumer on three artifact rows. Lane membership and dependency ownership are selection metadata, not execution evidence; this card records source inspection, not a test run.

## Code Commentary

Eight cases drive the routes through `fastapi.testclient.TestClient` over `_guarded_app`, which composes the production `RefuseCrossOriginWrites` and `RefuseForeignHosts` middleware with `register_settings_routes` bound to an injected host adapter. Two cases bypass the client and drive the ASGI scope directly, because they need a chunked request stream or a mid-request disconnect.

### Logic

**Fixtures and doubles.** `_runtime_config` writes an installation JSON whose `paseoRuntime` block carries a provider `command`, `headers`, `env` values, an `internalSecret`, and an undocumented top-level secret, plus a `demo-repo` repository with its own `system/settings.json`. `_FakeHostAdapter` is an in-memory `SettingsHostPort` double that records `catalog_calls` and `liveness_calls` and can be forced offline. `_same_origin_headers` supplies the positive same-origin proof plus the runtime UI token. `_unlock_if_exists` restores writable modes after a case closes the settings folder.

**Guards and redaction.** `test_http_security_guards_token_issuance_redaction_and_repo_provenance` asserts a foreign `Host` is refused by `RefuseForeignHosts`; a headerless `GET /api/settings/state` returns 200 with `writeToken` null and `Cache-Control: no-store`; none of the six planted secrets appears anywhere in the raw response text; `appSettings.redacted` is true and the provider entry exposes only sorted `envKeys`; an unknown repo id is 400 `unknown-repository`; and a positive same-origin GET mints a write token of at least 32 characters while reporting the repo override `orchestration.roles.reviewer.effort` and the host profile `prof-worker`. The save guard matrix then refuses missing origin headers, `Origin: null`, cross-site `Sec-Fetch-Site`, and a wrong token (all 403), a non-JSON `Content-Type` (415), and a body over 256 KiB (413).

**Offline gate.** `test_host_offline_server_gate_refuses_save_before_any_chmod` closes the settings file at 0o444 inside a 0o555 folder, spies on `os.chmod` and `os.fchmod`, and asserts the save returns 503 `settings-host-offline` with an empty spy list and unchanged bytes: the host gate is evaluated before any permission change.

**Mount policy.** `test_simulation_and_replay_modes_never_mount_settings_routes` asserts `create_app` with a `ProjectionReplay` returns 404 for both a settings GET and a settings POST, and that `dashboard._build_app` under `--sim` omits all four settings paths while the live build mounts `/api/settings/state`, `/api/settings/catalog`, `/api/settings/user/validate`, and `/api/settings/user`.

**Catalog policy.** `test_catalog_validation_policy_and_dependent_clears` keeps an untouched unlisted legacy model as a non-blocking `model-not-offered` warning alongside a `mode-unlisted-passthrough` warning, refuses a newly set unlisted model as a catalog error, emits dependent clears for `model`, `effort`, and `serviceTier` on a claude-to-codex harness switch, honors `savedOnly` (recording `(True, False)` on the adapter), returns selected-model options, and answers 409 `launchInProgress` with a no-store header while the role-launch dispatch lock is held.

**Disconnect reaping.** `test_catalog_endpoint_disconnect_cancels_and_reaps_bridge` installs a bridge node that prints a catalog reply, records its pid, and then sleeps; driving the ASGI scope with an `http.disconnect` after the request is sent yields `CLIENT_CLOSED_REQUEST` with an empty body, the bridge pid is gone, the bridge never finished, and the saved catalog bytes are untouched.

**Round trip.** `test_save_to_next_role_launch_resolution_round_trip` saves harness, model, effort, and service tier in one request against a closed file, asserts 200 with `protectionRestoreError` null and the folder still at 0o555 and the file at 0o444, then resolves the next role launch through `host_free_role_defaults` and `resolve_agent_selection` and observes codex, gpt-5, high, and `service_tier == fast` without a restart, with the `$comment` key preserved. A stale etag on the following save returns 409 carrying the fresh state etag.

**Real adapter.** `test_real_paseo_adapter_saved_only_filtering_offline_and_host_seat_exclusion` uses `started_runtime` and a bridge that raises on any call: `savedOnly` makes zero bridge calls, filters `antigravity` and `ar-curator-observer`, appends `curator-pipeline`, and reports `hostOnline` false; a `HostCallFailure` on `runtime_server_id` degrades liveness to offline with the detail text, and a `HostCallFailure` on `read_catalog` falls back to the saved catalog with the error preserved; a candidate `host_seat` profile naming harness `codex` is refused with `host-seat-exclusion-refused`.

**Chunked ceiling.** `test_chunked_stream_body_over_256kib_is_refused_with_413` streams 280 KiB in three chunks through the ASGI scope and asserts the response status is 413, so the ceiling holds without a `Content-Length` header.

### Conventions

- Every case isolates `XDG_STATE_HOME` under `tmp_path` through the autouse `_isolated_state_home` fixture, so the external settings lock and the catalog store live in temporary state.
- The two cases that need a real host use `started_runtime` from `test_paseo_bridge` and monkeypatch the bridge node or bridge call; the rest run against `_FakeHostAdapter`.
- Assertions are made on operator-visible payloads and on filesystem mode bits and bytes. The only call records are the `chmod`/`fchmod` spies and `catalog_calls`, which prove an absence of work rather than a count of work.
- Oversized-body and disconnect cases drive the ASGI scope directly rather than `TestClient`, because they need a chunked stream or a mid-request disconnect.

### Invariants And Boundaries

- The cases pin what the settings surface makes impossible, not a new capability: a secret cannot leave the backend through the allowlisted projection, a save cannot precede a live-host check, and settings routes cannot exist in replay or simulation.
- The offline case exists so the 503 refusal cannot be read as a partial write; the bytes and the folder mode are re-checked after the refusal.
- These are focused development cases over disposable coordination state. They are behaviour evidence for one HTTP surface, not full-suite certification or independent review, and this card records source inspection, not a test run.

## Evidence




- The integration lane selects mcp/tests/test_settings_http_api.py; membership selects evidence and establishes no invocation. [1]








- The lifecycle catalog declares this module as an exact consumer on three artifact rows; the dependency-ownership reader consumes that catalog for selection. [2]






- The installation JSON whose paseoRuntime command, headers, env values, internalSecret and undocumented top-level secret must never surface in a settings response. [3]
- The in-memory SettingsHostPort double that records catalog calls and liveness and can be forced offline. [4]
- Foreign Host refusal, headerless state with a null write token and no-store, the six-secret redaction assertions, and the save guard matrix. [5]
- The offline host gate refuses a save with 503 settings-host-offline before any chmod or fchmod call and leaves the bytes unchanged. [6]
- Replay and --sim dashboard builds never mount the four settings routes; the live build mounts all of them. [7]
- Catalog validation policy: an untouched unlisted model warns, a newly set unlisted model errors, and a harness switch emits dependent clears. [8]
- A client disconnect cancels the catalog request and reaps the bridge process without touching the saved catalog. [9]
- Saved choices are observed by the next role-launch resolution without a restart, preserved deferred keys are disclosed read-only, and a stale etag returns 409 with the fresh state. [10]
- The real Paseo adapter filters unoffered providers, appends curator-pipeline, degrades on HostCallFailure, and refuses a host_seat candidate profile. [11]
- A chunked stream body over 256 KiB is refused with 413 without a Content-Length header. [12]

- The route registration and the four live-only endpoints the cases drive. [13]
- The same-origin proof, runtime UI token, Content-Type and bounded-body guards behind the 403, 415 and 413 refusals. [14]

- The service that locks, verifies live host reachability, validates strictly, and atomically writes. [15]
- The replay-mode flag that keeps settings routes off replay and simulation apps. [16]

### Docs References

No Domain Documentation source is configured for this repository; the proving evidence is this repository's own settings service, its route guards, and the operator-visible HTTP payloads they emit.

No external source is required for this repository-owned settings surface.

### Repo-Internal References

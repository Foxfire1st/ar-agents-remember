# mcp/src/agents_remember/cli/settings/guards.py

## Governing Overview

../../../overview.md

## Purpose

This module owns the HTTP transport guards that every settings endpoint passes through before any settings state is read or written. It proves positive same-origin browser intent, mints and checks one runtime UI write token per live dashboard instance, requires `Content-Type: application/json`, enforces a hard request-body byte ceiling while streaming, and stamps every settings response with `Cache-Control: no-store`. It is a pure transport concern: no settings document, catalog, or filesystem permission is touched here.

## Code Commentary

`ensure_settings_ui_token(app)` mints one 256-bit `secrets.token_urlsafe(32)` token per live dashboard instance and stores it only on `app.state.settings_ui_token`; a repeated call returns the existing token, so the token is process-local and never persisted to disk or to the settings file.

`is_positive_same_origin(request)` delegates to `_same_origin_refusal_reason(scope)`, which requires a `Host` header and then branches on `Sec-Fetch-Site`: when present it must be `same-origin` and any present `Origin` must equal this dashboard origin (and must not be `null`); when absent, an exact matching `Origin` is required. Missing headers, `Origin: null`, and cross-site or foreign-origin values are refused with a named reason string (`missing-host`, `cross-site:<site>`, `origin-mismatch`, `missing-origin-headers`, `null-origin`, `foreign-origin`).

`require_settings_write_guards(request, app)` composes the three write gates in order — same-origin proof, `application/json` media type (parameters after `;` are tolerated), and constant-time `hmac.compare_digest` token comparison against the runtime token — and returns the expected token so the caller can hand it to the service layer. Each refusal is a typed `SettingsGuardError` carrying an explicit HTTP status and error code (`settings-origin-refused` 403, `settings-content-type-refused` 415, `settings-token-refused` 403).

`read_bounded_json(request, max_bytes=SETTINGS_MAX_BODY_BYTES)` checks a declared `Content-Length` first, then accumulates streamed chunks and aborts as soon as the running total exceeds the ceiling, so a chunked body over 256 KiB is refused without being fully buffered. An empty body decodes to `{}`; invalid UTF-8 or invalid JSON is refused as `settings-invalid-json`.

`no_store_json(payload, status_code=200)` is the single response constructor that attaches `NO_STORE_HEADERS`, so guard errors, service errors, and success payloads all share the same no-caching posture.

## Invariants And Boundaries

- The UI token lives in memory only, per live dashboard instance; it is never written to the settings file or to any durable store.
- Same-origin proof is positive, not permissive: absent `Sec-Fetch-Site` and absent `Origin` are both refusals, and `Origin: null` is refused.
- Token comparison is constant-time (`hmac.compare_digest`); a missing or wrong token is a single 403 refusal.
- The body ceiling is enforced while streaming, not only from the declared `Content-Length`, so chunked oversize bodies are refused with 413.
- Every settings response, including refusals, carries `Cache-Control: no-store`.
- Guards raise typed `SettingsGuardError` with explicit status and code; they never swallow an unexpected exception into a generic failure.

## Evidence

- `is_positive_same_origin` and `_same_origin_refusal_reason` require a `Host` header plus matching `Sec-Fetch-Site`/`Origin` and name each refusal reason.
- `require_settings_write_guards` enforces same-origin, JSON Content-Type, and the runtime UI token in one typed refusal path.
- `ensure_settings_ui_token` mints one 256-bit token per live dashboard instance and keeps it in memory only.
- `read_bounded_json` enforces the 256 KiB ceiling on both declared and streamed bodies before JSON parsing.
- `no_store_json` attaches mandatory `Cache-Control: no-store` to every settings response.
- The HTTP integration suite exercises the full guard matrix, token issuance, redaction, and the chunked oversize 413 refusal.
- Same-origin proof requires a Host header and a matching Sec-Fetch-Site/Origin pair, with each refusal reason named. [1]
- Write guards enforce positive same-origin, JSON Content-Type, and constant-time comparison of the runtime UI token. [2]
- One 256-bit UI token is minted per live dashboard instance and held only in app state. [3]
- The 256 KiB body ceiling is enforced on declared and streamed bodies before JSON parsing. [4]
- Every settings response carries Cache-Control: no-store. [5]

- The HTTP suite covers the guard matrix, token issuance, secret redaction, and the chunked oversize 413 refusal. [6]

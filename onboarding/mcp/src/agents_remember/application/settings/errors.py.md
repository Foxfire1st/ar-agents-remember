# Typed Settings Service Errors

## Governing Overview

onboarding/overview.md

## What this file owns

`SettingsServiceError` extends `AgentsRememberError` and is the single typed refusal raised across the application settings layer. It carries an explicit `status_code`, a stable machine-readable `code`, a human `detail`, and an optional `payload` dictionary that defaults to an empty mapping so callers can always merge extra fields without a None check.

## Why it matters

Because the code and status are structured rather than parsed from a message, the HTTP route layer can render a consistent JSON error body and the service layer can attach context such as `currentEtag` on an etag mismatch or a fresh state snapshot on a concurrent modification. Callers therefore branch on `error.code` instead of matching on message text.

## Evidence

- SettingsServiceError carries an explicit status code, stable code, detail, and an always-present payload mapping. [1]

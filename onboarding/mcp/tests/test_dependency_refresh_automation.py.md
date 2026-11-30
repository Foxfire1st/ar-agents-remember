# mcp/tests/test_dependency_refresh_automation.py

## Governing Overview

[MCP tests overview](overview.md)

## Purpose

Guard the declared dependency policy and its refresh automation: a declaration is a range, the exact pins are the documented exceptions, and both refresh paths can run.

## Code Commentary

The module reads the manifests, `.github/renovate.json5`, `.github/workflows/dependency-refresh.yml`, the Dagger quality module and the certification profile. Its cases require the Docker manager's regex to match the module and the profile; the module's `PLAYWRIGHT_IMAGE` and the profile's `imageReference`, `imageDigest` and `node-playwright-*` identities to agree; every label the fallback uses to be created by it; the host package rule to disable only ordinary update types while global lockfile maintenance stays enabled; the OSV reusable workflow to be pinned by a commit digest; the declared Python and npm constraints to be ranges outside `dagger-io==0.21.12` and `@getpaseo/plugin:0.16.2`; and the policy page to name every exact carrier it keeps. A separate case reads the profile's image tag and the dashboard lock's `@playwright/test` version and fails when they disagree.

## Evidence

- The Docker manager's regex matches both the module's and the profile's Playwright image and digest. [1]
- The profile's image reference, digests and node Playwright identities agree with one image. [2]
- The module's `PLAYWRIGHT_IMAGE` equals the profile's reference, digests and node identities, so a one-carrier move fails. [3]
- Every label the fallback uses is created by the fallback. [4]
- The host contract rule disables only ordinary update types and leaves lockfile maintenance enabled. [5]
- The OSV reusable workflow is pinned by a 40-character commit digest naming v2.7.1. [6]
- Declared Python and npm constraints are ranges outside the two documented exact pins. [7]
- The policy names every exact carrier it keeps. [8]

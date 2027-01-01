# CONTRIBUTING.md

## Governing Overview

[Area overview](overview.md)

## Purpose

This guide describes the repository layout, development setup, checks and pull request procedure.

## Code Commentary

- The `What the repository holds` table enumerates `mcp/src/agents_remember/package_data/` contents including `citations/` (locked tree-sitter language catalog and query files) and `verification/` (pinned formal-verification toolchain manifest).
- The `Development environment` section documents all four steps of `scripts/bootstrap-mcp-venv.sh` (including step 4 `mcp/.venv/bin/agents-remember languages warm --repo` outside the virtual-environment transaction) along with `--replace` and `--ensure`.
- A `Dependencies and lock refresh` section states the rule: a declared dependency is a range and a lockfile is exact. It points to `docs/dependency-policy.md` for the documented exact-pin exceptions and the two refresh paths, and it tells a contributor to regenerate the affected lock (`uv lock`, or `npm install --package-lock-only`) after a declaration change instead of editing the lock by hand.

## Evidence

- This guide describes the repository layout, development setup, checks and pull request procedure. [1]

- The guide states the declared-range and exact-lock rule, points to the dependency policy for the exceptions and refresh paths, and names the lock regeneration commands. [3]

- The package-data table lists `citations/` and `verification/`, and the development-environment section documents all four steps of `scripts/bootstrap-mcp-venv.sh` (including post-transaction `agents-remember languages warm --repo`) plus `--replace` and `--ensure`. [4]

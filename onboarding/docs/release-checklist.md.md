# docs/release-checklist.md

## Governing Overview

[Area overview](../overview.md)

## Purpose

The release checklist describes package verification and publication, including the mcp version tag that starts it, and carries a dependency check block for the declared-range rule and the lock refresh paths.

## Evidence

- The release checklist describes package verification and publication, including the mcp version tag that starts it. [1]

- The release checklist carries a dependency check block: no exact pin outside the exceptions, locks refreshed inside their ranges, the Renovate configuration or the fallback workflow named, and `uv lock --check`, `npm ci` and the host-contract check. [2]

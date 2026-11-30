# skills/l-01-agent-lifecycles/core/every-role.md

## Governing Overview

[overview](../overview.md)

## Purpose

Carries the shared standing duties delivered beside a role capsule at launch. Role-qualified lines keep the named audience; unqualified lines state shared working boundaries.

## Code Commentary

The source states compact duties (352 words), grouped under four headings: role and authority, parallel work and waiting, requirements and limits, and evidence and handovers; it carries no unit IDs, and `core/digest-map.json` maps each of its places to the core-file units it draws on. It also states, for every role, the short shared rules on calling AR tools only on `agents-remember-task`, running Git in code/memory roots, removing scratch paths, stopping a process or acting on the live host, refusing unapproved limits, and checking the full population (base-failure proof for pre-existing failures lives in `core/invariants.md` and `criteria/report-verification.md`); Architect and Reviewer lines bind capsule ceilings to `WIRE_TOKEN_CEILINGS` and `COMPILED_CAPSULE_TOKEN_CEILINGS` in `wire_budget.py`. Its presence is distinct from composing the larger core doctrine into the role instruction stream. Delivery selection and placement belong to composition-manifest.json; the digest map records source-unit custody.

For Architect, Orchestrator and Manager, the digest states scope-based `retire_child` authority (Architects cover all scopes, Managers cover their master and leaves, Orchestrators cover their sprint, masters and leaves) and developer delegation for pushes, PRs, releases and `--no-verify`. The waiting line carries the third declaration: after the request, `WAITING FOR <agent>:`, beside the helper and background declarations with their `each ≤3 checks`; AU10.3 holds the role-or-agent-id reading, the absent timed check and the wake on that agent's message.

## Evidence

- The digest states shared and role-qualified duties, including scope-based `retire_child` authority and that a Manager's `WAITING FOR <child>:` or `WAITING FOR developer:` end line declares a named wait for report-sender continuation checks; its source-unit mapping lives in the digest map. [1]

- The manifest describes the shared digest as first-message delivery beside the capsule rather than composition into it. [2]

- Shared rules for Git roots, scratch paths, and live-host operation. [3]
- Shared rules for calling AR tools only on `agents-remember-task`, binding Architect/Reviewer ceilings to `WIRE_TOKEN_CEILINGS` and `COMPILED_CAPSULE_TOKEN_CEILINGS`, and checking the full population. [4]
- `retire_child` applies by role scope (Architect all scopes, Manager master and leaves, Orchestrator sprint, masters and leaves), and pushes, PRs, releases, and `--no-verify` require developer delegation. [5]

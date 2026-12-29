# skills/l-01-agent-lifecycles/reference/knowledge/formal-verification.md

## Governing Overview

[overview](../../overview.md)

## Purpose

Tier-2 formal-verification workflow guide read by Architect, Worker, Curator, and Reviewer before declaring proof obligations or authoring, checking, replaying, or reviewing formal proof records without expanding Turn-0 capsule wire tokens or editing `core/every-role.md`.

## Code Commentary

Defines the formal memory records (`ASM-` under `knowledge/assumptions/`, opaque `.bend` sources under `knowledge/formal-sources/`, `PPK-` under `knowledge/proof-packages/`, and `FCL-` under `knowledge/formal-claims/`), the Architect's `proofRequiredTargets` planning duty (declaring consequential guarantees requiring formal Bend2 proofs on leaf `task_doc` for Workflow A or unchanged-code Workflow B and recording Developer-authorized scoped `FormalException`s when waiving a proof gate), and the six server-computed guarantee statuses (`verified`, `stale`, `failed`, `unverified`, `exception`, and `incomplete`, strictly separate from `PRF-` test proofs; `exception` never reports `verified`). Documents Workflow A (proving during development: Worker `workerAssumptions`, Reviewer code-lane `assumptions`, Curator `ASM-`/`.bend`/`agents-remember verification check --negative-control --json`/`PPK-`+`FCL-`, pre-review `memory_quality_check` reporting non-blocking `pending_reviewer_replay` vs strict closeout gate, independent read-only Reviewer replay + semantic correspondence + memory `formalReplay`, and scoped Developer-authorized `FormalException` that reverts to `stale` on drift) and Workflow B (later proof from saved memory on unchanged code reusing `not-required-no-code-change` without fake code edits or forged code-PASS, logging discoveries via ordinary `WKN-`/`INC-`/`ASM-`/`DEC-` records and `role_message`). Explains premise-change reopening even while `.bend` still checks and the guided-pipeline read-only preflight refusal triggers routing formal leaves to a full-capability Curator.

## Relationships

Registered as `knowledge/formal-verification` (`step_detail: true`, `injected: false`) in `skills/l-01-agent-lifecycles/composition-manifest.json`, linked from `roles/architect.md`, `roles/worker.md`, `roles/curator.md`, and `roles/reviewer.md`, and mirrored byte-identically into `mcp/src/agents_remember/package_data/runtime/skills/l-01-agent-lifecycles/reference/knowledge/formal-verification.md` by `scripts/renew-instructions.py`.

## Evidence

- Defines formal record kinds (`ASM-`, `PPK-`, `FCL-`, opaque `knowledge/formal-sources/`), Architect `proofRequiredTargets`/`FormalException` duties, Workflow A (in-development proving), Workflow B (later proof via `not-required-no-code-change`), premise reopening, and guided-pipeline preflight refusal. [1]
- Registered as a non-injected `step_detail` reference for Architect, Worker, Curator, and Reviewer in the composition manifest. [2]

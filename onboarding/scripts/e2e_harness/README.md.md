# README.md

## Current A8 source account

The retained README documents run_fresh_user.py on the host, its requested reports/work-root paths and fresh-user-acceptance/run.json transcript, dev/main fixtures, scenario stages, recorder and blocked-step reporting. Its old ambient Codex/Dagger/model/tmux/replication operator account is historical, not this entry point. The README calls the fixture clean-room isolation a requirement; this curation does not independently verify isolation, run the acceptance or count blocked outcomes. The entry source writes the transcript at the supplied report destination and derives exit failure from non-passed invariants/checkpoints.

- The current README documents the fresh-user host entry, fixtures, scenario, recorder and distinction between shape tests and acceptance. [7]

- The current host main writes fresh-user-acceptance/run.json under the supplied reports destination and derives failure from invariant/checkpoint statuses. [8]

## Historical original source account — retained, not authority for removed behavior


## Governing Overview

[Ambient Role-Chat E2E Harness](overview.md)

## Purpose

Explains the clean-room E2E's real-versus-scripted boundary, exact Codex version, model-provider
choice, security containment, production-starter preservation, applicability, replication count,
retry count, same-seat idempotency call, negative sentinels, and cleanup-evidence contract.
It also documents the single fixture-owned tmux namespace shared across Codex, candidate MCP,
liveness, and teardown.

## Code Commentary

### Logic

The document is the operator entry point rather than executable code. It directs readers to
`run.py` and `selection.py`, states that real Codex and candidate MCP behavior remain live, and
limits scripting to deterministic model-side function choices.
It names the dynamic `TMUX_TMPDIR` forwarding contract and server-scoped `exit-empty` setting that
make the clean-room process boundary truthful.

The committed Codex production registration forwards `AR_HOSTED_SESSION_ID` and `AR_SPAWN_ROLE`
into its MCP subprocess while launching `uvx --refresh-package agents-remember-mcp
agents-remember-mcp@latest` (`.codex/config.toml:1-10`). This released-package launch does not
identify a source candidate. The separate candidate runtime exposes its actual source digest,
interpreter and package root through `serving/build_info.py`; a package version alone cannot
establish that candidate identity. This distinction does not assert that the deleted public-surface
conformance suite still runs or supplies coverage.

### Conventions

Version pins and security choices are stated together with their scope. Fixture-only authority is
never presented as a production runtime setting.

### Invariants And Boundaries

- Production starters retain their release-updating `uvx ... @latest` behavior.
- Codex 0.172.0 is the acceptance pin, not a production starter pin. [9]
- The clean room is credential-free and network-bounded despite the inner client's permissive MCP
  approval settings.
- Both modes use the same entry point, two fresh replications, and zero retries.
- One repeated ambient dispatch is an idempotency assertion, not a failure retry; controlled live-
  schema mutations must fail through the canonical validator.
- Cleanup errors remain secondary evidence and still fail the teardown checkpoint.
- Candidate MCP processes, role sessions, probes, and cleanup must share the exact fixture
  `TMUX_TMPDIR`; the temporary anchor may disappear only after server-scoped `exit-empty` is off.

### Todos

None.



## Evidence

### Docs References

No Domain Documentation source is configured; the executed CLI records current runtime evidence.


- The document has the fresh-user acceptance run on the host through the product's own entry points, and records a step that cannot run as blocked with its reason rather than completed. [1]


### Repo-Internal References


- The run reads and writes nothing outside its run root, which is a fresh temporary directory unless --work-root names one. [2]


- Every step records the exact call it made and the real result it got, and a step that cannot run is recorded as blocked with its reason, never as completed. [3]


### Cross-Repo References

No meaningful cross-repository reference applies.


- The document names no sibling repository as implementation authority. [6]

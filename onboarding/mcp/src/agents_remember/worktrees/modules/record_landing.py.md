# mcp/src/agents_remember/worktrees/modules/record_landing.py

## Governing Overview

[Governing route overview](overview.md)

## Purpose

The **pull-request landing route**: record a landing the remote already performed.
`worktree_integrate` lands code by moving refs locally and then records what it moved; when the code
landed through a pull request, AR moved nothing, because `gh pr merge` did. Without this route,
the contract's `integration` cell stays `not-started` for a PR landing — and that is not
cosmetic, because the cell is what `worktree_cleanup` requires before it retires a branch and what
the series abandon guard reads before it lets a master's integration branch go. A PR-merged master
would otherwise look like a master whose work had never left it.

Successful PR recording adds emptyLanding=true for a pair equal to recorded bases; it publishes no Git commits. The recorded result also carries `staleDocuments` (MIK-R124 rule 4): the count of documents the landing made stale and the read that lists them — absent when the landing named no document, while a series master's end keeps `count: 0` when naming inherited debt (`alreadyStale`/`namedOnly`) or post-landing parent repairs (`repairedOnParent`) — computed from the recorded landed memory commit with `master_end` set and `document_base` resolved by `master_document_base` for a final series recording (`checkpoint=False`, while `checkpoint=True` passes `master_end=False` and `document_base=None`), so a final recorded master landing examines every document against the standing base and an ordinary or checkpointed recording only those its change can move. After recording a final PR landing, `record_landing_result` runs an advisory `briefs/` refresh through `refresh_recorded_landing_memory_briefs` for the recorded code/memory commits and attaches any refresh or unpulled-checkout problem as `briefsProblem` without reversing or failing the recorded landing.

## Code Commentary

### Logic

The PR landing path forwards only the supplied landed code and memory-content commits into the shared `LandedIntegration` writer. It requests no ledger commit and cannot turn cache refresh into evidence that a remote landing occurred.

`record_landing_result(args)`, which also asks the mandatory gate on converted memory (section below), refuses unless the call is approved or a dry run, loads the contract, and runs `_resolve_landed_commits`: disabled contracts refuse first (`is_disabled_contract`), abandoned contracts or task documents refuse next with `CONTRACT_ABANDONED_CODE` (`"contract-abandoned"`) in both dry run and apply without overwriting `cleanup: abandoned`, and both `landed_code_commit` and external `landed_memory_content_commit` are then strictly canonicalized to full lowercase 40-hex commit OIDs via `canonicalize_commit_oid` (refusing mutable refs, revision syntax, hex-named ref collisions, ambiguous prefixes, and non-commit objects with `code="invalid-commit-oid"`). `_early_record_state` then delegates to `unrecorded.evaluate_record_landing_transition` (backed by `landing_policy.evaluate_checkpoint_record_transition`), short-circuiting to `already-recorded` on `completed` contracts, same-pair `checkpoint=True` retries, and empty-commit `checkpoint=False` queries on `checkpointed` contracts, while refusing open/contradictory series masters on non-empty `checkpoint=False` (`master-not-completed`, A3d/A3e), non-series `checkpoint=True` (`contract-not-a-series`), and non-monotonic code or external-memory rewinds (`checkpoint-not-monotonic`, A3b) before mutating any sidecar or contract.

It then requires the landed commit cit:(["requires landed_code_commit"], mcp/src/agents_remember/worktrees/modules/record_landing.py:592-592)
and resolves the branches that commit may legitimately have landed on. Both shapes occur: a master
integrates into its recorded source branch (the super branch), while a task whose branch was merged
straight to the protected default bypasses super entirely — which is what happened to
`ar/260831_lifecycle-owned-completion-relay`. `_landing_targets` cit:([`_landing_targets`], mcp/src/agents_remember/worktrees/modules/record_landing.py:144-158)
therefore returns the recorded `code_source_branch` plus `main` when it exists locally, keeping only
targets that are actually present.

The anti-fabrication check verifies reachability against qualified `refs/heads/` target branches (`local_branch_ref`) on **both** code (`_landing_targets`) and external-memory (`_memory_landing_targets`, via `_reachability_refusal`) so colliding tags cannot spoof landing reachability: a commit pair that landed on only one side or nowhere cannot set the cell. A `dry_run` reports `would-record` and writes nothing. The real path records `strategy=PR_STRATEGY` through `_publish_recorded_landing` and `record_landed_integration`. With `checkpoint=True` (valid only on a series contract; leaves refuse with `contract-not-a-series`), the route acknowledges a standing master's partial landing by staging `.ar-sidecars/partial-landings.json` via `record_partial_landing` **before** calling `record_landed_integration(..., checkpoint=True)`, returning `state="checkpointed"` without closing the ongoing master or staging final debt. With `checkpoint=False`, a final completed master stages fsynced `.ar-sidecars/post-landing-debt.json` (when debt is present) or clears any stale sidecar (`clear_post_landing_debt`, legacy-first, when clean) **before** calling `record_landed_integration(..., checkpoint=False)`.

The result payload is built by `_identity_payload` cit:([`_identity_payload`], mcp/src/agents_remember/worktrees/modules/record_landing.py:525-531)
rather than by `status_payload`. That is deliberate: this operation has no worktree or provider state
to report, and avoiding the status payload keeps the operation callable and unit-testable without
bound worktree services.

### Landed Memory Commit Gate (MIK-R09 Rule 3)

Recording publishes no Git commit. Converted pair judgment precedes new dry-run and apply recording via `landing_gate_verdict` (no upward import into `application.knowledge_gate.landing`, no silent `[:8192]` slicing). Validator failures (`hard_refusal`), `landed_chain_refusal`, legacy-format, opt-out, unreachable code/memory commits, leaf recordings (`contract.kind == "leaf"`), `RUN_INCOMPLETE`, `UNVERIFIABLE_AT_LANDING`, `staleness.uncomputable`, and mixed debt+non-debt findings all hard-refuse with rule-grouped `detail` (or non-silently bounded `fullDetail` in the durable log), verdict-scoped `findings`/`ruleTotals`, and `inheritedOpenHistory` when present. On a final series recording (`checkpoint=False`), when validator, both code+memory reachabilities, and independent `landed_chain_refusal` pass and `verdict.is_debt_only` holds (`STALE_AT_LANDING` and/or verifiable `DEPENDENTS_STALE`), the route verifies canonical hex pre-PR head attestations (`verify_pre_pr_attestation` -> `"passed"` or `"bypassed"`), stages fsynced `.ar-sidecars/post-landing-debt.json` before `record_landed_integration`, and returns consistent `staleEntries` and `staleDocuments` across preview, apply, and `already-recorded` retries:

- **Probe first (review R1 F7, ruling 2026-09-30T16:07:55).** `_line_converted` probes the official memory line and
  the task's `memory_base_commit` for the layout marker **before** anything reads the landed commit; a probe Git
  cannot answer refuses by name. On an unconverted line the landed commit is only probed (`_commit_converted`), and
  one Git cannot read refuses by its named probe error. A missing or unconverted candidate
  receives the central legacy-format refusal; a present converted candidate reaches `_evaluate_knowledge_gate`
  and its leaf/master pair judgment even when the official line remains legacy (MIK-R46). The prior tip never
  makes a converted candidate legacy or grants an exemption for an unreadable commit.
- **A converted line must name its memory commit** (`_unnamed_memory_commit_refusal`).
- **The leaf pair.** Converted leaf recording requires the contract's memory base by name; no landed-parent fallback replaces a missing base. The actual landed memory commit is judged by `leaf_pair_refusal` with a recomputed worklist over its exact tree. Code is the recorded closeout code commit when the landed commit contains it, otherwise the landed code commit. An unreadable recorded object/ancestry refuses rather than silently selecting another pair. The latest leaf history file must remain closed.
- **The master pair.** Recorded master landing also runs validator, net staleness from the series code base, newly closed history ownership, and the admitted code/memory chain up to the supplied landed commits, not today's branch tips. `_judged_master_code` delegates to `landing_policy.select_judged_master_code` so `checkpoint=True` always judges the canonical incoming landed code commit directly and `checkpoint=False` never substitutes a prior checkpoint `integrated_code_commit` or stale closeout under any integration status (including `checkpointed` and `blocked`, computing `closeout_code_strictly_past_integrated` unconditionally whenever `integrated_code_commit` is non-empty and checking `_closeout_memory_matches_incoming` for external memory), keeping unreadable-commit refusals fail-closed via `require_ancestor`. `_master_recorded_evaluation` threads `checkpoint=checkpoint` explicitly into `_master_chain_or_conversion_refusal` and `landed_chain_refusal(..., require_all=False, checkpoint=checkpoint)`, so final recorded landings (`checkpoint=False`, `require_all=False`) never inherit the checkpoint base cutoff. For a final series recording (`checkpoint=False`), `_landing_request` sets `master_end=True` and `document_base=master_document_base(contract, code_commit=code, memory_commit=memory_commit)` (whereas `checkpoint=True` passes `master_end=False`, keeping `document_base=None`) so dependent-document staleness checks only this master's own work against the standing base and exempts documents already repaired on the parent line after landing. A converted route refuses unreadable inputs before either dry-run or apply recording; recording publishes no memory commit or ref.
- **Tests:** `test_record_landing_checks_the_landed_memory_commit_is_closed_and_valid`,
  `test_record_landing_refuses_through_its_route_entry`, and
  `test_a_hand_closed_leaf_file_is_refused_at_closeout_validation_and_record_landing` (F1); real data `closeout.txt`
  step 3.

- The module docstring's gate and probe-first paragraphs.

- Probe the line first; an unconverted line's commit is only probed.

- The gate's request over the landed commit, based on the task's memory base.

- The gate runs before the dry-run and apply branches.

- **Recorded-closeout freezing.** The shared pair judge freezes history files closed in the parents of the contract's recorded closeout memory commit when the judged commit is that commit or descends from it, including a later merge. It freezes nothing for a commit outside that ancestry; newly added rows remain checked.

- The recorded closeout and its descendants use the recorded-closeout parent freezing policy.

- Newly added or hand-closed history is still judged on the actual landed tree.

### Named post-landing debt (stale entries and stale documents)

When final series preconditions admit debt-only findings (`STALE_AT_LANDING` and/or verifiable `DEPENDENTS_STALE`), `stage_post_landing_debt` writes and fsyncs `<contract_dir>/.ar-sidecars/post-landing-debt.json` (keyed to `(codeCommit, memoryContentCommit, codeBase, memoryBase)` with `prePrGate` and `repairRoute`) **before** `record_landed_integration` publishes `integration_status="completed"`, while a clean final landing unlinks legacy and canonical stale sidecars via legacy-first `clear_post_landing_debt` and clears `contract.stale_entries`. `staleEntries` carries its count, finding lines, `<path>#<entry id>` keys, remedy, `prePrGate`, and `repairRoute`; `staleDocuments` carries its count, documents, `refusedSinceBase`, `refusedByOwnLeaf`, `prePrGate`, and `repairRoute`. Preview, apply, and `already-recorded` retries return matching debt reconciled from `matching_post_landing_debt`, and `task_doc(retire_master)` carries that commit-matched sidecar into `MasterRetirementProof.postLandingDebt`.

### Conventions

The route label `PR_STRATEGY` and refusal code `CONTRACT_ABANDONED_CODE` are single-sourced constants in `worktrees/integration/standalone_pr_landing.py` imported here (lines 65-69), rather than string literals at call sites.

Reachable task-state preconditions return `ok:false`, their existing code and unchanged sentence before any landing record is written; caller bugs, I/O failures and unrecognized internal failures retain their named exception behavior. Legacy-format recovery is selected from the central refusal’s existing case value, not its text: converted-source case offers `worktree_sync` with the exact contract and merge-memory arguments; never-converted case offers the first-conversion program/subcommand and actual memory/code roots as separate values with a `shlex.join` display; unknown case offers no next step. The presentation changes neither conversion admission nor sync behavior.

### Boundaries Of The Recorded State

`_early_record_state` delegates transition admission to `unrecorded.evaluate_record_landing_transition` and `landing_policy.evaluate_checkpoint_record_transition`: `completed` contracts return `already-recorded` (reconciling `staleEntries`/`staleDocuments` from `matching_post_landing_debt`); `checkpointed` contracts return `already-recorded` on same-pair `checkpoint=True` repeats and empty-commit `checkpoint=False` queries (surfacing recorded `contract.stale_entries` via `stale_entries_answer_from_keys` without reading final `post-landing-debt.json`), refuse non-empty `checkpoint=False` on open or contradictory series masters with `code="master-not-completed"` (A3e), refuse code or external-memory rewinds with `code="checkpoint-not-monotonic"` (A3b), and allow monotonic repeat checkpoints (`checkpoint=True`) and completed-master final promotion (`checkpoint=False`). Open or contradictory series masters in `not-started`/`blocked` also refuse non-empty `checkpoint=False` with `code="master-not-completed"` (A3d). `_series_work_tips` delegates to `contained_series_work_tips` so `partial-landings.json` never stamps an unlanded work-branch tip (A3c), `_debt_payload_fields` surfaces `staleEntries` on `checkpoint=True` whenever `verdict.stale_entries` is non-empty, and `_recorded_success_result` reads canonical commit OIDs from `updated`.

#### Invariants And Boundaries

- **Never probe `gh`.** Inferring the PR route after the fact would put the network in front of a
  guard that authorizes branch deletion. Recording happens where `gh` necessarily exists — the PR
  tail — and the decision stays offline.
- **`unknown` must never mean "never landed".** `_pr_for` returns `None` when `gh` is absent, unauthed or errored; `_pr_ref` renders that as `unknown` with `factState: missing`. That observation is not a deletion gate.
- **It must not become a second writer.** All cell writes go through `landing_record`.
- **It does not move refs, carry memory, or push.** Carryover is C-11's, separately guarded by
  cleanup.

### Todos

None. `worktree_record_landing` is named as item 4 of the ordinary development landing in this
repository's `system/task-publication.md` - the `local` workflow, where the merge that carries the
branch is the landing and the record is written against it. A repository that lands by pull
request publishes an already-integrated `H` through its own numbered steps and does not invoke
this standalone recording step; the operation's semantics are unchanged either way.

## Evidence

### Docs References

No external Domain Documentation source is configured for this slice. The current behavior is repository-owned and is supported by the source references below.

No configured external source applies.

### Repo-Internal References

The following current source boundaries establish the ledger-retirement behavior.

- The handler resolves canonical hex OIDs, consults transition and landing preconditions (including `local_branch_ref`-qualified reachability in `_reachability_refusal`) before dry/apply publication, and retains the actual code and memory facts. [5]

- `_early_record_state` delegates `already-recorded`, open-master `master-not-completed` (A3d/A3e), and `checkpoint-not-monotonic` (A3b) decisions to `evaluate_record_landing_transition` and `landing_policy.evaluate_checkpoint_record_transition`. [8]

- `_recorded_success_result` reads canonical integrated commit OIDs from the updated contract and preserves checkpointed still-open summaries. [9]

- `_resolve_landed_commits` refuses disabled and abandoned contracts with `CONTRACT_ABANDONED_CODE` (`contract-abandoned`) before OID canonicalization and `already-recorded` checks without overwriting `cleanup: abandoned`. [20]

- `_landing_request` delegates judged code selection to `_judged_master_code` (`select_judged_master_code`), sets `master_end=True` and `document_base=master_document_base(...)` for final series recordings, and sets `master_end=False` / `document_base=None` for leaves or checkpoints. [19]

- Conversion guidance follows the central case value, with exact sync arguments or separately carried first-conversion argv; unknown supplies no step. [18]

- The shared writer this route calls, and the cell it publishes. [6]

- The local route that already recorded its own landing. [7]

- Cleanup refuses until the cell this route sets reads completed. (`integration_status`) [10]

- The dashboard PR probe whose `None`/`missing` polarity must not be read as "never landed". (`_pr_for`) [11]

- The MCP tool and payload that expose this operation. (`worktree_record_landing`) [12]

- The application-layer entry point that confines the contract and builds the arguments. (`worktree_record_landing_tool`) [13]

- The PR landing-tail recording step in operator doctrine, a verified local memory document rather than a code-source anchor.

- Recording probes the source line and recorded base first; a converted supplied memory output reaches its leaf/master judgment even when those prior inputs are unconverted. Anchor: `_knowledge_gate_refusal` [15]

- Advisory post-recording `briefs/` refresh attaches `briefsProblem` on recorded PR landings. [21]
- `_master_recorded_evaluation` threads explicit `checkpoint=checkpoint` through `_master_chain_or_conversion_refusal` into `landed_chain_refusal(..., require_all=False, checkpoint=checkpoint)`. [22]

### Cross-Repo References

Recording performs local Git reads to verify candidate objects and target reachability. It makes no network pull-request lookup and publishes no Git commit or ref; the external pull request has already landed.

No additional cross-repository evidence applies.

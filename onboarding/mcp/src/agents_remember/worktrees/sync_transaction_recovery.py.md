# mcp/src/agents_remember/worktrees/sync_transaction_recovery.py

## Governing Overview

[worktrees overview](overview.md)

## Purpose

This file owns sync finalization, exact cancellation, terminal residue cleanup, and escape from
malformed, missing, or identity-invalid journals. It reports what can be proven and never claims
heads were restored when deterministic authority is absent or incomplete.

## Code Commentary

After terminal publication and cleanup, the completed result can carry an advisory from refreshing its settled persistent converted memory side. The route recomputes the worklist after building that result.


### Logic

`finalize_sync` re-reads and validates the contract and completed work branches, writes the new base
pair plus sync log including actual `codeHeadTo`/`memoryHeadTo` produced heads for landing-chain merge admission, publishes the terminal journal first, removes temporary worktrees and refs, invokes `evaluate_and_persist_sync_stale_entries(current, record)` to persist sync-staled `RLZ-*`/`PRF-*` debt in `<contract_dir>/.ar-sidecars/sync-stale-entries.json`, and
finally returns the completed result through `with_recomputed_worklist`. What it writes comes from the source strategy (`sync_source_strategy`): a repository-default sync keeps the base pair and writes only its sync-log entry, which also names the source branches and incoming tips; the entry is appended once, because an entry a dead finalization already wrote is recognised as this generation's own (`finalized`, through `owns_log_entry`).
`_require_completed_branches` proves each final branch head is the exact operation-created head, and
performs no ledger re-judgement: a completed memory side is proved as Git history, and the derived
`memory.md` it carries is left to the projection that rebuilds it.
The completed answer comes from `completed_sync_result` in `sync_transaction_completion`, which reconstructs success and distinguishes a current pair from moved-again or
explicit memory-skipped outcomes; "moved again" is read against the source branches the sync recorded, and a repository-default pass says the worktree carries that line with the pair unchanged and answers `syncSource`. `cancel_sync` first proves all-side ownership, then publishes cancelling, rolls back operation-owned output, returns every parked candidate, proves original contract bases, publishes cancelled and retires its stashes and authority. For a repository-default generation `_cancelled_contract` removes only the sync-log entry that generation wrote and never changes the pair.

**A completed sync recomputes the leaf's worklist.** The recomputation reloads the saved contract. A contract-line sync advances B and advances K_B when memory participates. A memory-skipped sync retains K_B, and repository-default sync retains both recorded bases. `with_recomputed_worklist(result, contract)` calls
`recompute_knowledge_worklist(contract)` and, when it returns a summary, sets
`result.payload["knowledgeWorklist"]`; otherwise the result is untouched. `recompute_knowledge_worklist`
looks up the bound `WorktreeServices.knowledge_worklist` port, reloads the contract (which now holds the new
base pair) and calls `port.recompute`. The port lookup, the reload and the recompute sit inside one guard:
an unbound bundle or port, or **any** exception, returns `None`. Both `finalize_sync` and the `continue`
replay of a completed generation (`sync_transaction_results.terminal_resolution_replay`) use it, so both
report the worklist of the base pair the sync wrote. The completed result also carries the
journaled crossing summaries (`successful_crossings` in `sync_transaction_completion`): the same `crossing_summary` view the resolution
response carries, so a successful sync reports its report identity and alignment counts too.

Unreadable or identity-invalid journals fail closed until explicit cancel. Cancellation first
archives exact raw bytes or an opaque nonregular entry. With no refs it writes terminal quarantine
and explicitly makes no heads-restored claim. With refs, `_recover_from_refs` reconstructs complete
sides with proven `plan`, proven `resultHead` (`_recovered_side_with_head`), reconciled skip state
(`_reconcile_recovered_skip`), and a non-colliding next generation (`_next_recovery_generation`
above prior `sync-cancel-generation-*` directories rather than hardcoded `1`), proves rollback and
owned contract undo before writing recovery state, and cancels; a default-source ref marks the
rebuilt record as a repository-default generation, so that cancel deletes that ref too, and the
partial-authority path deletes it as well. `_recover_complete_sides_around_partial_authority`
adopts orphaned parks, assesses every complete side, runs save-first on unattributable later work,
and in `_rollback_partial_recovery_side` unconditionally discards owned untracked reapply output
whenever `assessment.needs_discard or side.wipState == "restore-conflict"` (even after save-first)
before `rollback_side` and `restore_single_cancelled_wip`, returning bounded manual-repair evidence
for any incomplete side. Missing journals follow the same ref-proof path. Terminal cleanup is
idempotent and republishes strict bytes after residue removal.

Cancellation prechecks every participating side before journal mutation, including pinned heads, live stash ownership and retained worktree/index fingerprints. The precheck first requires each side's recorded stash to be this sync's own park; a recorded entry another sync parked refuses before any rollback, naming both entries, and no `continue` or `cancel` can then return the work: the refusal gives the way back by hand. Both assessment paths use the Git owner's one native reapply expectation; recovery adds no alternate merge result. Later and unproved work is saved in verified binary patches, paths and untracked mirrors before discard and cancelling. Successful cancellation names saved files/digests and deduplicates the assessments' native merge faults in its cancelled summary; unknown attribution is not adopted as transaction output. A save/readback failure returns sync-cancel-save-failed with the unchanged phase and cancel retry. A failure after saving but during discard returns sync-cancel-saved-discard-failed, retains the saved artifacts and directs cancel retry; it is not a promise that no earlier discard occurred. Neither later work nor a native merge fault alone imposes the retired refusal/resolve-and-continue route.

After all sides are proven, cancellation publishes cancelling, discards only attributable output, rolls heads back and restores every parked candidate, including already-restored sides. Terminal cancelled publication precedes `_retire_restored_stashes` and authority deletion. Completed-sync finalization has the same terminal-before-retirement boundary; terminal residue cleanup retries only exact owned resources. An interrupted cancellation keeps its stash authority for the next same action.

### Conventions

Archive evidence is preserved before repair. Manual repair payloads expose contract bases, observed
worktree/branch/MERGE_HEAD/ref facts, required proof checks, and the exact retry call, but no private
ambient inference. `manual_repair_result` answers the phase and the cancel arguments, and an `omissions` block when its caller passes one.

### Invariants And Boundaries

- Terminal journal publication precedes deletion of recovery authority.
- The completed-branch proof is a Git proof: it never re-reads, or requires rows from, the ledger a
  completed memory side carries.
- Cancellation restores pinned pre-sync state; it may undo only the unfinished generation's proven finalized pair and exact trailing sync-log heads. Unrelated contract changes still refuse. A repository-default generation never moved the pair, so cancel removes only its own trailing sync-log entry.
- Corrupt evidence is archived before quarantine or ref-based rollback.
- No-refs quarantine means usable terminal sync state, not a false rollback-success claim.
- Partial authority is preserved for manual repair; incomplete refs are not deleted wholesale.
- **The worklist recompute never fails a completed sync.** It runs after the terminal journal is
  published; nothing it does may change the completed result except adding the optional summary. With no
  port bound, or no worklist applicable (every unconverted leaf), the result is byte-for-byte unchanged.

## Parked-Candidate Recovery Ownership

`finalize_sync` refuses while parked work is unsettled. Cancel assesses both sides before touching either, then discards only operation-owned reapply output while its candidate remains in the kept stash. After rollback, every participating parked candidate is returned, including one already restored before the stop. A failed cancellation reapply reports `sync-cancel-wip-restore-failed` with stash and authority retained for recovery. No ordinary restore drops the stash before terminal publication.

### Todos

Nonregular-entry, cancellation, and recovery claims are reconciled to the frozen source;
commit-derived verification remains closeout-owned.

## Evidence

### Docs References

No external Domain Documentation entries are configured. Source and test assertions are distinguished from execution and acceptance evidence.

### Repo-Internal References

- The stable store archives raw or opaque journal evidence and projects quarantine. [1]

- Only terminal transactions retire their exact restored stashes. [10]


- Ref reconstruction and contract/base constraints come from the sync authority module. [2]



- Rollback proof is centralized in the Git module. [3]




- Finalization refuses while a side still parks its candidate. Cancellation clears a conflicted reapply, rolls back and restores the parked candidate, or returns a typed manual-repair result. [4]





- The completed result gains the recomputed worklist summary; every failure leaves it unchanged. Anchor: `with_recomputed_worklist`, `recompute_knowledge_worklist` [5]


- The completed-branch proof addresses only operation-created heads and reads no ledger rows. [6]

- A completed sync carries the journaled crossing summaries with their alignment counts. [7]

- All-side ownership prechecks, the recorded stash's own-park check first, precede cancelling journal mutation. [8]

- Save-first cancellation names actual saved files and digests; native merge faults explain failed attribution in the cancelled summary rather than forcing a later-work refusal. [9]

### Cross-Repo References

No additional configured cross-repository contract is asserted.

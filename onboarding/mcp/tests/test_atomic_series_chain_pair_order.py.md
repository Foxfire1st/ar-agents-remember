# mcp/tests/test_atomic_series_chain_pair_order.py

## Governing Overview

[Test suite overview](overview.md)

## Purpose

Contract-scoped forcing tests for the atomic-series landing validator `worktrees/series_closeout.py`. The property they pin is the **ordering predicate over the landing pair**: two leaves can share one code commit and still be two distinct landings ordered by memory ancestry, duplicate pairs refuse only for two nonempty landings; empty pairs on-chain stand outside ordering, off-chain empties refuse. Every contract here runs with external memory; there is no disabled-memory path left to pin.

## Code Commentary

The fixtures build real Git state instead of fabricating commit ids. `_contract` fixes each leaf's recorded pair independently of its work branch and always sets `memory_mode="external"` with a real memory repository, so the predicate's pair logic is what every case exercises. The pair-order class now holds three cases: a shared code commit with ordered memory is a chain step, code ancestry still orders when the code position moved, and an identical pair stays unordered in both directions over both fixture memories. The removed `test_disabled_memory_keeps_the_code_only_rule` went with the removed mode (MIK-R50): with no opt-out, there is no code-only enclosure whose ordering needs pinning. Leaf-sync-position cases add empty-landings rules; three vacating shapes now name the empty leaf, not a foreign commit. a leaf-level sync position the chain's own contracts recorded is admissible, a silent one is refused. Inside existing `AtomicSeriesLeafSyncPositionTests` methods (`test_a_leaf_level_sync_position_is_admitted_and_a_silent_one_is_refused`, `test_a_pair_recorded_twice_by_two_nonempty_landings_is_refused`, and `test_a_position_that_descends_from_a_step_does_not_vacate_it`), five `self.subTest` checkpoint-cutoff matrices (`checkpoint_reopened_l10_l11_l94_and_off_upstream_b`, `checkpoint_tracking_config_and_git_errors`, `checkpoint_l26_straddling_and_l38_asymmetric_boundary`, `checkpoint_duplicate_incomparable_and_pending_empty`, and `checkpoint_foreign_commits_and_forged_merges_above_b`) exercise paired upstream-verified cutoff `B`, tracking-config/remote-ref/Git-error discrimination (including `remote="."` and padded `refs/heads/`), straddling and asymmetric per-side boundaries, prefix-order/empty-pair guards, and refusal of foreign commits and forged merges above `B` (including forged merges followed by a descendant leaf sync) without adding collected unit test cases.

## Evidence

- Fixture always builds an external-memory contract pair [14]
- Shared code plus ordered memory is a chain step [15]
- Code ancestry still orders when the code position moved [16]
- An identical pair stays unordered over both fixture memories [17]

- Leaf-level sync positions and checkpoint verified-official-base cutoff `subTest` matrices (reopened historical cutoff vs off-upstream `B`, tracking-config/remote-ref discrimination, straddling/asymmetric boundaries, prefix order, and forged merges above `B` with descendant sync). [18]

# mcp/tests/test_knowledge_index_access_time.py

## Governing Overview

[Route overview](../overview.md)

## Purpose

Checks index usage bookkeeping, dataset-witness preservation, the age pass and the working-set budget's per-master eviction.

## Code Commentary

An access changes only usage and preserves the identity memo, witnessed by test_access_changes_only_usage_and_preserves_identity_memo.

One eviction counts tree-only files and every build namespace together.

The budget cases state the cache's own policy over fixture entries. `test_the_budget_refuses_a_triple_that_cannot_hold_together` refuses a negative size, a guarantee above the ceiling and a ceiling above the total. `test_a_retired_masters_file_is_evicted_before_an_active_masters` and `test_a_master_that_completes_after_its_files_are_cached_is_evicted_first` exercise the first class, the second one through a real task document that flips to terminal. `test_an_active_master_above_its_ceiling_loses_its_least_recently_used_files`, `test_an_active_master_is_never_evicted_below_its_guarantee` and `test_a_guarantee_shortfall_is_reported_and_no_master_is_evicted_below_its_floor` exercise the ceiling, the floor and the reported shortfall. `test_a_shared_tree_counts_once_in_the_total_and_for_both_masters`, `test_a_shared_files_attribution_stays_bounded` and `test_the_report_names_the_budget_each_master_and_the_last_decisions` exercise the sidecar's shared counting, its 16-claim bound and the read-only report.

## Boundaries

These tests cover usage markers, the age pass and the budget policy; build-identity reuse has its own test module, and the review routes that build attributed indexes are covered by the review-tree tests.

## Evidence

- An access changes only usage and preserves the identity memo, witnessed by test_access_changes_only_usage_and_preserves_identity_memo [1]

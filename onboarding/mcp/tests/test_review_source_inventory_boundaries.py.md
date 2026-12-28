# mcp/tests/test_review_source_inventory_boundaries.py

## Governing Overview

[mcp/tests/overview.md](overview.md)

## Purpose

Tests for the review source inventory's boundaries: which paths belong to the reviewed source population, how each changed path is reported with git's own status, and what the inventory answers when a measurement cannot be made.

## Code Commentary

Seven cases bound the inventory. `test_combined_inventory_equals_two_native_calls_for_rename_binary_and_space` proves the combined observation equals two native calls for a rename, a binary change and a path containing a space, and that a foreign root is never memoized. `test_the_inventory_lists_every_changed_path_of_the_bound_pair_with_gits_own_status` lists every changed path of the bound pair with git's own status. `test_a_tab_and_a_newline_in_a_filename_survive_as_the_address_of_the_change` and `test_a_pathname_that_is_not_valid_text_is_carried_by_its_bytes_and_never_dropped` keep awkward pathnames addressable, the second by its bytes. `test_a_path_whose_content_cannot_be_rendered_is_still_listed_with_its_own_kind` lists a path whose content cannot be rendered. `test_a_measurement_that_could_not_be_made_is_unavailable_and_never_a_measured_empty_set` keeps an unmeasurable measurement unavailable rather than a measured empty set, and `test_an_observation_that_named_paths_without_statuses_is_partial_and_still_lists_them` keeps a partial observation partial while still listing its paths.

The interception is load-bearing: the tests monkeypatch `run_git` in `review_source_inventory` and in `read_anchors` with counters whose signature accepts the optional `GitRunnerOptions` and forwards it to the real runner. The recorded argument lists are therefore the commands the product actually publishes, and the stub's signature cannot hide a changed call.

## Evidence

- The inventory lists every changed path of the bound pair with git's own status, keeps awkward and undecodable pathnames addressable, and never turns an unmeasurable measurement into a measured empty set [1]

# mcp/tests/test_review_side_build.py

## Governing Overview

[overview.md](overview.md)

## Purpose

Proves the cold two-side memory build: one child per live side, each child's own answer, the pair's stop on an abandoned read, the repair that stops a first child when a second spawn fails, and the child's refusal to build a dashboard it does not share.

## Code Commentary

`test_the_pair_builds_both_sides_in_children_and_names_each_destination` runs the production pair and asserts one child record per side, each with its own destination and a complete index. `test_the_child_is_told_the_masters_repository_and_document` asserts the child's command carries the claim's repository, name, document and state, so a cold build attributes exactly as its parent. `test_a_tree_git_cannot_produce_is_that_sides_own_unavailable_answer` gives one side an unreadable tree and asserts that side's `unavailable` answer carries its own detail while the other side still builds. `test_a_read_that_left_before_the_pair_starts_spawns_no_child` cancels before the pair and asserts no spawn. `test_an_abandoned_pair_stops_every_child` abandons the read during the pair and asserts every spawned child is stopped. `test_a_second_spawn_failure_stops_the_first_child` returns a real sleeping first child and raises on the second spawn; the call raises and the first child is stopped, which is the fail-before case for `LRL-L1-F01`. `test_the_child_refuses_a_build_this_dashboard_does_not_share` runs the child entry with a mismatched identity and asserts the named refusal.

## Invariants And Boundaries

- The cases use the production pair and the package's own child entry; they are not shape-only doubles.
- The second-spawn case asserts the already-started child is stopped, not merely that the call raises.
- The tests do not put a wall-clock deadline on a build and do not claim a live dashboard journey.

## Evidence

- Both sides are built by children and each names its own destination. [1]
- A tree Git cannot produce is that side's own unavailable answer. [2]
- A read that left before the pair starts spawns no child. [3]

- An abandoned pair stops every child it started. [4]


- A second spawn failure stops the first child. [5]


- The child refuses a build this dashboard does not share. [6]

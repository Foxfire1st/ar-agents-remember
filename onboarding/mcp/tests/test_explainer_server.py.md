# mcp/tests/test_explainer_server.py

## Governing Overview

[Route overview](overview.md)

The render report fixture carries ordinary width and method interaction results alongside report and revision isolation and typed publication outcomes.

## Purpose

Tests the explainer’s mounted render and grade tools, their leaf binding and lock, bounded answers, publication records, and browser announcement and failure state.

## Code Commentary

- The mounted surface provides `render`, `define_category`, `remove_category` and `grade`; publication re-reads the binding under the leaf lock.


- A grade at a binding the environment has left is refused; a writer waits on the leaf's lock so neither writer loses keys. The grade-lock case holds the lock from a separate process released on the test's signal, observes the writer's denied attempt through the real lock path and asserts the grade file is still absent. `test_each_tool_answer_is_held_to_its_bound_and_what_passes_it_is_a_named_file` also removes the workspace, lowers `define_category`'s bound to 10 via `monkeypatch`, and checks that a late refusal answers `refused`/`explainer-missing` with `notKept` and no `answer` while leaving the workspace absent.


- The browser cases hold the render boundary at its mounted surface: the announce answer names the missing part and the one sentence and begins no run; the serving path answers that announce on a browserless installation instead of raising; and the state payload carries `lastRender` and `browserNotice` read from the workspace's own records.

## Evidence





- The serving path answers announce on a browserless installation. [6]
- The page reads the last render that ended for a missing browser. [7]
- The page carries the sentence before the first fetch. [8]


- The case `test_a_grade_at_a_binding_the_environment_left_is_refused` protects a grade at a binding the environment left being refused. [4]

- The render tool description asks the seat to say the announcement before fetching and names no shell command. [5]


- The render case checks report and picture paths, full on-disk errors and a bounded reply, publication part map and coverage, revision copies, resumed successor publication and moved-binding refusal. [9]

- Removing the workspace and lowering `define_category`'s bound proves an over-bound refusal returns `notKept` without recreating the workspace. [10]

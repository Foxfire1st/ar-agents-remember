# mcp/tests/test_review_answer_writes.py

## Governing Overview

[Route overview](../overview.md)

## Purpose

The tests of the recorded-answer write queue in `serving/review_answer_reuse.py`: they drive the behaviour the commentary states and assert it.

## Code Commentary

A response is answered while its answer is still being stored, so storing never delays the page

`held_writes` patches the module's file write for the whole module, so a writer thread that another case left running can also write through it. Each held write is therefore recorded with its writing thread and the read cancellation it saw, and a case reads only its own writer's entries through `own`. This keeps the count of held writes exact when cases run under load.

## Boundaries

The obligation above is the whole of what this file must keep true; the route account says what the surrounding surface promises.

## Evidence

- A response is answered while its answer is still being stored, so storing never delays the page [1]

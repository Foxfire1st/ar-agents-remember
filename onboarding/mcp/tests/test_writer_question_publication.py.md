# mcp/tests/test_writer_question_publication.py

## Governing Overview

[overview](overview.md)

## Purpose

Describes keyed reconsideration-question publication through the native task-document owner and its rollback/concurrency boundaries.

## Code Commentary

Fixtures author a real enclosing master and question port. Assertions distinguish dry run, keyed append/reword and an intervening question; returned master-sync failures and settings-root mismatches must refuse without memory publication. Multi-raise uses one validated keyed batch, retaining foreign questions on failure and rewording keys on retry. A memory failure after successful question publication has its separately admitted keyed recovery. Native copy-refresh failure must reject nested publication and restore sources; a waiting foreign writer completes only after that failed batch restores its own changes. The competing-thread control observes its first lock attempt with `try_file_lease`, asserts exclusion while the owning batch holds the lease, and then enters the unchanged native exclusive lock. `HANG_GUARD_SECONDS` bounds event waiting and joining; a short elapsed-time delay is no longer the exclusion oracle.

The root-mismatch case drives the command's own `CommandRoute` (its `command_settings` loader), with the argument-less `discover_config` and `load_config` replaced to answer the port's settings file and configuration; the publication, batch, retry and concurrency cases still build `TaskDocOpenQuestions` through `setup_port` and pass that port to the writer. The behaviour they pin: a keyed batch validates every key before replacing any, an intervening question survives, and a loaded root that differs from the contract refuses before publication.

### Two processes on one task repository

`test_second_process_waits_through_first_process_rollback_then_publishes` repeats the waiting-writer case across real processes, so the exclusion it shows is the repository `flock`, not a lock inside one interpreter. The test forks process A and process B (`multiprocessing` context `fork`) on one task document; `_TwoProcessRun` carries the port, the task file, three cross-process events and a folder where each child writes its outcome as JSON.

- Process A (`_process_a_fails_and_rolls_back`) appends a two-question batch whose copy refresh fails. Inside the failing refresh it first makes a nested `put_open_question` call, then signals that it holds the lock and waits for B's signal before raising.
- Process B (`_process_b_waits_then_publishes`) starts only after A holds the lock. Its first lock attempt is observed with `try_file_lease`, which must find the lease taken. It then enters the native exclusive lock, reads the question list on entry and appends its own question.
- The assertions: A's nested call answers `task-document-publication-in-progress` with one publication entered and the task file unchanged; B was excluded by A and was still waiting when A failed; A's publication-active token is `False` afterwards; B read the list as it stood before A's batch and published its question after it, so the file ends with the original list plus B's question.

Both children exit with code 0, and the parent joins each within `HANG_GUARD_SECONDS`. The patches a child applies die with the child, so none is undone.

## Invariants And Boundaries

Do not conflate refused question publication (no own append/replacement) with the explicit later memory-write-failure exception. Thread/event, process and injected-failure fixtures protect named opportunities, not universal timing or transaction acceptance, and none is executed by reading this card. The two-process case covers one task repository with a holder that fails by raising; a crash of the lock holder and writers on different task repositories are outside it.

No Domain Documentation source is configured for this slice.

## Evidence

- Describes keyed reconsideration-question publication through the native task-document owner and its rollback/concurrency boundaries. Do not conflate refused question publication (no own append/replacement) with the explicit later memory-write-failure exception. Thread/event and injected-failure fixtures protect named opportunities, not universal timing or transaction acceptance, and none is executed by reading this card. [1]

- A loaded coordination root that differs from the contract refuses the raise before any question is published, through the command's own route value. [2]

- Two forked processes on one task repository: B is excluded by A's lock, waits through A's failed refresh and rollback, reads the restored list and publishes; A's nested call refuses without a second transaction, and its token is reset. [3]
- The shared state of the two forked writers and the outcome files they leave. [4]

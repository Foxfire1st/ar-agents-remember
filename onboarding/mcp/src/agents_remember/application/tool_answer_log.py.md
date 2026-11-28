# mcp/src/agents_remember/application/tool_answer_log.py

## Governing Overview

[overview](overview.md)

## Purpose

The daily tool-call log (MIK-R108 rule 3): one line per admitted call plus the whole result beside it, enclosure logs versus coordination-root logs, byte budgets with oldest-first whole-day eviction, and credential redaction. Writes that cannot be admitted — budget conflict, oversize detail, unwritable location — are dropped and counted, never failing the call. The server boundary calls in; this module owns the record.

## Code Commentary

### Logic

- Destinations: `resolve_log_roots` routes enclosure-bound role calls to `<enclosure>/logs/` and every other call (controllers, chat, CLI, pre-enclosure agents) to the resolved transcript root; terminating operations (cleanup, abandon, finalize) always route to the root and never recreate a removed enclosure folder. `ensure_enclosure_logs_dir` makes the enclosure folder at enclosure creation.
- Lines and details: `append_call_line` appends one whole UTC-day JSONL line (time, tool, caller, outcome, duration, answer tokens, bytes, the whole result digest, guard-cut flag, detail name, arguments with long values shortened) with an exclusion-guarded byte append that counts short writes on the next persisted line; `record_tool_call` files the whole result as an indented detail JSON beside the log. A call that announced completed phases also writes `phaseTimingsMs`, an ordered list of `{phase, elapsedMs}` rows; a call with no completed phase omits the field. A failed write never fails the call: the answer carries `logError` instead.
- Budgets: `prune_old_tool_logs` / `_evict_older_days` keep each folder within its byte budget (256 MiB transcript root, 64 MiB per enclosure when absent — both configurable — 8 MiB per detail, fixed) against one coherent folder census with 60-second listings. Age sweeping removes whole oldest days first, at most 31 per call with continuation at the next call; pressure eviction separately removes whole oldest prior days until the write fits, and drops counted writes when only the current day is left; only confirmed reclaimed bytes leave the census. `prepare_log_folder` carries successful sweep continuation across same-day calls. Enclosure logs have no age pruning: the budget is the only pre-cleanup removal, with no marker.
- Redaction: `_redact_value` retains credential-naming keys with `<omitted>` values at any depth. Credential-naming environment variables (KEY, TOKEN, SECRET, PASSWORD, PASSWD, CREDENTIAL, AUTH, COOKIE, any case) supply searched values from six characters on: call arguments scrub embedded matches, while detail strings use whole-value matches and the shared secret-redaction rules. Ordinary environment values, including home-folder paths, do not enter that searched set.
- Caller identity is read from the hosted agent binding, not ambient lifecycle state. A unique canonical leaf enclosure registration supplies an eligible live log destination; missing/unreadable/ambiguous binding falls back to the transcript root. `tool_call_context` brackets one production call with its arguments, start time and config for the answer boundary; raised calls are logged at the dispatch site and re-raised.
- `write_diff_report` retains a caller's complete document diff as a separate `.diff.md` file beside the day's details. Its own 1 MiB cap or an unwritable destination returns `None`, so the response can distinguish an available report from a lost detail. Whole-day eviction can remove this report with the day; its existence is not a promise of permanent custody or a successful detail write.

### Invariants And Boundaries

- The system comes before the record: on any conflict the record is dropped, and a dropped write never fails the call.
- On leaf cleanup and abandon, the terminal route keeps the leaf's own call lines in the master notes before removing the enclosure log. The kept lines omit the detail reference. An export error preserves the log for retry.
- Several servers may write one folder; the stated census/listing margin is the admitted overshoot bound.

## Evidence

## Concurrent budget accounting

A process-local reentrant lock now encloses shared budget accounting across folder census, admission, detail publication, line append and pruning. It prevents two threads in the same server from both spending one remaining budget. Existing whole-record file exclusion still owns cross-process append atomicity; the process lock is not a replacement for it. Log admission, redaction, failure containment and the existing cross-process census margin remain distinct contracts.

- The shared in-process budget state is serialized by one reentrant lock. [6]


- Concurrent detail writes cannot both spend the same remaining folder budget. [7]


- Admitted calls append one whole day line and file their whole result beside it; writes that cannot be admitted are dropped and counted. [1]

- A canonical caller-task enclosure binding selects a live enclosure log folder; terminating calls always use the transcript root. [2]

- Over-budget folders evict whole oldest days against one coherent census. [3]

- Credential-naming keys retain `<omitted>` values; credential-variable matching distinguishes embedded call-argument matches from whole-value detail matches. [4]

- A caller diff has its own bounded readable report, or no report when oversize or unwritable; it is independent of detail retention. [5]

- Each admitted log line carries the result digest independently of where the detail is filed. [8]

- A call with completed phases writes its ordered phase durations as `phaseTimingsMs` on the daily line; a call without them omits the field. [9]

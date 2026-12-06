# mcp/src/agents_remember/application/tool_response.py

## Governing Overview

[overview](overview.md)

## Purpose

Complete one tool result at the application boundary.

## Code Commentary

### Logic

Module-level surface:

- `_attach_contract_guidance` — Attach a stale installed build's currentness reading; preserve explicit producer recovery; otherwise derive only exact-contract guidance and the two argument-bound preview stops.
- `_without_repeated_enclosure` — Strip an `enclosure_path` that repeats `contract_path` byte for byte from a derived `next.args` mapping before comparing with top-level `nextArgs` or delivering `next`, following `landing_answer_shapes._strip_redundant_answer_addresses`.
- `complete_tool_response` — Validate the whole result, shape or receive its status projection, strip any repeated `enclosure_path` from derived `next.args` via `_without_repeated_enclosure` before deduplicating against `nextArgs` or delivering `next`, log, measure final delivery, and observe one application result.

The registered response model is selected and validated before final output. Contract-bounded operational hints,
and the `buildCurrentness` reading of a call served by a stale installed build, are attached as model fields through the finalizer's enrichment callback;
whole-result serialization then retains that finalized payload. An explicit caller-sized `answer`
projection wins when supplied. Without it, `_select_shaped_answer` applies the task/landing/role
projectors only to their owned tools; unrelated tools retain the stripped whole result. That default selection invokes `truncate_lists`, except for a `server-build-stale` refusal, which keeps its stripped whole result without projection or list cap. Whichever answer is shaped, a finalized `buildCurrentness` is copied onto it. An explicit `answer` is instead dict-copied and does not pass through that default list-cap function; an under-bound explicit mapping returns unchanged by the token guard. Both paths retain whole-result validation, logging and the final delivered-token guard. A tool-supplied fitter may size its projection against the complete delivery metadata before that guard.
Explicit producer recovery guidance takes precedence; cross-task guidance is omitted. Observer
completion receives the finalized whole payload with the delivered answer count, not a rebuilt result. The log derives its outcome from that finalized result. A `state` or `status` of `refused` produces `ok: false` and the refusal code on the log line while the returned answer keeps its own fields.

Caller diffs are separate readable reports: `_attach_caller_diff_report` attempts to retain the
complete diff independently of the investigation detail. A cut diff names that report when it
exists, otherwise the available detail or an honest not-retained marker. Waited role replies are
fitted to keep their beginning after log attachment and again after a late line error, before the
generic guard. These answer changes preserve one workspace completed-call event and do
not supply Git, task or review acceptance.

### Event River Feed At The Completion Choke

`complete_tool_response` always records the call once in the workspace river through
`record_tool_completed`, with the finalized whole payload and delivered answer count.
There is no ambient lifecycle branch, session-adoption prerequisite or second event stream. The tool answers as if the
event had been written even when the write is counted as dropped.

### Answer boundary and log wiring

`complete_tool_response` finalizes through the answer choke (`models/tools/tool_answer`): the
envelope count fields are stripped, over-bound answers leave as the measured short form, and the
whole result is filed beside the daily log when detail recording succeeds. It hands the call's
collected phase rows to the record the daily log writes; the inline answer gains no phase field. The guard uses the tool name and outcome to select approved typed fields from the validated whole result when cutting an over-bound answer. `_write_delivered_line` re-runs the guard after every
late line failure and keeps the 400-token short-form target once the answer is cut, retaining the exact recorded-result location and final cut hint when mandatory content cannot fit; the observer and the log
line count the delivered answer, and `_canonical_json` is the canonical form used for whole-result
byte accounting. After attaching a late `logError`, the writer refits a waited reply or invokes the tool-supplied fitter when present. It then moves an existing `cut` field to the end before re-guarding; a retained mapping keeps that order, and a rebuilt short form appends its hint last.

### Conventions

Module-level definitions follow the package conventions; names prefixed with `_` are private to this module.

### Invariants And Boundaries

- The card mirrors the source file one-to-one at `mcp/src/...` path.

### Todos

None.

## Evidence



- The answer guard measures the delivered answer and uses the validated whole result to supply declared overflow fields. [4]



### Repo-Internal References

This module defines the top-level symbols cited below; each row points at the exact source range holding the anchor.

- Exact-contract enrichment preserves explicit recovery guidance, with guarded preview stops from the call argument. [2]




- Completion validates the whole result, selects the answer, drops derived `next.args` when it matches `nextArgs` after stripping a repeated `enclosure_path`, retains available caller diff reports, measures delivery and emits one event. The guard uses the tool name and validated whole result to select declared fields. The late writer restores an existing cut hint to the last position before re-guarding. [3]
- `_without_repeated_enclosure` drops a duplicate `enclosure_path` equal to `contract_path` before comparing derived `next.args` against `nextArgs`. [12]





- The enrichment sets `buildCurrentness` on the validated envelope only when the call carries a stale installed-build reading. [5]


- A `server-build-stale` refusal keeps its stripped whole result, without a tool projection or list cap. [6]



- The selected answer carries `buildCurrentness` when the finalized result has it. [7]

- The finalizer classifies the log outcome and hashes the whole serialized result before logging. [10]

- A tool's optional fitter sees delivery metadata before the common guard and can fit again after an initial line-write error. [11]

- Completion hands the call's collected phase rows to the log record; the inline answer gains no phase field. [13]
- Derived `next.args` strips a byte-equal `enclosure_path` before comparison with `nextArgs` and before delivery, preserving `contract_path` and `repo_id` when `next.args` is retained. [14]

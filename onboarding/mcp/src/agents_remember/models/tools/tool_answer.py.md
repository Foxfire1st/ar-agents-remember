# mcp/src/agents_remember/models/tools/tool_answer.py

## Current operative account

explainer_control is attributed to L183 in the retained interim answer vocabulary: INTERIM_TOOL_LEAF keeps it there, and its source comment says it stands interim until its leaf lands.

The retained `role_message` exception describes the normative cut/file policy for waited replies; it does not implement character cutting or full-text storage. Its 4000-token bound and common envelope/list shaping remain; overflow shaping retains the recorded-result location and ends with a cut hint. The composed unheld dispatcher calls the delivery helper when a filed identity exists, while the held-drain wait merges its result without that helper. This table therefore does not prove every waited reply is character-bounded and filed; the implementation gap remains Owner/Worker-owned rather than a narrowed requirement.

- L112_FINAL_BOUNDS has one final row, runtime_install=600. No retained bound/comment advertises the retired dispatch tool.
- RUNTIME_INSTALL_ANSWER_FIELDS keeps `host`, `runningServers`, `dashboard`, `checkoutEnvironments`, `verificationReady`, and `removedPartStores` in the delivered installation answer, alongside report/recovery fields; the removed-store report obligation and compact read-only verification readiness summary are not dropped during shaping.
- FRAMEWORK_ANSWER_KEYS holds the ordinary answer framework keys plus `buildCurrentness` and `warningCut`, and includes no agentNotifierBanner or supervisorBanner. The four stripped envelope keys and the ordinary short-form framework remain; session banners are not preservation exceptions.
- A landing answer's `staleDocuments` notice survives an over-bound answer's short form: `short_form` keeps the notice's `count` and `state` and adds `read: {view: "dependent", staleOnly: true}`, so the caller still learns the debt and where to read it. The notice's document lists are not kept.
- The short form's fixed part keeps an answer's `buildCurrentness` whole beside `ok` and `code`, so an over-bound answer from a stale installed server still carries the build reading.

- The fixed short part carries `ok`, a checked `code` and any build-currentness reading. [11]

- Framework keys admit buildCurrentness and warningCut on every answer row. [13]

### Current naming-reader bounds

The note-only `citation_note_revision` answer has a final shaped bound of 1,200 tokens. Its response names the revised reference, before/after sidecar digests and refusal vocabulary; complete sidecar rows remain whole-result log data.

The bounds are `read_ar_files` 2400, `knowledge_read` 5000 (for batch full-text `records` up to 20 records per page and family-complete pages with short currentness), `knowledge_diff` 1500 and `context_packet` 360 tokens. The compact file briefs are fitted within the `read_ar_files` bound before the answer leaves. These four names have no L109 interim row, and INTERIM_LEAVES does not contain L109. This is the candidate’s table/guard state, not a Git landing claim. Twenty-entry list caps remain. Overflow shaping targets 400 tokens while retaining the exact recorded-result location and the final cut hint, even when mandatory content cannot fit that target.

### Retained answer keys

- The installation projection retains removedPartStores rather than suppressing its report.

- Removed notifier/supervisor banners are absent from the framework allowed keys.

### Source and authority bounds

- Source comparison: `mcp/src/agents_remember/models/tools/tool_answer.py:162-189`.
- Source comparison: `mcp/src/agents_remember/models/tools/tool_answer.py:191-224`.

Source inspection supplies no new test, native-host, whole-build, landing or memory acceptance. Retained internal services and historical fixtures do not re-advertise deleted MCP tools. Numbered references retain historical custody and may include disclosed inherited stale targets; currentness or proof truth is not inferred from them.

## Governing Overview

[overview](../overview.md)

## Purpose

The answer-shaping choke for every tool answer (MIK-R108 rules 1, 2, 4, 6): it strips the four envelope fields and caps lists recursively through retained items in the ordinary projection. For over-bound answers it builds a measured short form targeting 400 tokens, with the exact recorded-result location when available and the ending cut hint. The guard keeps a fitting declared list as one value. The recorded-landing declaration supplies at most the first 20 debt keys for that fit. The per-tool contract table that states each answer's fields, uses, cases and bounds is authored in the test module `mcp/tests/test_tool_answer_table.py` (see that module's card); this module owns shaping, bounds and interim leaves.

## Code Commentary

### Current Contract

The shaped `role_start` bound is 600 tokens. The `role_message` exception applies a 4,000-token bound over its 150-token shaped row.

SHAPED_TOOL_BOUNDS carries the final task/landing/role delivery bounds; `worktree_sync` uses a 550-token bound (recalibrated from 400 after deep-root conflict resolution answers exceeded 400 tokens with the 5-entry `resolution.files` cap), and direct_execution_grant has the shaped 150-token bound and no raw interim-map entry. Final assembled table rows and the raw declaration map are distinct: some shaped tools retain L111 entries in INTERIM_TOOL_LEAF, and interim_leaf_for checks that map first. Bound selection separately uses operation/tool exceptions, shaped bounds, explicit interim ownership, final rows and fallback. Ordinary content targets exclude locations; the whole delivered guard and detail-file byte budget remain separate. No source comment or final table row is a lifecycle landing verdict.

### Logic

- Bounds and table: `TOOL_ANSWER_MAX_TOKENS = 1500`, exceptions to at most `TOOL_ANSWER_EXCEPTION_MAX_TOKENS = 4000` except `("knowledge_read", None)` whose ceiling is `TOOL_ANSWER_KNOWLEDGE_READ_MAX_TOKENS = 5000` via `exception_ceiling_for`, list cap 20, short-form target 400, with the exact recorded location and final cut hint retained when mandatory content cannot fit, error and warning text capped at 600 characters, and code capped at 120 characters. `TOOL_ANSWER_EXCEPTIONS` holds per-tool bounds; interim rows (bound 4000, no fields) name the leaves in `INTERIM_LEAVES` (L100, L110, L111, L112, L183). `bound_for` resolves a tool's own bound; `interim_leaf_for` names the owning leaf.
- `strip_envelope` removes exactly the envelope fields (`tokens`, `tokenizer`, `tokenCountExact`, `operation`) on all paths through the choke.
- `truncate_lists` applies the ordinary projection's twenty-entry cap recursively through retained list items and mappings, preserving order, count and location.
- `short_form` builds the fixed part, reserves the exact recorded location and measures whole declared fields or their fitting omission notices before error text, warning text and optional scalars. Fitting declared outcomes and actions appear ahead of the available locator in the delivered mapping. Each fitting whole value or omission notice reserves its space before the fitter tries the next field. The final measure includes `droppedFields` and the last-field `cut` hint. Late logging refits check each declared child path. After each scalar is shed, the hint fitter measures the current dropped-field count. The final fit sheds optional scalars, warning text and error text in that order. The location and hint remain when mandatory content cannot fit the 400-token target. With no recorded whole-result file, the hint says so and gives the logging reason.
- `is_valid_tool_code` admits ASCII identifiers of at most 120 chars; a malformed code is a producer defect surfaced as `invalid-code`, never passed on.
- The rule-6 contract table is authored in the test module `mcp/tests/test_tool_answer_table.py`: `ToolAnswerRow` holds a row's fields, uses, cases, bound and interim leaf, and `validate_row_case` fails missing rows, extra fields, unused fields, over-bound cases and bounds over twice the largest case (see that module's card).

### Invariants And Boundaries

- The bounds are ceilings, not allowances; a tool that reaches the guard in a table case fails that row.
- `error` is never dropped, and a valid `code` is never cut or dropped. A string warning can survive whole, as a prefix marked `warningCut`, or as that marker alone. The marker survives a refit.
- The short-form target is 400 for every tool and row, interim rows included; mandatory recorded-location and cut-hint content is retained even when it cannot fit.

## Evidence

- The choke strips the four envelope fields from every answer. [1]
- The twenty-entry cap recurses through retained list items and mappings. [2]

- The short form reserves the recorded locator and final hint. It fits declared whole values or omission notices, then error text, warning text and optional scalars. The final fit counts the hint and omissions, shedding optional scalars first and warning text before error text. Fitting outcome and action fields appear before the locator. [3]

- A tool resolves operation/tool exceptions, shaped bounds, explicit interim ownership and final rows before the fallback ceiling. [4]

- Interim ownership is an explicit tool-to-leaf map; `direct_execution_grant` has no entry and takes its shaped 150-token bound. [5]
- `TOOL_ANSWER_KNOWLEDGE_READ_MAX_TOKENS` (5000) and `exception_ceiling_for` authorize the 5,000-token `knowledge_read` exception row. [17]

## The settings answer's bound

`SHAPED_TOOL_BOUNDS` gives `user_settings_init` a 900-token bound: its answer carries the state, the path, the two key lists, the harness of every role and its sources, and the largest measured answer is 572 characters. A bound is a ceiling on the delivered answer, not a promise that every field appears in the short form.

- explainer_control is attributed to L183 in the retained interim answer vocabulary; its source comment says it stands interim until its leaf lands. Anchor: `INTERIM_TOOL_LEAF` [10]

- The retained 2400 token bound covers the compact read_ar_files brief. [16]

- Shaped bounds include 550 tokens for `worktree_sync`, 600 tokens for `role_start`, and 150 for `direct_execution_grant`, which lacks a raw interim-map entry; `role_message` overrides its shaped row and `runtime_install` is the sole retained L112 final bound. [6]
- The shaped-bound table gives `user_settings_init` a 900-token ceiling. [9]

- The installation answer projection includes the running-server inventory, dashboard, checkoutEnvironments, and compact verificationReady fields. [12]

# mcp/tests/tool_answer_l111_test_support.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Share the answer-table row type, deterministic task/landing/role illustration rows, and independent answer-versus-detail measurement helpers. This is support, not an executable acceptance verdict.

## Code Commentary

The closeout fixture includes the optional briefsProblem field as response-shape evidence.

`ToolAnswerRow` distinguishes interim/unshaped rows from field-and-use-bearing shaped rows; the defaulted `production_paths` field lets owners identify live proof paths separately from illustrations. `_apply_l111_shaped_rows` builds operation-specific task-document rows, ordinary and waited message rows, and the remaining owned tools from their declared field sets and product bounds, with no L111 interim owner. Fixed synthetic cases demonstrate shape/scale; their labels are not a universal largest-input proof. The authored `role_start` sizing case models a missing-requirement start captured at a deep root, including absolute locator, handover and log paths.

The location splitter recursively removes absolute-path string values from mappings, including mappings inside lists; a bare list string remains content. The target helper separately asserts location-free content tokens, at most two distinct location values, and the entire delivered answer against its unchanged bound. Paths are measured, not normalized into shorter roots.

The delegating spy captures post-validation wholes at `finalize_tool_response` before projection, without replacing product behavior. Detail readback (`assert_detail_holds_whole_result`) compares the complete parsed mapping to that independent whole and enforces the existing detail-file byte budget; when checking derived `next`, it mirrors `tool_response._without_repeated_enclosure` by stripping an `enclosure_path` equal to `contract_path` from `expected["args"]` before both the `nextArgs` deduplication check and exact equality on any retained `next.args`; it does not assert raw JSON formatting equality or impose a delivered-token ceiling on the file. Deleting a dropped field or changing a retained value is tested by the consuming discriminator tests, not by executing this support file itself.

The task-document illustration includes `put_open_question` in `_L111_TASK_DOC_UPDATED`, with the synthetic text `put_open_question applied`. This is an operation-specific updated-answer example, not proof of task ownership, concurrent keyed publication or a live operation result.

`RECORD_LANDING_REFUSAL_CODES` declares the ten `worktree_record_landing` refusal codes (`commit-missing`, `landing-target-missing`, `commit-not-on-landing-target`, `legacy-format`, `knowledge-gate-refused`, `contract-abandoned`, `contract-not-a-series`, `invalid-commit-oid`, `master-not-completed`, and `checkpoint-not-monotonic`), consumed by `test_standalone_master_pr_finalize.py` and refusal-code tests to check registration and `is_valid_tool_code`. `_L111_USES` documents field uses for kept landing keys including `failureKind`, `codeRefLanded`, `codeCheckoutRefreshed`, and `gitError`.

## Evidence

- Shared table rows distinguish authored illustrations and live proof paths. [1]
- Mapping values are split recursively; bare list strings remain content. [2]
- Content target, distinct locations and whole delivered bound are three independent measures. [3]
- The spy captures independent validated wholes at the real finalizer seam. [4]



- Detail identity is complete parsed-mapping equality under the file's byte budget, applying the stripped redundant `enclosure_path` mapping to retained and deduplicated derived `next.args`. [5]






- Owned tool/operation rows retain fields, uses and product bounds without an L111 interim entry. Anchor: `_apply_l111_shaped_rows` [6]




- The updated-answer illustration supplies the put_open_question operation text; it is not a live task-document publication result. [7]

- The deep-root role_start case carries the recorded locator, handover path and log path for the sizing gate. [8]

- `RECORD_LANDING_REFUSAL_CODES` registers the ten `worktree_record_landing` refusal codes including `contract-abandoned`, `contract-not-a-series`, `invalid-commit-oid`, `master-not-completed`, and `checkpoint-not-monotonic`, and `_L111_USES` describes `failureKind`, `codeRefLanded`, `codeCheckoutRefreshed`, and `gitError`. [9]

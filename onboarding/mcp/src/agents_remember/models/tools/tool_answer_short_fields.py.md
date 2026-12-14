# mcp/src/agents_remember/models/tools/tool_answer_short_fields.py

## Governing Overview

[Models overview](../overview.md)

## Purpose

Selects the typed values that callers of specific tools need from an over-bound answer and fits them into the shared short form.

## Code Commentary

The tool name and wire Boolean select the declared fields. Each path is read from the validated whole result and admitted only with its expected type (including strict `type(value) is int` via `_INT_DECLARED_FIELDS` for `curatorActionableCount` and `staleDocuments.count`, `isinstance(value, bool)` for `closeoutReady`, and `_is_rule_totals` for `ruleTotals`). For `worktree_record_landing` (`ok=True`, states `recorded`, `would-record`, `already-recorded`, and `checkpointed`), the fitter considers state, a next-step sentence and tool, `staleEntries.count`, `staleDocuments.count`, and the first 20 `staleEntries.record` keys in that order; for `ok=False` on `worktree_record_landing`, `worktree_integrate`, and `worktree_checkpoint_landing`, it declares `state`, `code`, `summary`, and `ruleTotals`. For `knowledge_write` (`ok=True`), it declares `state`, `counts`, `reportPath`, `problemCount`, and `violationCount`. For `memory_quality_check` (`ok=True` and `ok=False`), it declares `status` (leading outcome field in `_OUTCOME_AND_ACTION_FIELDS`), `nextAction` (on `ok=False`), `checklistStatus`, `qualityChecklistStatus`, `closeoutReady`, `curatorActionableCount`, `knowledgeGate.state`, `knowledgeWorklist.state`, and `reportPath`. For `curator_coherence`, `ok=True` declares `state`, `action`, `candidatesPath`, `preparedBindingDigest`, `candidateSetDigest`, `closeoutReady` (Boolean), `recordPath`, `reportPath`, `recordDigest`, and `nextAction`, while `ok=False` declares `code`, `state`, `action`, `nextAction`, and `reportPath`; `TOOL_ANSWER_OVERFLOW_MAX_TOKENS` remains `400`.

The fitter considers declared values in order and keeps each fitting value whole. If a value is too large, its path and measured token size enter `cut.omittedFields` when the notice fits. Each kept value or notice reserves its space before the next field is tried. Landing count and record keys share a nested object, and each field has its own fit check. The count stays only if it fits alongside the exact locator and any retained state and next step. Once fitted, the count stays if the keys are dropped, even if their omission notice also fails to fit. When the count does not fit, the short answer omits the staleEntries mapping and the named detail holds the whole debt.

## Relationships

The application answer guard supplies the tool identity and validated whole result. The short-form model supplies the measured envelope and presents fitting outcome and action fields ahead of the reserved locator.

## Evidence

- The declaration selects and type-checks the supported paths, including `curator_coherence` (`ok=True`/`False`) and landing outcomes (one next-step object, an independent count and capped record keys). [1]

- The fitter preserves sibling fields, fits each whole value and reserves any fitting omission notice with the rejected field size. [2]

- The delivered mapping places fitting declared outcome and action fields before the result locator. [3]
- The application supplies the validated result, tool name and exact result location to the overflow model. [4]

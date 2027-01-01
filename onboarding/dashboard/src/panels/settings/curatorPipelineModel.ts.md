# dashboard/src/panels/settings/curatorPipelineModel.ts

## Governing Overview

[overview](overview.md)

## Purpose

Pure frontend model and validation helpers for the Curator Pipeline and Workflow & Quality Gates Settings sections: prompt-budget calculation mirroring backend constants, env-var name validation, `extraBody` JSON object parsing, POSIX shell-quoted CLI preflight command formatting, referential integrity discovery and atomic draft updates, default profile constructors, and human-readable byte formatting.

## Code Commentary

- `computePromptBudgetReadout` mirrors the backend `effective_max_tokens` and prompt-budget math (`DEFAULT_MAX_TOKENS = 65_536`, `DEFAULT_SMALL_CONTEXT_MAX_TOKENS = 16_384`, `DEFAULT_HARNESS_OVERHEAD_TOKENS = 32_768`, `PROTOCOL_AND_TOKENIZER_MARGIN_TOKENS = 4_096`, `MIN_PROMPT_BUDGET_TOKENS = 8_192`) so users see live budget readouts and below-floor warnings before validation or save.
- `isValidEnvVarName` enforces `/^[A-Za-z_][A-Za-z0-9_]*$/` for `apiKeyEnv` (preventing inline secrets), `parseExtraBodyJson` accepts only non-null plain JSON objects (returning `undefined` on empty input/object), and `curateCheckCommand` emits a POSIX-safe `agents-remember curate --check --profile <id>` terminal command.
- `findCuratorProfileReferences` locates every reference across `orchestration.curatorPipeline.defaultProfile`, `orchestration.roles.curator.model` (when harness is `curator-pipeline`), and `orchestration.rolesPerLevel.<level>.curator.model` (when effective harness is `curator-pipeline`). `renameProfileInDraft` and `deleteProfileInDraft` update or clear those references atomically in the draft.
- `fieldsForProfileKind` and `cleanCuratorProfile` filter fields by `openai_compatible` vs `host_seat` and strip empty/null/empty-object entries; `formatBytesHuman` formats `memoryCapBytes` and `toolLog` limits as GiB/MiB/bytes.

## Relationships

Imported by `CuratorPipelineSection.tsx`, `CuratorProfileFields.tsx`, `CuratorHostSeatFields.tsx`, `WorkflowQualitySection.tsx`, `InstallationSection.tsx`, `SettingsPanel.tsx`, and `draftOps.ts`. Pure TypeScript module with no React or network dependencies.

## Evidence

- Prompt-budget calculation mirrors backend effective_max_tokens, overhead, margin, and minimum floor. [1]
- Reference discovery and atomic rename/delete helpers track defaultProfile, flat curator, and per-level curator slots. [2]
- Env-var validation, extraBody JSON object parsing, POSIX CLI preflight formatting, and human byte formatting live in one pure model module. [3]

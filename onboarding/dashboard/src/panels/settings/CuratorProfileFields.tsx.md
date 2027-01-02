# dashboard/src/panels/settings/CuratorProfileFields.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Field editor for a selected Curator Pipeline profile inside `SelectedProfileDetail`, rendering flattened `openai_compatible` fields (or delegating `host_seat` fields to `CuratorHostSeatFields.tsx`), the live computed prompt-budget readout, and the copyable single-line terminal CLI preflight command.

## Code Commentary

- `OpenAiCompatibleFields` composes `OpenAiConnectionGroup` (`baseUrl`, `model`, and `OpenAiAuthAndOutputRow` enforcing env-var-only `apiKeyEnv` validation via `isValidEnvVarName` and `structuredOutput` selection), `OpenAiBudgetGroup` (`maxContext`, `maxTokens`, `maxItemsPerBatch`, and live `PromptBudgetBanner`), and `OpenAiAdvancedDisclosure` (collapsible `Advanced` panel powered by `useErrorAwareDisclosure` from `DetailSubpage.tsx`: collapsed by default unless `invalidExtraBodyDraft` is present or forced open via `advancedForceOpenSeq` on `Fix error`, staying open mid-keystroke when the error is repaired, and showing a compact `configured`/`error` chip when collapsed).
- `ExtraBodyEditor` integrates with lifted `invalidDraft` and `resetGeneration` owned by `SettingsPanel`: invalid JSON preserves its raw text and error alert across section/profile switches and blocks Save until repaired or reset by Discard/Reload/Save, while valid JSON objects update the draft and clear the lifted error.
- `PromptBudgetBanner` displays live `effective_max_tokens`, optional `harnessOverhead`, `protocol margin`, and `prompt budget` with a below-minimum alert.
- `CliCheckRow` renders the shell-quoted `agents-remember curate --check --profile <id>` command with a copy button and states explicitly that preflight runs from the CLI only (no browser outbound probe).

## Relationships

Rendered by `SelectedProfileDetail` in `CuratorPipelineSection.tsx`; imports `useErrorAwareDisclosure` from `DetailSubpage.tsx` and delegates `host_seat` inputs and shared numeric inputs to `CuratorHostSeatFields.tsx`.

## Evidence

- `PromptBudgetBanner`, `CliCheckRow`, and `ExtraBodyEditor` provide live token-budget readouts, copyable CLI-only preflight commands, and lifted invalid-JSON preservation across switches. [1]
- `CuratorProfileFields`, `OpenAiAuthAndOutputRow`, and `OpenAiAdvancedDisclosure` enforce env-var-only `apiKeyEnv` validation, `structuredOutput` selection, error-aware `Advanced` disclosure with `advancedForceOpenSeq`, and `openai_compatible` vs `host_seat` dispatch. [2]

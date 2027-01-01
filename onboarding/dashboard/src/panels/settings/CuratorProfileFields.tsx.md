# dashboard/src/panels/settings/CuratorProfileFields.tsx

## Governing Overview

[overview](overview.md)

## Purpose

Field editor for a selected Curator Pipeline profile, rendering `openai_compatible` fields (or delegating `host_seat` fields to `CuratorHostSeatFields.tsx`), the live computed prompt-budget readout, and the copyable terminal CLI preflight command.

## Code Commentary

- `OpenAiCompatibleFields` and `OpenAiAuthAndOutputFields` render `baseUrl`, `model`, `maxContext`, `maxTokens`, `maxItemsPerBatch`, `apiKeyEnv` (showing an inline `role="alert"` when `isValidEnvVarName` fails so inline secrets are refused), `structuredOutput` (`json_schema` | `json_object` | `none`), `timeoutSeconds`, and `ExtraBodyEditor`.
- `ExtraBodyEditor` integrates with lifted `invalidDraft` and `resetGeneration` owned by `SettingsPanel`: invalid JSON preserves its raw text and error alert across section/profile switches and blocks Save until repaired or reset by Discard/Reload/Save, while valid JSON objects update the draft and clear the lifted error.
- `PromptBudgetBanner` displays live `effective_max_tokens`, optional `harnessOverhead`, `protocol margin`, and `prompt budget` with a below-minimum alert.
- `CliCheckRow` renders the shell-quoted `agents-remember curate --check --profile <id>` command with a copy button and states explicitly that preflight runs from the CLI only (no browser outbound probe).

## Relationships

Rendered by `SelectedProfileEditor` in `CuratorPipelineSection.tsx`; delegates `host_seat` inputs and shared numeric inputs to `CuratorHostSeatFields.tsx`.

## Evidence

- `PromptBudgetBanner`, `CliCheckRow`, and `ExtraBodyEditor` provide live token-budget readouts, copyable CLI-only preflight commands, and lifted invalid-JSON preservation across switches. [1]
- `CuratorProfileFields` and `OpenAiAuthAndOutputFields` enforce env-var-only `apiKeyEnv` validation, `structuredOutput` selection, and `openai_compatible` vs `host_seat` dispatch. [2]

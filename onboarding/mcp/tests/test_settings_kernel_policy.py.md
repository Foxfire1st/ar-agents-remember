# mcp/tests/test_settings_kernel_policy.py

## Governing Overview

overview.md

## Purpose

`test_settings_kernel_policy.py` (260715-CFGUI-L1) pins the pure settings policy layer: the editable allowlist and effective role levels match the identity registry, path operations are refused outside the allowlist, the patcher preserves untouched keys verbatim and never writes null, and candidate validation reports structured conflicts instead of dropping data.

The cases are unit-regression lane members (`mcp/tests/test-evidence-lanes.toml`). The lifecycle catalog declares this module as an exact consumer on two artifact rows. Lane membership and dependency ownership are selection metadata, not execution evidence; this card records source inspection, not a test run.

## Code Commentary

Twelve cases run entirely in memory over plain dictionaries and `tmp_path` sources. No case touches the dirfd writer, the HTTP transport, or the host bridge; they exercise `kernel.settings` and `kernel.agentic_settings` directly through the `_op` helper that builds typed `PatchOperation` values.

### Logic

- `test_editable_roles_and_effective_levels_match_identity_registry` asserts `KNOWN_ROLES <= EDITABLE_ROLES`, that `review-presenter` and `consolidation-reviewer` are editable, and that `EFFECTIVE_ROLE_LEVELS` agrees with `ROLE_LEVELS` for leaf, master and portfolio while being null for `bootstrap` and `review-presenter`.
- `test_allowlist_refuses_duplicates_overlaps_unknowns_and_nulls` pins `duplicate-operation-path`, `overlapping-operation-path`, `null-value-forbidden`, `remove-value-forbidden`, and `path-not-allowlisted` for `languages.python`, `orchestration.gateDelegation`, `orchestration.concurrency.maxParallelLeaves`, a non-editable `strategist` role, and an unknown role field.
- `test_role_specific_step_up_after_tries_and_level_constraints` pins `step-up-forbidden-on-capability`, `after-tries-not-counted-role` for `reviewer` while `worker` may set `afterTries`, `curator-pipeline-forbidden` on a worker harness and on a stepUp harness, `step-up-extra-args-forbidden`, and per-level refusals for a role whose effective level differs; the admitted per-level edits for `consolidation-reviewer`, `manager`, and `architect` pass in the same case.
- `test_request_dtos_forbid_extra_fields_and_full_documents` asserts the wire DTOs reject `bypassCatalog`, a whole `document`, an extra field, a null `set` value, and a value carried on `remove`.
- `test_patcher_preserves_untouched_keys_and_prunes_empty_parents_without_null` keeps `$comment`, `version`, `$rolesClaude`, `languages`, `onboarding`, `crossRepo`, `landing`, `agentNotifier`, `concurrency`, `gateDelegation`, the loop `perLevel` and `perMaster` maps, the `strategist` row, and the worker `extraArgs` verbatim while applying four operations; the removed reviewer row disappears, an existing custom harness keeps its inert and extraArgs fields, a fresh custom harness stays an empty object, and no value in `orchestration` or its roles is null.
- `test_patcher_prunes_all_empty_ancestors_without_leaving_null_families` reduces a document to an empty object after four removals and refuses removing a harness that still holds extraArgs with `harness-has-extra-args`.
- `test_system_specialist_alias_preserved_until_investigator_is_edited` keeps `system-specialist` untouched in both mappings when an unrelated role is edited and validates cleanly without alias warnings; editing `investigator` normalizes the alias in each edited mapping; pre-existing conflicting dual keys raise `conflicting-role-alias` rather than dropping data.
- `test_deferred_extra_args_conflict_and_escape_hatch_removal` reports one `deferred-extra-args-incompatible` conflict naming the target harness and the flag names when a Claude row switches harness, admits the same-request removal as the escape hatch, refuses removal while still targeting Claude with `extra-args-remove-requires-off-claude`, and refuses setting extraArgs with `extra-args-edit-refused`.
- `test_curator_profile_delete_rename_referential_integrity_guard` reports exactly three `curator-profile-in-use` paths for a deleted referenced profile (defaultProfile, the flat curator row, and the per-level curator row) and accepts an atomic rename plus repoint in one request.
- `test_full_strict_merge_validator_and_launch_time_invariants` merges a user candidate with a repo-local layer in memory, refuses an empty `<overwrite>` note, syncs the single service-tier key when only one is edited, reports `conflicting_service_tier` when both are edited with different values, reports `curator-profile-prompt-budget` and `curator-pipeline-profile-not-found` for a tight profile referenced with the wrong case, and refuses an identical stepUp while preserving a notes-only distinction.
- `test_curator_prompt_budget_constants_and_formula_are_single_owned` asserts the backend gate re-exports the kernel constants and that `token_gate.compute_prompt_budget` and `compute_curator_prompt_budget` return the same budget and raise the same message.
- `test_extract_preserved_deferred_keys_lists_non_v1_orchestration_entries` asserts `extract_preserved_deferred_keys` returns sorted dotted paths for non-v1 deferred orchestration keys (`concurrency`, `gateDelegation`, `loops.defaults.{complexity,reviewerReuse}`, `loops.{perLevel,perMaster}`) present on disk and omits v1-editable or absent keys.

### Conventions

- Cases build plain dictionaries and `tmp_path` sources; nothing writes through the dirfd writer or the HTTP transport.
- Refusals are asserted on the typed error `code`, never on message text, except the single-ownership case, which compares the two error messages for equality.
- The alias and service-tier cases assert on the resulting document shape, so a patcher that dropped or nulled data would fail rather than pass silently.

### Invariants And Boundaries

- The cases pin what the policy layer makes impossible: an operation outside the allowlist, a null value, a duplicate or overlapping path, a stepUp on a capability, and a data-dropping patch are each refused.
- The single-ownership case exists so the backend gate cannot drift from the kernel formula; it compares values and messages rather than restating the arithmetic.
- These are focused development cases over in-memory documents. They are behaviour evidence for one policy layer, not full-suite certification or independent review, and this card records source inspection, not a test run.

## Evidence




- The unit-regression lane selects mcp/tests/test_settings_kernel_policy.py; membership selects evidence and establishes no invocation. [1]








- The lifecycle catalog declares this module as an exact consumer on two artifact rows; the dependency-ownership reader consumes that catalog for selection. [2]





- The editable role vocabulary and the effective per-level role map the registry case compares against. [3]
- The batch admission checks that refuse duplicate, overlapping, null-valued, and non-allowlisted path operations. [4]
- The verbatim-preserving patcher that syncs service-tier keys, verifies extraArgs removals, and prunes empty ancestors without writing null. [5]
- The in-memory global and repo-local layer merge the validation cases drive without re-reading disk. [6]
- The candidate validation seam reporting deferred extraArgs conflicts, curator profile references, and launch-time invariants. [7]
- The single-owned fail-closed prompt budget formula and its two constants. [8]

- The backend gate now delegates to the kernel formula and re-exports the same constants. [9]

- The strict request DTOs that forbid extra fields, whole documents, null sets, and values on remove. [10]
- The editable-role and effective-level assertions against the identity registry. [11]
- The allowlist refusals for duplicates, overlaps, unknowns, and nulls. [12]
- The verbatim-preservation and null-free pruning assertions over a document carrying inert and hidden fields. [13]
- The alias preservation, normalization, and conflicting-dual-key refusal. [14]
- The deferred extraArgs conflict, its same-request escape hatch, and the two removal refusals. [15]
- The curator profile referential-integrity guard across defaultProfile and both curator rows. [16]
- The full strict merge validator, launch-time invariant checks, and deferred-key projection coverage. [17]
- The single-ownership comparison between the backend gate and the kernel budget formula. [18]

### Docs References

No Domain Documentation source is configured for this repository; the proving evidence is this repository's own allowlist, patcher, and validation modules and the typed refusals they raise.

No external source is required for this repository-owned settings policy.

### Repo-Internal References

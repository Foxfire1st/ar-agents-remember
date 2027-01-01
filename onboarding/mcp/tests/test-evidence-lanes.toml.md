# mcp/tests/test-evidence-lanes.toml

## Governing Overview

[overview](overview.md)

## Purpose

The canonical evidence-lane catalog: which test modules belong to which lane, so a leaf's checks can name the population they ran. Membership declares the selected population, never that an invocation ran or passed. The current parsed catalog declares the unit-regression lane (including `test_wave1a_tool_inspections.py` alongside `test_multi_language_catalog_soundness.py`, `test_developer_messages_taskless.py`, `test_language_catalog_and_lazy_cache.py`, `test_language_set_and_tags_engine.py`, `test_code_quality_dashboard_lint_scope.py`, `test_family_row_writer_gate_alignment.py`, `test_fast_reference_anchor_validation.py`, `test_crossing_merge_writer_stamp.py`, `test_dependent_deferrals.py`, `test_dependent_deferrals_gate_and_replay.py`, `test_held_reset_delivery.py`, `test_kno_r07_briefs_and_pairing.py`, `test_kno_r07_knowledge_queries.py`, `test_knowledge_index_parse_cache.py`, `test_knowledge_read_defaults.py`, `test_knowledge_read_fast_dependent.py`, `test_knowledge_state_conversion_verdict_ref.py`, `test_launch_identity_brief.py`, `test_launch_identity_confirmation.py`, `test_master_end_document_staleness.py`, `test_memory_verdict_ref.py`, `test_provider_limit_suppression.py`, `test_review_master_claim.py`, `test_review_prewarm.py`, `test_review_open_stages.py`, `test_review_side_build.py`, `test_server_bindings.py`, `test_state_conversion_worklist.py`, and `test_unified_tree_sitter_highlights.py`), the public-contract and integration lanes (including `test_standalone_master_pr_finalize.py`), and the architecture-fitness and stress-durability lanes; stress-durability selects the native stdio memory regression, provider-conformance selects only the opt-in live-host module `test_paseo_live_host_evidence.py`, and migration is empty. No module sits in two lanes, no lane repeats a module, and every named module exists on this tree. The `unit-regression` lane also declares `test_fv3_r01_assumption_materialization.py`, `test_fv3_r01_assumptions_and_handoff.py`, and `test_fv3_r01_task_doc_handoff.py` (source declarations, not execution). The `unit-regression` lane also declares `test_curation_pipeline_backends.py`, `test_curation_pipeline_core.py`, `test_curation_pipeline_settings.py`, `test_l2_it2_writer_shorthand.py`, `test_l2_it3_authoring_fixes.py`, `test_paseo_role_messages_agreement.py`, `test_paseo_role_messages_wait.py`, `test_retried_held_store_callers.py`, `test_retried_held_store_migration.py`, and `test_retried_held_store_remediation.py` (source declarations, not execution), and the `integration` lane declares `test_checkpoint_base_cutoff_integration.py`, `test_curator_pipeline_r100_edge_integration.py`, `test_curator_pipeline_r100_integration.py`, `test_l2_it2_coherence.py`, `test_closed_held_store.py`, and `test_role_launch_terminal_publication.py` (source declarations, not execution).

The integration lane selects the crossing dependent writer test once. It checks that the mounted dry plan uses the settled code tree and that the branch name resolves to its commit.

## Live-host lane registration

`mcp/tests/test_paseo_live_host_evidence.py` is the only module of the `provider-conformance` lane. It carries the pytest marker `integration` through its own `pytestmark`, not through the lane, and its cases run only when the command line names `--live-paseo-host`. `mcp/tests/test_paseo_live_host_world.py`, the host-free check of the same world, is selected once in `unit-regression`. Membership selects evidence and certifies no invocation.

## Side-build regression registration

`mcp/tests/test_review_side_build.py` is selected once in `unit-regression`, in the list's canonical order beside the other review modules. `mcp/tests/test_review_master_claim.py` is selected once in `unit-regression` beside it. `mcp/tests/test_review_prewarm.py` is selected once in `unit-regression` beside them, covering the landing prewarm. `mcp/tests/test_knowledge_index_parse_cache.py` is selected once in `unit-regression`, beside the other knowledge-index modules, covering parse reuse, invalidation, fallback, the store bound and batched proof-answer equality. Membership selects evidence and certifies no invocation or pass.

The four native-attention test modules — `test_attention_native_kinds.py`, `test_attention_native_inputs.py`, `test_attention_notice_store.py` and `test_attention_notice_publication.py` — are declared in `unit-regression`, alongside `test_reader_timeline_spill.py`, `test_review_memory_watch.py`, `test_review_record_presence.py`, `test_route_review_clean_sync_door.py` and `test_reviewer_text_shape.py`. The removed `test_review_verification_observation_model.py` is absent from every lane. Retained L81 accounting, warmup, projection, watcher and budget suites keep their declared lanes; no removed local hosted test is selected as current evidence, and the full release procedure requires the whole current test population.

## Delivered-comparison module registration

`test_review_delivered_comparison.py` is selected once in `unit-regression`. The registration selects evidence rather than certifying that the module executed.

## Native reapply regression registration

test_sync_reapply_merge.py is declared once in unit-regression; lane membership selects evidence and certifies no invocation.

## Instruction renewal regression registration

`test_instruction_digest_renewal.py`, `test_instruction_manifest_renewal.py` and `test_instruction_pointer_renewal.py` are registered in `unit-regression`, immediately after `test_instruction_consistency.py`. These declarations select the renewal regression modules; they establish no test invocation or result. [873]

## Tool-log cancellation and hook prerequisite registration

`test_git_hook_dashboard_prerequisites.py` and `test_mcp_cancelled_tool_log.py` are declared in `integration`; membership selects evidence and claims no execution result.

- The hook-prerequisite and cancelled-tool-log modules are declared in integration. [874]

## Seat tool-server module registration

`test_explainer_seat_tool_server.py` (line 198), `test_launch_seat_server_records.py` (line 374), `test_seat_folder_bounds.py`, `test_seat_forwarder_parts.py` and `test_seat_identity_reader.py` (lines 643-645) are each declared once in `unit-regression`. `test_seat_forwarder_fallback.py`, `test_seat_forwarder_processes.py` and `test_seat_server_sessions.py` (lines 875-877) are each declared once in `integration`, beside `test_paseo_tool_server_start.py` (line 855). The integration members start real forwarder and seat server processes, or run the seat server on a real socket. Membership selects evidence and claims no execution result.

## Code Commentary

The unit-regression lane selects `test_file_briefs.py`, `test_moment_composer.py`, `test_product_start_messages.py` and `test_writer_rule_titles.py`. The integration lane selects `test_checkpoint_memory_ignore.py` and `test_worktree_file_briefs.py`. The unit-regression lane selects `test_recorded_leaf_memory_base.py`. Its source registration names the selected module.

The unit-regression lane selects test_knowledge_reader_media.py; the integration lane selects test_serving_media.py. These declarations select tests and do not establish an invocation result.

`test_sync_cancel_deletions.py` is selected once in `unit-regression`. Its staged and unstaged cancellation assertions remain separate from a record that they executed.

The archived-workspace regression module is selected once in `unit-regression`. The registration makes no claim about a host or test invocation.

Canonical-skill/worklist, generated-copy, correction-guidance, recorded-read-audit and link-target modules, plus the split writer-correction, integration, question-publication and restoration modules, are declared in unit-regression. The catalog declares all seven lane identities with unique, canonically ordered membership lists; selection and canonical order certify no invocation.

test_context_packet_slim.py, test_knowledge_diff_report.py and test_knowledge_name_projection.py are declared in unit-regression. Each is selected once in the parsed catalog; this is membership only and establishes neither execution nor acceptance. The lists are unique and canonically ordered; the naming-projection module precedes overview-order.

The recorded-meaning-effect regression module is selected in unit-regression. Its entry uses the same canonical ordering and exactly-one-lane rules as the existing suite; membership certifies no invocation, timing or product acceptance.

The source-declared `unit-regression` population includes held/native-retirement/set-start, comparison/coherence-file/takeover, shaped answer-row and uv-minimum bootstrap suites. No lane declaration for `test_citation_document_transaction.py` appears anywhere in this file's parsed lane arrays; that module is absent from the current tree and from every current lane. `test_paseo_role_agents.py`, `test_role_message_files.py` and `test_role_message_wording.py` are explicitly registered in `unit-regression`, in the list's canonical order. Source declarations, not prior prose, control those memberships. None of this establishes test execution.

`mcp/tests/test_knowledge_overview_order.py` is registered in `unit-regression`. The current catalog also selects `mcp/tests/test_mik_r53_judgment_rows.py`, `mcp/tests/test_mik_r53_onboarding_gate.py` and `mcp/tests/test_mik_r53_report_only_rules.py` in that lane. These memberships add no lane, population ceiling or evidence-execution claim; the lifecycle catalog independently lists the shared artifacts its source reaches.

The catalog records its declared test-module paths under evidence lanes, not an independently verified inventory of every filesystem module. The parsed lists are unique and sorted within each lane. Source declarations and their loader checks, not this prose, decide current membership. The extracted capsule serving-surface and
memory-opt-out refusal suites remain in `unit-regression`.
`test_context_packet_cli.py`, `test_role_single_server.py` and `test_tool_descriptions.py` are declared in `unit-regression`.

Canonical source
membership is the authority; registration never proves that the tests ran.

The worktree-environment regression module is also in `unit-regression`. Candidate test and
catalog commands use the worktree's own environment as repository tool notes prescribe; the
editable install supplies the candidate source, and test-support imports alone need their
explicit path.

The shared-support settings guard suite is registered in `unit-regression` too.
That suite requires refusal of the account's real settings path and verifies the
recursive support scanner without writing a real account. Its registration is
selection evidence, not an execution or acceptance claim.

The landing, ownership, strict-refusal and dependency-bound suites are selected in `unit-regression`; `test_curator_coherence_closed_out.py` is in `integration`. These catalog memberships select the population and certify no invocation.

The lane list declares module membership; a run executes its collected and filtered selection.

## Direct-grant case lanes

The grant, developer-dashboard, direct-leaf integration-refusal and role-start modules are declared in `integration`; the no-grant closeout-parity module is declared in `unit-regression`. These are catalog maintenance and routing facts, not case counts or a live acceptance result.

## Task-Document Order Lane

`mcp/tests/test_task_document_order.py` is declared in unit-regression between the copies and graph-projection modules. The membership proves no test invocation. Sorted/unique/exactly-one-lane membership remains a catalog property, not an executed suite result.

The conversion-cost scan/split regression module is selected once in unit-regression. The membership certifies no invocation.

## Current scoped contract

`test_capsule_replay_integrity.py`, `test_memory_review_lane.py`, `test_role_capsule_audiences.py`, `test_role_capsule_manifest_edges.py`, `test_role_step_up.py`, `test_step_up_choice_validation.py` and `test_step_up_recovery.py` are selected in `unit-regression`. These registrations add no lane or case-budget policy and certify no invocation or pass.

## Clean-sync regression membership

The clean-sync door module is declared in the unit-regression file population. This is evidence-lane selection metadata, not proof that a named invocation selected or executed the file. Marker filtering and lifecycle consumer membership keep their separate owners.

`test_review_evidence_packet.py`, `test_review_evidence_residuals.py` and `test_review_frame_store.py` are selected in `unit-regression`. Membership selects the population; it certifies no invocation, timing or pass.

## Evidence (retained rows)

Source declarations, mirrors and fixture assertions are not executed acceptance.

## Current Behavior

`test_changeset_cancellation.py` is selected once in `unit-regression`, in canonical order beside `test_changeset_cache.py`.

## The gate-group module

`mcp/tests/test_mik_r177_gate_groups_identical_copies.py` is registered once in `unit-regression`, in the list's canonical order. The membership certifies no invocation; selection is catalog membership only.

- The unit-regression lane declares nineteen canvas case modules.

## The mark-suite module

`mcp/tests/test_mik_r118_r124_marks.py` is declared once in `unit-regression`, in canonical order between `test_memory_scope_task_derivation.py` and `test_mik_r173_card_row_binds_every_copy.py`. The module covers the two record kinds and their writer rules, the staleness a dependent's links derive, the two worklist kinds and the count a landing answers with; it appears in no other lane. The membership certifies no invocation; selection is catalog membership only.

## Developer-message regression membership

`mcp/tests/test_developer_messages.py` and `mcp/tests/test_developer_messages_taskless.py` are each selected once in `unit-regression`, beside the dashboard-host and developer-question modules. The declaration supplies selection metadata; it establishes neither invocation nor pass.

## New-test lane registration

The seven modules are each selected once in `unit-regression`, in the list's canonical order beside their neighbours: `test_curator_instruction_wording.py` after the curator-coherence modules, `test_memory_case_ranges.py` after `test_memory_branch_authority.py`, `test_reconsideration_recovery.py` and `test_reconsideration_repoint.py` after `test_reader_timeline_spill.py`, and `test_writer_case_proofs.py`, `test_writer_command_layouts.py` and `test_writer_command_raise.py` before `test_writer_correction_history.py`. Membership is the catalog's own selection, so it certifies no invocation, timing or pass.

## Dependency-policy refresh registration

`mcp/tests/test_dependency_refresh_automation.py` is selected once in `architecture-fitness`, beside the dependency ownership and evidence-lane modules. `mcp/tests/test_tokens.py` is selected once in `unit-regression`, in the list's canonical order beside `test_token_names.py`. Membership is the catalog's own selection, so it certifies no invocation, timing or pass.

## Publication-settings and merge-admission registration

`test_landing_workflow_setting.py` and `test_publication_merge_admission.py` are each selected once in `unit-regression`, in the list's canonical order. The first covers the landing-workflow setting: the missing key that means `local`, the two implemented values, and the refusals for an explicit null, a non-string and an unknown name. The second covers the publication merge: ordered parents `(B, H)` with `H`'s tree, the shapes that are refused, and the unreadable authority, which grants nothing and does not raise. It does not cover the unreadable-tree refusal: the wrapper raises its own unreadable error when the merge's parents or tree cannot be read, and no case in this module proves that path. Membership is the catalog's own selection, so it certifies no invocation, timing or pass.

## Evidence Scope

This is a current source account, not an executed test, CODE/MEMORY grade, live producer grant or landing result. No Domain Documentation source is configured for this slice; no external-system guarantee is inferred.

## Composed selection evidence

`mcp/tests/test_explainer_browser.py` is declared in `unit-regression`, beside the other explainer suites. Membership selects the population a check names; it does not claim the suite ran or passed.

## Retained Earlier Accounts

> **L184 — INV-1ZKP4R.** The lane list declares module membership; a run executes its collected and filtered selection.

Earlier thirteen-canvas registration account:

>  The current unit-regression lane declares sixteen canvas case modules. The lifecycle catalog declares canvas_host_test_support.py with affected cadence and a shared-builder rationale: host, presenter and route cases use one task, packet, published-revision and comparison shape. Membership and support declarations establish no execution or acceptance.

Registers `mcp/tests/test_curator_pipeline_routing.py` in the `unit-regression` lane.

## Evidence

### Repo-Internal References (renewed)

- The unit-regression lane registers the digest, manifest and pointer renewal test modules after test_instruction_consistency.py; membership establishes no invocation or result. [873]

## Request-locator module registration

`mcp/tests/test_role_handover_locator.py` and `mcp/tests/test_role_locator_replay.py` are each selected once in `unit-regression`, in the list's canonical order: the first between `test_role_first_message.py` and `test_role_instruction_corpus.py`, the second between `test_role_launch_routes.py` and `test_role_message_files.py`. Membership is selection metadata and establishes neither invocation nor pass.

## Retained pre-composition source epoch

## Retired-provider regression memberships

The existing unit-regression lane declares the four surviving L192 regression modules (`test_l192_retired_acknowledgement_reclamation.py`, `test_l192_retired_start_progress.py`, `test_l192_root_advice_has_no_removed_parameter.py`, `test_l192_root_instruction_parameter.py`); the five removed provider-specific L192 modules (`test_l192_projection_watch_roots.py`, `test_l192_provider_safety_prose.py`, `test_l192_provider_status_closure.py`, `test_l192_provider_stop_chain.py`, `test_l192_safety_stop_authority_settings.py`) are absent. The retired `test_provider_current_state.py` is absent. These are catalog selection declarations; they do not establish test invocation, provider behavior, live host execution or acceptance.

## Current source evidence

Membership selects evidence without proving invocation.

`test_memory_quality_source_files.py` is declared in integration. Membership selects evidence and claims no execution result.

`test_role_tool_scope.py` is declared once, in unit-regression, between `test_role_step_up.py` and `test_role_wire_token_budgets.py`; membership selects evidence and certifies no invocation.

`test_tool_schema_compaction.py` is declared once, in unit-regression; membership selects evidence and certifies no invocation.

`test_judged_history_closing_restore.py`, `test_organizational_completion_repair.py`, `test_quality_continuation_declaration.py`, and `test_type_hint_contracts.py` are each declared once in unit-regression in canonical order; membership selects evidence and certifies no invocation. `test_memory_verdict_ref.py` is declared once in `unit-regression` between `test_memory_scope_task_derivation.py` and `test_message_handover_contract.py`, `test_state_conversion_worklist.py` is declared once in unit-regression, and `test_provider_limit_suppression.py` is declared once in unit-regression; membership selects evidence and certifies no invocation.

`test_code_quality_dashboard_lint_scope.py` is declared once, in `unit-regression`, between `test_code_quality_check_scope.py` and `test_code_quality_targeted.py`; membership selects evidence and certifies no invocation.

`mcp/tests/test_kno_r07_briefs_and_pairing.py` and `mcp/tests/test_kno_r07_knowledge_queries.py` are declared once each in `unit-regression` in canonical order; membership selects evidence and certifies no invocation.

- The current lane catalog declares test populations; no invocation or pass is implied.

- The current lane catalog declares test populations; no invocation or pass is implied.

- The current lane catalog retains host-module and other declared populations; lists select evidence and do not establish execution.

- The lane manifest selects mcp/tests/test_paseo_role_agents.py and mcp/tests/test_paseo_role_messages.py in unit-regression. Membership does not establish execution.

- Native reapply remains declared in unit-regression; membership is selection only and the list remains canonically ordered.

- Existing unit-regression lane declares test_task_document_order.py once; membership is selection, not execution.

- The seven retained lane identities select surviving test-module paths and retain test_task_document_order.py.

- The current catalog declares seven lane identities; validator-link-target and the split writer/worklist modules are declared in unit-regression.

- Current declaration account: these seven named modules remain declared in unit-regression; membership selects evidence and establishes no invocation.

- The unit-regression roster declares test_route_review_clean_sync_door.py; membership selects evidence and establishes no invocation.

- Native reapply remains declared in unit-regression; membership is selection only and the list remains canonically ordered.

- The current lane catalog declares test populations; no invocation or pass is implied.

- The current lane catalog retains host-module and other declared populations; lists select evidence and do not establish execution.

- The current unit-regression lane declares nineteen canvas case modules. The lifecycle catalog declares canvas_host_test_support.py with affected cadence and a shared-builder rationale: host, presenter and route cases use one task, packet, published-revision and comparison shape. Membership and support declarations establish no execution or acceptance.

- The seven lane identities remain declared; this is membership, not execution.

- The lane catalog declares seven lanes, and every module path appears once. Stress-durability selects the native stdio memory regression, provider-conformance selects only the opt-in live-host module, and migration is empty. These source declarations establish no execution or passing result.
- The current catalog selects `test_landing_workflow_setting.py` and `test_publication_merge_admission.py`, the existing explainer suites, and `test_dashboard_autostart_after_discovery.py`. The after-discovery suite’s source asserts scheduling after the discovery answer and a no-list first-call fallback through one latch. Membership names the selected population and supplies no invocation or passing result.

- The catalog retains the after-discovery, explainer, publication and landing-workflow cases and the four surviving L192 regression modules; the five removed provider-specific L192 suites and the retired provider-current-state suite have no lane registration.

## Evidence references

- The module the lane names. Anchor: `mcp/tests/test_knowledge_reader_tree_coverage.py` [838]

- The guard and recursive scanner cases carry the support-settings contract. Anchor: `test_the_guard_refuses_the_made_up_real_path_and_creates_nothing`, `test_every_support_write_of_the_user_settings_goes_through_the_guard` [843]

- The full release procedure covers the whole current test population; catalog loading rejects missing and stale module memberships. [872]

- The three R53 modules remain declared in unit-regression. Membership proves no invocation or PASS. Anchor: file [848]

- The unit-regression lane includes the four modules delivered by KNO-L4. [879]

- Extracted capsule surface suite in unit-regression Anchor: `test_capsule_serving_surface.py` Anchor: file [835]

- Opt-out refusal suites in unit-regression Anchor: `test_memory_opt_out_refused_routes.py` Anchor: file [836]

- The worktree-environment regression module belongs to unit-regression. Anchor: file [841]

- The lane catalog selects mcp/tests/test_application_guards.py once in unit-regression. This declaration records selection, not invocation or a passing result. Anchor: file [842]

- The unit-regression lane selects the three MIK-R53 modules and `test_citation_fix_documents.py`. [844]

- The recorded-meaning test module is selected once in unit-regression; registration asserts no invocation or acceptance. Anchor: file [845]

- Native reapply remains declared in unit-regression; membership is selection only and the list remains canonically ordered. Anchor: file [847]
- Existing unit-regression lane declares test_task_document_order.py once; membership is selection, not execution. Anchor: file [849]

- The reopened-workspace regression module is declared in unit-regression; this selects evidence and certifies no execution. Anchor: file [852]

- The deletion-cancellation module is declared once in unit-regression; membership selects tests and proves no invocation. Anchor: file [853]

- The conversion-cost module is declared in unit-regression; selection is not execution. Anchor: file [854]

- Native reapply remains declared in unit-regression; membership is selection only and the list remains canonically ordered. Anchor: file [857]

- The lane manifest registers the three review-evidence modules test_review_evidence_eof.py, test_review_evidence_packet.py and test_review_evidence_residuals.py, and test_review_frame_store.py, once each in unit-regression. Membership does not establish execution. Anchor: file [860]

- Developer-message tests are selected once in the existing unit-regression lane. Anchor: mcp/tests/test_developer_messages.py. Anchor: mcp/tests/test_developer_messages.py. Anchor: file [862]

- The current source declares lane membership, including the three MIK-R53 modules in unit-regression. Membership does not establish invocation or PASS. Anchor: file [866]

- The lane catalog selects landing-workflow, publication-merge, explainer and after-discovery regressions; the after-discovery source asserts scheduling after the discovery answer and a no-list first-call fallback through one latch. These are declarations and source assertions, not execution. [868]

- The browser suite is selected in the unit-regression lane. Anchor: file [871]

- The integration lane registers the crossing dependent writer test once. [878]

- The unit lane selects both Lean test modules. [875]

- The `unit-regression` lane selects `mcp/tests/test_githooks_l29_repairs.py` and `mcp/tests/test_sync_commit_check.py`. [880]

- The unit-regression lane selects `mcp/tests/test_code_quality_dashboard_lint_scope.py` once between `test_code_quality_check_scope.py` and `test_code_quality_targeted.py`; membership selects evidence and certifies no invocation. [907]

- The current lane catalog declares test populations; no invocation or pass is implied. [924]

- `mcp/tests/test_master_end_document_staleness.py` is declared once in `unit-regression` in canonical order; membership selects evidence and certifies no invocation. [912]

- `mcp/tests/test_state_conversion_worklist.py` is registered once in `unit-regression`. [913]

- `mcp/tests/test_kno_r07_briefs_and_pairing.py` and `mcp/tests/test_kno_r07_knowledge_queries.py` are declared once each in `unit-regression` in canonical order; membership selects evidence and certifies no invocation. [934]

- `mcp/tests/test_provider_limit_suppression.py` is registered once in `unit-regression` at line 521 (773 `unit-regression`, 3 `public-contract`, 138 `integration`, 26 `architecture-fitness`, 1 `provider-conformance`, 1 `stress-durability`, 0 `migration` = 942 total). [936]

- Lane lists retain one path per module, with the worktree-environment guard `test_worktree_own_environment.py` registered in unit-regression. [941]
- Five seat tool-server modules are declared once in `unit-regression`. [942]
- Three seat tool-server modules (`:885-887`) are declared once in `integration`, beside `test_paseo_tool_server_start.py` (`:865`). [943]













- The current lane catalog retains host-module and other declared populations; lists select evidence and do not establish execution. [925]





























- The current lane catalog declares test populations; no invocation or pass is implied. [926]





























- The current lane catalog retains host-module and other declared populations; lists select evidence and do not establish execution. [927]





























- The seven lane identities remain declared; this is membership, not execution. [928]





























- The four DEP-R07 type-checker defect regression modules are declared once each in unit-regression in canonical order; membership selects evidence and certifies no invocation. [933]



























- The parsed catalog declares each module path once across the seven lanes, including `test_cli_curate.py`, thirty-six `test_curation_pipeline_*.py` modules in `unit-regression` (plus `test_curation_pipeline_hardened_e2e_integration.py` in `integration` and `test_curation_pipeline_rails.py` in `architecture-fitness`), and the FV3-R03 verification suites (`test_fv3_r03_verification_bootstrap_and_cli.py` and `test_fv3_r03_verification_runner.py`) in `unit-regression`; the four settings-page modules join the same unique, canonically ordered lists. [938]

















- `mcp/tests/test_curation_pipeline_core.py` is registered once in `unit-regression` in canonical order; membership selects evidence and certifies no invocation. [945]

- The `integration` lane declares `mcp/tests/test_reopen_spine_ref_qualification_cas_checkout_integration.py` once in canonical order; membership selects evidence and establishes no execution or pass. [946]

## Settings-page test registration

The catalog now declares four settings-page modules. `mcp/tests/test_settings_catalog_and_repo_edges.py`, `mcp/tests/test_settings_dirfd_writer.py` and `mcp/tests/test_settings_kernel_policy.py` are each selected once in `unit-regression`, in the list's canonical order beside the other serving and settings-adjacent suites. `mcp/tests/test_settings_http_api.py` is selected once in `integration`, beside the other serving integration modules. These declarations select the population a check names; they establish no invocation, timing, pass or acceptance, and no lane, population ceiling or case budget changes.



- The lane catalog declares the four settings-page modules: three in `unit-regression` and `test_settings_http_api.py` in `integration`; membership selects evidence and certifies no invocation. [948]


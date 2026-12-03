# mcp/tests/evidence-lifecycle.toml

## Current paired source contract — scoped assertions and incoming catalogs

The settings-guard and portable Node-lockfile artifact rows each declare the file-brief, moment, product-start, writer-title, checkpoint-ignore and worktree-brief test modules as exact consumers. These six modules extend 16 existing artifact consumer lists. Existing artifact consumer lists also declare the three BUG-R58@v2 deferred held-seat test modules (`mcp/tests/test_deferred_held_seat.py`, `mcp/tests/test_deferred_held_seat_archive.py`, and `mcp/tests/test_deferred_held_seat_closing.py`) and `mcp/tests/test_held_reset_delivery.py` (on five shared support/fixture consumer rows: `_user_settings_guard.py`, `fixtures/repository_profiles/node/package-lock.json`, `paseo_launch_test_support.py`, `paseo_role_tools_test_support.py`, and `paseo_runtime_test_support.py`) as exact consumers without adding contracts or artifacts. Under `261112-KNO-L12`, the catalog adds one permanent `shared-support` artifact `mcp/tests/multi_language_soundness_fixtures.py` (`owner = "multi-language-catalog-soundness"`, replacement node `node:mcp/tests/test_multi_language_catalog_soundness.py::test_15_core_pilots_positive_binding_wrappers_and_negative_soundness`, exact consumer `mcp/tests/test_multi_language_catalog_soundness.py`), and declares `mcp/tests/test_multi_language_catalog_soundness.py` on `_user_settings_guard.py`, portable Node `package-lock.json`, and `knowledge_conversion_test_support.py`. Under `261112-KNO-L13`, `mcp/tests/test_unified_tree_sitter_highlights.py` is declared as an exact consumer of `_user_settings_guard.py` and the portable Node `package-lock.json` fixture without adding contracts or artifacts. `mcp/tests/test_knowledge_read_fast_dependent.py` is likewise declared as an exact consumer of `_user_settings_guard.py` and the portable Node `package-lock.json` fixture without adding contracts or artifacts. `mcp/tests/test_knowledge_read_defaults.py` is declared as an exact consumer on six existing support/fixture rows (`_user_settings_guard.py`, `fixtures/repository_profiles/node/package-lock.json`, `knowledge_conversion_test_support.py`, `knowledge_index_test_support.py`, `knowledge_rows_test_support.py`, and `writer_worklist_test_support.py`) without adding contracts or artifacts. `mcp/tests/test_fast_reference_anchor_validation.py` is declared as an exact consumer on twelve existing support/fixture rows (`_user_settings_guard.py`, the nine `fixtures/knowledge_files/` Doc14 fixture rows, `fixtures/repository_profiles/node/package-lock.json`, and `knowledge_validator_test_support.py`) without adding contracts or artifacts.

## Live-host world artifacts

Two permanent `shared-support` artifacts serve the live-host lane: `mcp/tests/paseo_live_host.py` (the disposable world that installs and starts the build's pinned Paseo host with the packaged plugin through the product's `paseo provision` and `paseo stop`) and `mcp/tests/live_host_role_stub.py` (the stdio stand-in for the `agents-remember-task` server whose only tool is `role_message`). Both have authority `internal-hand-authored`, category `provider-conformance`, fidelity `independent-boundary` and cadence `provider-bump`. Both are owned by, and replaced through, the contract `paseo-live-host-world`, whose evidence node is `mcp/tests/test_paseo_live_host_evidence.py::test_a_hand_off_turn_is_read_through_refetch_and_a_later_turn_keeps_its_own_rows`. Their exact consumers are `test_paseo_live_host_evidence.py` and `test_paseo_live_host_world.py`. Both modules are also derived consumers on the settings-guard and portable Node-lockfile rows. These are declarations, not invocation evidence.

The current parsed catalog declares 19 contracts and 128 artifacts (including the permanent `shared-support` artifacts `mcp/tests/multi_language_soundness_fixtures.py` and `mcp/tests/dependent_deferrals_test_support.py`, consumed by `mcp/tests/test_dependent_deferrals.py` and `mcp/tests/test_dependent_deferrals_gate_and_replay.py`, which are also registered on the existing support/fixture consumer lists).

`mcp/tests/test_review_side_build.py` is declared as an exact consumer on five existing support/fixture rows: `mcp/tests/_user_settings_guard.py`, `mcp/tests/anchor_fixture_models.py`, `mcp/tests/fixtures/repository_profiles/node/package-lock.json`, `mcp/tests/knowledge_index_test_support.py`, and `mcp/tests/knowledge_rows_test_support.py`. The registration adds no contract or artifact and certifies no invocation.

## Master-claim consumer registration

`mcp/tests/test_review_master_claim.py` is declared as an exact consumer on two existing rows — the canonical user-settings guard and the portable Node lockfile — so the working-set claim's tests are reachable through the same governed support they import. The registration adds no contract or artifact and certifies no invocation.

The current parsed catalog declares 19 contracts and 128 artifacts (including the permanent `shared-support` artifacts `mcp/tests/multi_language_soundness_fixtures.py` and `mcp/tests/dependent_deferrals_test_support.py`, consumed by `mcp/tests/test_dependent_deferrals.py` and `mcp/tests/test_dependent_deferrals_gate_and_replay.py`, which are also registered on the existing support/fixture consumer lists). Nine existing artifact rows (`_user_settings_guard.py`, `closeout_input_test_support.py`, `curator_coherence_test_support.py`, `fixtures/repository_profiles/node/package-lock.json`, `fixtures/repository_profiles/node/package.json`, `integration_branch_authority_test_support.py`, `repository_profile_test_support.py`, `transaction_only_worktree_delivery_test_support.py`, `writer_worklist_test_support.py`) also declare `mcp/tests/test_memory_verdict_ref.py` as an exact consumer (dependency reachability, not execution). The settings guard, portable Node lockfile and read-boundary oracle support each name `test_recorded_leaf_memory_base.py` as an exact consumer. The bounded native tool-server memory contract names the stdio regression as its executable evidence and the corpus, fixture, driver and receipt reader as its permanent support. Compared with base91bb7e2d, L57 adds two permanent integration/local-composition shared supports: `review_curator_fixture_support.py`, with three consumers and an integrity-rejection replacement node, and `reviewer_leaf_view_support.py`, with five consumers and a real-child-parity replacement node. The current catalog declares three exact consumers for `review_curator_fixture_support.py` and eight for `reviewer_leaf_view_support.py`. The latter includes `test_review_validation_reuse.py`. The merged A3 snapshot had three and seven. Eight existing artifact consumer lists change; that earlier delta preserved then-existing non-consumer fields and contract rows. Three permanent shared-support artifacts cover reconsideration setup, writer-correction fixtures and the native persisted-worklist prerequisite; their replacement nodes and exact consumer lists declare reusable evidence ownership, not invocation. The earlier 12-contract/70-artifact catalog preceded these support declarations. Its regeneration account—25 added settings-guard consumers and six deleted plus one duplicate Node-fixture consumers removed—remains historical, as do the older 14-contract/102-artifact populations. Source-owned canonicalization preserves unaffected lifecycle metadata and applies the owner’s complete supported delta.

`mcp/tests/test_tool_progress.py` is declared as an exact consumer of the canonical user-settings guard (`mcp/tests/_user_settings_guard.py`), `mcp/tests/curator_coherence_test_support.py`, the portable Node-profile `mcp/tests/fixtures/repository_profiles/node/package-lock.json` and `mcp/tests/writer_worklist_test_support.py`; the catalog keeps 19 contracts and 128 artifacts, and these declarations establish dependency reachability rather than an execution receipt.
The crossing dependent writer test consumes the existing canonical user-settings guard, portable Node lockfile and knowledge-writer test support. The manifest records those relationships as catalog data.

The held catalog declares consumers for held queues, native retirement, role_start_set, comparison changesets, the citation/quality/packaging shaped memory-tool row modules, coherence file transport, takeover and uv-minimum bootstrap modules. The permanent tool_answer_l110_rows support has an artifact declaration and a replacement test node. The role-agent and role-message declarations remain on the existing settings-guard, Node-lockfile, Paseo-launch and Paseo-runtime rows, and the settings-guard and Node-lockfile rows also declare the four native-attention modules, with `test_attention_native_inputs.py` declared on the Paseo-runtime row. test_paseo_role_agents.py is declared on settings-guard, Node-lockfile and Paseo-runtime; test_role_message_files.py on those three plus Paseo-launch; test_role_message_wording.py on Node-lockfile. These are present catalog declarations, not a source-diff account or evidence of invocation. Node-lockfile membership follows the syntactic dependency oracle and does not by itself establish use of that particular fixture. The existing nine Doc14 fixture rows and validator support also declare `test_mik_r53_judgment_rows.py` and `test_mik_r53_report_only_rules.py`; writer support declares judgment_rows and onboarding_gate; the Node lockfile row declares all three. This extends consumer reachability only, not artifact/contract identity, lane assignment or execution.

The exact consumer lists for the existing settings guard (`_user_settings_guard.py`), portable Node lockfile (`fixtures/repository_profiles/node/package-lock.json`), Paseo launch support, Paseo role-tools support and Paseo runtime support now also name `mcp/tests/test_developer_messages.py` and `mcp/tests/test_developer_messages_taskless.py`. Registration establishes dependency reachability; it does not establish a test invocation or change a lane, fixture authority, replacement contract or native-host qualification.

The workflow, launch, sweep, table and other split supports retain explicit replacement nodes and lifetimes. These are source declarations of reuse and ownership, not test invocation or a newly measured evidence lifetime.

## Prewarm consumer registration

`mcp/tests/test_review_prewarm.py` is declared as an exact consumer on five existing support/fixture rows: `mcp/tests/_user_settings_guard.py`, `mcp/tests/anchor_fixture_models.py`, `mcp/tests/fixtures/repository_profiles/node/package-lock.json`, `mcp/tests/knowledge_index_test_support.py`, and `mcp/tests/knowledge_rows_test_support.py`. The registration adds no contract or artifact and certifies no invocation.

## Crossing-history and lean-anchor consumers

Existing artifact consumer lists also name `test_crossing_history_interruption.py`, `test_crossing_knowledge_writer.py`, `test_knowledge_crossing_git_paths.py`, `test_lean_card_citations.py`, `test_lean_symbol_anchors.py` and `test_worktree_sync_crossing_history.py`. Every module exists on this tree. These memberships account for dependency reachability; they establish no execution or passing result.

## Instruction-renewal regression consumers

The existing canonical user-settings guard (`mcp/tests/_user_settings_guard.py`) and portable Node-lockfile fixture (`mcp/tests/fixtures/repository_profiles/node/package-lock.json`) each declare `mcp/tests/test_instruction_digest_renewal.py`, `mcp/tests/test_instruction_manifest_renewal.py` and `mcp/tests/test_instruction_pointer_renewal.py` as exact consumers. These memberships account for the renewal test modules' dependency reachability; they establish no execution or passing result.

## Consumer declarations for the delivered-comparison module

`test_review_delivered_comparison.py` is now named by the canonical user-settings guard's consumer list and by the portable Node-lockfile fixture's consumer list, which are the two source-derived lists the evidence-lifecycle validator checks for a new governed module. Membership establishes dependency reachability; it does not establish that the module ran.

## Dependency-policy refresh consumer declarations

`mcp/tests/test_dependency_refresh_automation.py` and `mcp/tests/test_tokens.py` are declared as exact consumers of `_user_settings_guard.py` and the portable Node `package-lock.json` fixture, in both consumer lists. These registrations change consumer membership only: no contract or artifact is added, the catalog retains 19 contracts and 128 artifacts, and each of the two shared rows now names 865 consumers. Membership is dependency accounting, not test execution.

## Parse-cache test consumer registration

`mcp/tests/test_knowledge_index_parse_cache.py` is declared as an exact consumer of the six existing support and fixture rows the source-derived ownership names: `mcp/tests/_user_settings_guard.py`, `mcp/tests/anchor_fixture_models.py`, `mcp/tests/fixtures/repository_profiles/node/package-lock.json`, `mcp/tests/knowledge_index_test_support.py`, `mcp/tests/knowledge_review_fact_test_support.py` and `mcp/tests/knowledge_rows_test_support.py`. The registration adds no contract or artifact and certifies no invocation.

## Tool-log cancellation and hook prerequisite consumers

The catalog declares `test_mcp_cancelled_tool_log.py` as an exact consumer of `_user_settings_guard.py`, `curator_coherence_test_support.py`, `tool_answer_l110_rows.py` and the Node fixture lockfile, and `test_git_hook_dashboard_prerequisites.py` as an exact consumer of the settings guard and the lockfile. These are source declarations, not invocation.

## Seat tool-server support and consumers

`mcp/tests/seat_forwarder_support.py` is a permanent `shared-support` artifact of owner `seat-tool-server`, with category `integration`, fidelity `process-race` and cadence `affected`. Its exact consumers are `test_paseo_tool_server_start.py`, `test_role_tool_scope.py`, `test_seat_forwarder_fallback.py`, `test_seat_forwarder_processes.py` and `test_seat_identity_reader.py`, and its replacement contract is the node `mcp/tests/test_seat_forwarder_processes.py::test_twenty_threads_that_start_at_once_share_one_server`. The six `test_seat_*` modules, `test_explainer_seat_tool_server.py` and `test_launch_seat_server_records.py` are exact consumers of `_user_settings_guard.py` and the portable Node-profile `package-lock.json`. `test_explainer_seat_tool_server.py` is also declared on `canvas_host_test_support.py` and `explainer_host_test_support.py`. `test_launch_seat_server_records.py` is also declared on `paseo_launch_test_support.py`, `paseo_role_tools_test_support.py` and `paseo_runtime_test_support.py`, and `paseo_launch_test_support.py` and `paseo_runtime_test_support.py` also declare `test_paseo_tool_server_start.py`. Membership is dependency accounting and certifies no invocation.

## Governing Overview

The catalog declares `test_converted_onboarding_baseline.py` as a permanent unit-regression/local-composition migration proof owned by `memory/baseline.py`, with its stale-anchor refusal/repaired-adoption case as replacement node. Existing support/fixture consumer lists include the new census, publication-owner and note-revision suites. These are ownership and reachability declarations, not execution receipts.

[overview](overview.md)

## Purpose

### Historical STOP-delta source contract (prior epoch, not L162)

Owners, authority, category, fidelity, cadence, lifetime, introduction provenance and replacement contracts remain distinct from consumer membership; membership establishes neither execution nor acceptance.

Unaffected contracts and typed provenance remain; the L162 current consumer declarations are the Node-lockfile and canonical user-settings guard memberships described below. Landed L61 guard consumers coexist with those declarations.

Metadata and consumer membership remain declarations.

The machine-readable inventory declares durable test-evidence ownership and replacement: shared support, fixtures, recordings, recording generators and migration proofs. Each governed artifact has a row for its path, kind, authority, owner label, category, fidelity, cadence, source/version, introduction, lifetime, replacement and consumer scope. Contract rows bind stable identities to an existing owner file and exact executable evidence node. load_evidence_inventory in mcp/test_support/agents_remember_test_support/testing/evidence_lifecycle.py validates schema, declarations, source-derived consumers, node selectors and governed-file coverage. These declarations are not execution proof.

`evidence-lifecycle.toml` declares durable evidence ownership, lifetime and replacement contracts. The current comparison changeset test is an exact-scope consumer of eight artifact rows; this is catalog membership, not a claim that an invocation ran or passed.
## Parked-candidate test support consumers

`mcp/tests/test_sync_parked_candidate.py` is an exact consumer of four existing support artifacts: `checkpoint_landing_test_support.py`, `curator_coherence_test_support.py`, `knowledge_conversion_test_support.py` and `writer_worklist_test_support.py`, and the settings guard and Node lockfile rows name it too. Its identical-byte review-rebinding case reaches that shared support through the existing real-tool fixture helpers. Registration is reachability accounting, not test execution or acceptance.

## Current master-retirement readiness registration

`mcp/tests/test_master_retirement_readiness.py` also consumes the existing `mcp/tests/lifecycle_enclosure_test_support.py` artifact. This declaration is reachability accounting, not an execution receipt.

## Current master-retirement registration

The curator_coherence_test_support.py artifact declares test_abandoned_series_closeout.py, test_master_retirement.py and test_standalone_master_retirement.py among its consumers; the Node lockfile artifact declares both retirement modules. This describes the held declarations, not an addition history or a test result.

## Native reapply regression registration

The existing Node-profile package-lock.json artifact declares test_sync_reapply_merge.py as a consumer; membership certifies no invocation.

## L110 transitive refusal-suite consumer

The existing `tool_answer_l110_rows.py` artifact includes `test_legacy_refusal_envelope.py` among its exact consumers. The refusal suite imports `ROW_CASE_FRAMEWORK_KEYS` from `test_tool_answer_table`, which re-exports it from `tool_answer_table_support`; that support imports `L110_ROW_DATA` from `tool_answer_l110_rows`. Registration adds no artifact or replacement contract and proves no test invocation or acceptance. Other consumers and all non-consumer lifecycle fields remain unchanged.

### Reopened workspace regression consumers

The existing `_user_settings_guard.py`, Node-profile `package-lock.json` and `paseo_runtime_test_support.py` artifacts declare `test_paseo_reopened_workspace.py` as a consumer. These consumer declarations do not establish test execution.

## Code Commentary

Both Lean test modules are registered as exact consumers of the settings guard and Node lockfile. The settings guard runs through the suite’s autouse fixture. The card citation module uses conversion support, and the symbol anchor module uses writer support.

The existing settings-guard and portable Node-lockfile artifacts each declare test_knowledge_reader_media.py and test_serving_media.py among their exact consumers. These memberships retain the artifacts’ owners, lifetimes and replacement contracts.

The deletion-cancellation module is declared as a consumer of the existing `_user_settings_guard.py` and Node-profile `package-lock.json` artifacts. Membership is dependency accounting, not proof of runtime artifact use or test execution.

The role-tool-scope module, `test_role_tool_scope.py`, is declared as an exact consumer of the existing `_user_settings_guard.py` and Node-profile `package-lock.json` artifacts, and of no other artifact; membership is dependency accounting and certifies no invocation.

The tool-schema-compaction module, `test_tool_schema_compaction.py`, is likewise declared as an exact consumer of the existing `_user_settings_guard.py` and Node-profile `package-lock.json` artifacts, and of no other artifact; membership is dependency accounting and certifies no invocation. `test_state_conversion_worklist.py` is declared as an exact consumer of `_user_settings_guard.py` and the portable Node-profile `package-lock.json` artifacts; membership is dependency accounting and certifies no invocation. `test_family_row_writer_gate_alignment.py` is declared as an exact consumer of `_user_settings_guard.py`, the portable Node-profile `package-lock.json`, `knowledge_writer_test_support.py`, and `writer_worklist_test_support.py`; membership is dependency accounting and certifies no invocation. `test_standalone_master_pr_finalize.py` is declared as an exact consumer of `_user_settings_guard.py`, portable Node-profile `package-lock.json`, and `tool_answer_l111_test_support.py`; membership is dependency accounting and certifies no invocation. `test_provider_limit_suppression.py` is declared as an exact consumer of `_user_settings_guard.py`, portable Node-profile `package-lock.json`, and `paseo_runtime_test_support.py`; `test_language_set_and_tags_engine.py` is declared as an exact consumer of `_user_settings_guard.py`, portable Node-profile `package-lock.json`, and `knowledge_conversion_test_support.py`; membership is dependency accounting and certifies no invocation.

The four DEP-R07 type-checker defect regression modules (`test_judged_history_closing_restore.py`, `test_organizational_completion_repair.py`, `test_quality_continuation_declaration.py`, and `test_type_hint_contracts.py`) are declared as exact consumers of `_user_settings_guard.py` and the portable Node-profile `package-lock.json` artifact, and `test_organizational_completion_repair.py` is additionally declared on `fixtures/repository_profiles/node/package.json` and `repository_profile_test_support.py`. Membership is dependency accounting and certifies no invocation.

The master-end document-staleness module, `test_master_end_document_staleness.py`, is declared as an exact consumer of the existing `_user_settings_guard.py` and Node-profile `package-lock.json` artifacts, and of no other artifact; membership is dependency accounting and certifies no invocation.

The dashboard oxlint scope test module, `mcp/tests/test_code_quality_dashboard_lint_scope.py`, is declared as an exact consumer of the existing `_user_settings_guard.py` and Node-profile `package-lock.json` artifacts; membership is dependency reachability accounting, not test execution.

The four KNO-R05@v3 consolidator test modules (`test_consolidation_pass.py`, `test_consolidation_state.py`, `test_consolidator_role.py`, and `test_knowledge_consolidation_proposal.py`) extend 13 existing exact artifact consumer lists (including `_user_settings_guard.py` and the portable Node-profile `package-lock.json` at 865 consumers each, plus `knowledge_review_fact_test_support.py` at 43 consumers); the catalog retains 19 contracts and 128 artifacts, and membership is dependency accounting rather than execution.

The exact derived consumer list for writer_worklist_test_support.py declares test_closeout_live_gate.py and test_workspace_wake_zero_census.py. The settings-guard and Node-fixture canonicalization only restores validator-link-target ordering, without changing those two membership sets. The complete owner-generated repair spans both catalogs and reinterprets no category, scope, guard, limit or replacement contract.

The current artifact paths and every exact consumer list are canonically sorted. The eight L109 fixture blocks retain their identities and nonconsumer fields. The retained L109 consumer edges declare the diff-report, naming-projection and paging modules. The current refusal suite is also declared on existing reader fixtures and shared supports, through its answer-table import. These memberships add no artifact and certify no invocation.

The current Node-lockfile artifact still declares native reapply and now also task-document Order; membership alone proves no invocation.

Native reapply and task-document Order remain declared on the existing Node lockfile artifact; task-document Order also remains on the settings guard. Declarations and canonical ordering establish no invocation or acceptance. The current parsed inventory is 19 contracts/128 artifacts.

### Current Contract

The shared review-fact fixture is a permanent, affected test-support artifact. Its row names the replacement test and 44 exact consumers, with no implication that a consumer ran.

The current source TOML retains the `canvas-host-and-presenter-cases` contract and its shared-support artifact. The retired closeout fixture-support artifact is absent from this current catalog. The remaining R111 shaped-row support retains its declaration and replacement contract. Counts are source inventory, not executed catalog validation or acceptance.
Native source-reference currency alone cannot establish semantic correspondence.

The catalog includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census.

The existing `paseo_launch_test_support.py` shared-support row now describes the hand-written stateful `FakeRuntime` and catalog as well as independently derived launch expectations. Its rationale explains shared launch/status/document-chat use and extraction for the file-size rail. The same permanent in-process artifact and `paseo-launch-given-to-agent-cases` replacement contract remain; these declarations establish ownership/reachability, never execution or acceptance.

### Recorded reviewer judgments

The portable L37 attempt-1 and attempt-2 history fixtures are separate permanent fixture artifacts for the same recorded-meaning regression consumer. Their retained raw row bytes are not rewritten by canonical catalog order. The catalog also lists actual shared test support consumed by that module. These registrations declare evidence ownership and replacement, never that a test invocation, writer or closeout ran.

test_bootstrap_converted_onboarding.py is declared on the curator-coherence and Node lockfile artifact rows. Its test_worktree_support import reaches curator-coherence support; Node membership is syntactic dependency accounting. These declarations do not prove a bootstrap invocation.

The overview-order test module is a consumer of twelve existing artifact rows, alongside the existing validator cases. The catalog has no artifact or contract identity for the overview-order test module itself. The separate lane catalog assigns its unit-regression membership. These declarations describe source reachability and selection, not a test invocation or acceptance.

### Structure

The old coherence-record fixture retains its external-recorded catalog provenance and permanent compatibility purpose. Its current bytes are a declared derivative: eight original-machine home-prefix occurrences were retargeted to `/home/test`, so the retained exact-byte source pin does not authenticate this derivative. The production-model loading test documents that discrepancy; neither catalog permanence nor loading makes it current coherence authority. The landing/gate suites register their actual shared support consumers, never a new execution claim.

- Two top-level values: `schema_version = "ar-test-evidence-lifecycle/v3"` and
  `large_fixture_bytes`, the size from which any non-source file under `mcp/tests` counts as a
  governed fixture.
- `[[contract]]` rows with `id`, `owner` (an existing file) and `evidence_node` (a file and an exact
  `::` selector of an existing function or method). Every contract must be referenced by at least
  one artifact.
- `[[artifact]]` rows with `path`, `kind`, `authority`, `owner`, `category`, `fidelity`, `cadence`,
  `source_version_or_generator`, `introduced_by`, `lifetime`, either `permanence_rationale` or
  `expires_after`, `replacement_contract` (`contract:<id>` or `node:<file>::<selector>`),
  `consumer_scope` and `consumers`.
- consumer_scope = "exact" declares test modules, "exact-source" declares source files, and "all-tests" derives every current test module without duplicating that population in the catalog. The loader accepts an absent or empty consumers value for all-tests.

The catalog places artifact rows before contract rows. Canonicalization preserves the order in which table kinds first appear, then sorts contract rows by `id` and artifact rows by `path`.

### Which files need a row

`governed_artifact_paths` in `evidence_governance.py` decides it. Under `mcp/tests` these are: data
files (`.json`, `.jsonl`, `.yaml`, `.yml`, `.csv`, `.bin`), Python files that are not test modules,
files whose name has a task or date shape (the word `baseline` or six digits as a part of the name),
and any non-source file of at least `large_fixture_bytes` bytes. The lane manifest
`mcp/tests/test-evidence-lanes.toml` and the Python files directly in `scripts/e2e_harness` are
governed too. This catalog itself is not. The loader checks both directions: a governed file
without a row and a row without a governed file are both findings. The catalog also holds the
shared supports of the Paseo runtime, launch and sandbox tests, each with its declared fidelity
and exact consumers; a declaration records fixture ownership, never that evidence ran.

### Canonical form

The contract rows are ordered by `id`, the artifact rows by `path`, and every `consumers` list is in
ascending order, without duplicates, written as `consumers = [`, one path per line, `]`. The loader
refuses a catalog that is not in this form; each finding names the row and the command that repairs
it:

```text
PYTHONPATH=mcp/test_support mcp/.venv/bin/python -m agents_remember_test_support.testing.evidence_lifecycle --project-root . --write
```

Run this candidate command in the code worktree's environment, built as the repository tool notes
say. Its editable install supplies `mcp/src`; only the uninstalled `mcp/test_support` needs the
explicit path. The worktree-environment regression module is a consumer of the Node lockfile
fixture through the repository test support; this registration changes no artifact's guarantee.

The command rewrites both the lifecycle and lane catalogs. It orders rows and lists, deduplicates list values, and derives non-empty exact/exact-source consumer sets from source. If no consumer is derived, it keeps the list and reports that fact; missing-file lines are dropped when the existing row has a surviving consumer. It adds or removes no table row and leaves non-list metadata intact. It accepts readable inline lists and rewrites them to one path per line. Unparseable TOML, duplicate rows, unreadable table/list forms, list comments, CRLF or incomplete/ambiguous dependency facts cause refusal before either file is written. The loader separately refuses non-canonical layouts.

### Maintaining the file

- A change that adds a test file lists the file in its lane in the lane manifest and runs the
  command. The command adds the file to every `consumers` list the source tree supports. No line of
  this catalog is typed by hand for it.
- A change that adds a governed file (a support module, a fixture, a recording) adds its
  `[[artifact]]` row by hand, and a `[[contract]]` row when the artifact's replacement is a new
  contract identity; the command then orders the rows and derives the consumers.
- A change that retires a governed file removes its row by hand, and its contract row when nothing
  else references it. The command removes no row: it names a row whose artifact file does not
  exist, and the loader refuses that row.

- The governed files equal the cataloged paths in both directions.

### Registering a test module

A new test module declared by the syntactic dependency oracle is included on each corresponding exact artifact row. The Node lockfile row declares test_reviewer_worklist_process.py and test_reviewer_worklist_reads.py. Such membership is dependency accounting; the basename literal rule does not on its own show that either module read this specific Node-profile fixture.

### Merging

`.gitattributes` declares `merge=union` for this file. When two changes add lines to the same list,
Git keeps both sides' lines and reports no conflict. A union merge can damage the file in four
ways. The loader refuses each of them. It runs in the validator command (Git hook gate, quality
plan), in the selection graph and in `test_the_repository_catalogs_are_in_canonical_form`, which a
default unit run includes.

- A line that both sides added can remain twice, and the merged list can be out of order. The
  loader refuses both and the command repairs both.
- A line that one side deleted can come back when the other side changed the lines next to it. A
  consumer line that came back is refused by the loader (a consumer whose file is gone, or a
  consumer the source tree does not support) and removed by the command. The row of a retired
  artifact that came back is refused by the loader (`cataloged artifact does not exist`) and is
  deleted again by hand.
- Two whole rows that two changes added at the same place can be interleaved, which leaves a file
  that does not parse. The loader's refusal then says so and gives the recovery: restore the file
  from the landed commit and add this change's row again. Then run the command. The command refuses
  to write an unparseable file.
- A side whose catalog is not in canonical order doubles the rows. The loader refuses the doubled
  rows as duplicates, and the command refuses them with the advice to restore the file from the
  landed commit and to add that side's own lines again.

The command keeps a comment that follows a table header on its line, and comment lines that stand
directly above a table header, with that row. It refuses a comment inside a list.

`mcp/tests/test_comparison_changeset.py` is currently listed on eight `consumer_scope = "exact"` artifact rows: `_user_settings_guard.py`, `anchor_fixture_models.py`, `diff_scope_test_support.py`, the repository-profile Node `package-lock.json`, `knowledge_review_fact_test_support.py`, `knowledge_row_codec_test_support.py`, `knowledge_rows_test_support.py` and `read_scope_test_support.py` (all beneath `mcp/tests`). Those declarations record the comparison module's artifact population, not evidence execution.

**L184 — INV-1ZKP4R.** This file declares test artifacts, their owners and consumers; the separate lane manifest declares module membership. The obligation this leaf records for this place is stated in the invariant named here; the card's earlier account of this file stands, and this paragraph adds what the change made true. Replacement contracts declare how retained evidence is verified or replaced.

## 260928-MIK-L99 — a leaf's agents hand over to each other

The Node lockfile artifact declares test_leaf_handover.py and test_leaf_handover_review_rounds.py; the lane manifest places test_leaf_retirement_wording.py in unit-regression. The held catalog has no artifact row for these test modules. These are current source observations, not evidence of addition history or execution.

## 260928-MIK-L93 — a question for the developer goes up the chain

The Node lockfile artifact declares test_developer_question_wording.py as a consumer. This present declaration does not prove a prior rewrite, unchanged catalog metadata or a wording-test invocation.

## 260928-MIK-L101 — rule 6 budget registry and test

test_role_capsule_budgets.py is declared on the Node lockfile artifact consumer list and in the unit-regression lane. The budget registry itself is separate producer-side policy; catalog membership is not a budget-test result.

## Shared Causal Test Helpers

The surviving reviewer-worklist-process artifact is permanent, internal hand-authored support owned by its behavior-test module, with the declared exact replacement node and consumer. Its subprocess-control seam supports those tests; the declaration proves no invocation.

Those helpers and their conversation/Eve behavior consumers are absent from the current source and artifact inventory. The retired helpers have no available current artifact contracts; no equivalent replacement is claimed.

## 260928-MIK-L114 River-Test Registration And Catalog Rewrite

The unit-regression lane declares test_f07_missing_lock_cursor.py, test_f08_registered_handler_river.py and test_tool_event_river.py in sorted lists. The retained knowledge-generation-cases contract names test_knowledge_read_boundaries.py::test_a_context_declaring_another_schema_generation_is_refused_before_a_page_is_built.

## Current fixture consumer maintenance

The catalog declares the grant, dashboard, direct-leaf integration/role-start and no-grant parity modules as consumers of its fixture/support rows. Node lockfile membership is syntactic dependency accounting and does not establish that this particular fixture was read. Membership and lifetime metadata establish declared ownership, never that these cases or a live host ran here; retained numeric history is not a current total.

## Task-Document Order Consumer

`mcp/tests/test_task_document_order.py` is an exact declared consumer of both `mcp/tests/fixtures/repository_profiles/node/package-lock.json` and the canonical support artifact `mcp/tests/_user_settings_guard.py`. The current parsed inventory has 19 contracts and 128 artifacts (the retained canvas contract and shared-support artifact included). These registrations change consumer membership, not artifact identity, lifetime, fidelity, replacement contract or other metadata. TOML declaration/parsing is not fixture use, loader or test execution.

- Existing Node package-lock artifact includes test_task_document_order.py as an exact consumer; no new artifact/contract or executed invocation is inferred.

- The existing canonical user-settings guard artifact declares test_task_document_order.py as an exact consumer; membership alone is not test execution.

The conversion-cost scan/split module is an exact declared consumer of the existing settings-guard, Node-lockfile and conversion-support artifacts. These consumer additions change no artifact ownership, replacement contract, lifetime or authority. Catalog declarations establish reachability, not observed execution or a speed/RSS result.

## Current scoped contract

The capsule-replay, memory-review-lane, audience, manifest-edge and three step-up regression modules extend existing source-derived consumer lists. `_user_settings_guard.py` and the Node lockfile list all seven; coherence support also lists manifest edges. Both Paseo support rows retain `test_leaf_enclosure_start.py` through its imported `launch_world` fixture and list the memory/step-up/choice/recovery modules. These are supported dependency declarations; no test or validator invocation is asserted.

## Clean-sync regression consumer registration

The derived catalog declares test_route_review_clean_sync_door.py as an exact consumer of the settings-guard and portable Node-lockfile artifacts. Existing coverage, ownership and bounded certification rules remain. Catalog membership does not create an Owner closure plan or establish test execution.

The derived lifecycle catalogue registers `test_review_evidence_packet.py` and `test_review_evidence_residuals.py` in the shared settings-guard and Node lockfile consumer rows.

## Composed consumer selection

The composed catalog still declares 19 contracts and 128 artifacts. The canonical settings-guard and portable Node-lockfile consumer lists each include the four surviving L192 regression modules declared in the lane catalog (test_l192_retired_acknowledgement_reclamation.py, test_l192_retired_start_progress.py, test_l192_root_advice_has_no_removed_parameter.py, test_l192_root_instruction_parameter.py); the five removed provider-specific L192 modules (including test_l192_projection_watch_roots.py) are absent. The retired test_provider_current_state.py is absent from the catalog consumer lists. The after-discovery regression and retained publication/landing-workflow modules remain declared on both shared lists. Membership is dependency reachability, not invocation or a passing result.

The catalog declares `mcp/tests/test_explainer_browser.py` in the consumer lists of the settings-guard and portable Node-lockfile artifacts. A consumer registration states reachability, not invocation.

## Retained Earlier Accounts

The following passages are retained from memory baseline `81cfe4a8`. They preserve the earlier card’s attributed rationale or contribution; they are not fresh execution evidence or an override of the current source account.

Canvas shared-builder rationale:

> The evidence catalogue registers the `canvas-host-and-presenter-cases` contract and its shared-support artifact `mcp/tests/canvas_host_test_support.py` with internal-canonical authority, affected cadence, permanent lifetime and its exact consumers, so the builders that make a task directory, admitted packet, published revision and comparison answer are declared once for every canvas case. [306]

## Evidence

Source declarations, mirrors and fixture assertions are not executed acceptance.

The catalog declares 26 retained recording-artifact rows with their declared consumer ownership.

- The ownership helper source asserts governed/cataloged path equality in both directions and calls the lifecycle loader.

### Repo-Internal References (renewed)

- The evidence catalogue registers the `canvas-host-and-presenter-cases` contract and its shared-support artifact `mcp/tests/canvas_host_test_support.py` with internal-canonical authority, affected cadence, permanent lifetime and its exact consumers. Anchor: file [306]

### Repository and External Document References

## Current catalog registration

In the held source, preview_read_only_test_support.py declares permanent local-composition call-record comparison, the repeatable-preview replacement node, and exact consumers test_worktree_start_preview.py and test_master_retirement_readiness.py. Current declarations do not establish an earlier unchanged-row diff, invocation or acceptance.

## Shared support settings guard

The permanent _user_settings_guard.py artifact declares the shared settings-path refusal and the support-write scanner replacement test. The world’s `EntryPointWorld.__init__`, `canvas_host_test_support.write_settings`, and `paseo_runtime_test_support.write_user_settings_block` call `user_settings_path_for_write` before settings-parent creation or mutation, including Paseo unlink. With an available account database it compares the real account settings path; otherwise it compares the earliest observed/import-time home, not a proven process-start home. A moved configuration is allowed by the source and asserted by the moved-folder case. The world may create disposable fixture repositories before reaching the settings refusal. Neither metadata nor assertions are an invocation or acceptance result.

## 260928-MIK-L74 The derived index sheds the dataset shape

The retained knowledge-identity-branching-fixture contract names test_three_separately_recorded_revisions_stay_independently_addressable and is currently referenced by the knowledge_fixture_test_support.py artifact. Declarations and assertion definitions do not show a run or read-boundary acceptance.

## 260928-MIK-L96 The host test modules

The held catalog declares the host modules test_paseo_install_contract.py, test_paseo_install_no_stop.py, test_paseo_node.py, test_paseo_start.py, test_dashboard_host.py, test_host_release_contract.py and test_paseo_host_environment.py on their artifact consumer rows. It has artifact replacement/consumer declarations, not lane tables or knowledge-invariant identities. Lanes and knowledge proof identities belong to separate planes. Membership does not prove host tests ran or that any move was executed here.

## 260928-MIK-L129 Repeated-cleanup regression test consumers

test_cleanup_repeated_archive_ready.py is declared on thirteen exact artifact consumer rows in the held catalog and in the integration lane. The canonical writer derives consumer lists but neither these rows nor their order prove the writer or regression ran.

### Historical empty-caption custody

## Refreshed current evidence

### Conventions

The catalog is a policy/configuration input and is not counted as an artifact inside itself.
Fidelity, lifetime, and test grouping answer different questions. Current source declarations

- The catalog declares 26 retained recording-artifact rows with their declared consumer ownership.

### Cross-Repo References

This card uses repository-local catalog, implementation and assertion-definition witnesses. Reference 320 retains historical execution attributed to local review reports; this is not a fresh invocation by this Curator.

Reference 320 retains one external local review-report target as historical provenance.
### Docs References

Current catalog and implementation claims use repository-local source; reference 320 also retains historical local review-report targets. No external domain-documentation witness is used here; no runtime Domain Documentation registry availability is inferred.

No external domain-documentation evidence is used by this card.
### Invariants And Boundaries

- Replacement node references must name the retained real test definition.
- Exact consumer declarations must agree with the implemented source-derived dependency oracle; its literal-basename/import rules are not a record of runtime artifact use. Stale counts are not authority.
- A `[[artifact]]` row's path must be discoverable by `governed_artifact_paths`, which is a different
  question from whether the module exists and is imported.
- Registry consistency and permanent-support rationale do not claim execution or certification.

- **A consumer row is a catalog change.** Adding an importer to a `consumers` list moves the file's
  bytes; `test_dependency_ownership_ast_helpers.py` computes every property from the catalog — no byte,
  row count or file count is written down there, so adding a test file never edits that module.
- **Consumer rows are accounting, never acceptance.** A row declares a source-derived dependency on an artifact. The row has separate declared fidelity metadata; consumer membership neither verifies that fidelity nor proves a test ran or exercised production.
### Repo-Internal References

The references below distinguish present catalog declarations, implementation source and test assertions. A bound source citation is not an invocation receipt, execution result or acceptance.

- The schema version and the large-fixture discovery threshold remain explicit.
- The four retained knowledge contracts and their evidence nodes.

- Closeout-input support declares the cleanup-guidance consumer.
- The referenced transaction test definition exists in the current source.
- Closeout-input support names the same retained code/memory transaction replacement node.

- Closeout input support declares the retained code/memory transaction test as its replacement node.

The converted-drift test module is declared on the consumer lists it exercises, with rule-specific case definitions.

Reference describes converted-drift consumer declarations. The source citations describe the catalog and reviewer-worklist declarations; they do not establish execution.

## L112 post-L74 correspondence for parked comparison references

The held source retains test_comparison_changeset.py on eight exact artifact rows, including read_scope_test_support.py under knowledge-read-scope-cases. Neither observation is loader/test execution or CODE/MEMORY acceptance; retained qualified contracts, preview consumers and read-boundary registrations remain declarations.

## Historical catalog observations

The card at memory revision `81cfe4a89f5ffb222bd09640410d268d3fbef254` reported a historical L112 post-L74 held-source account: `test_comparison_changeset.py` was then listed on six artifact rows, including `read_scope_test_support.py` under `knowledge-read-scope-cases`, and the reported population was 13 contract rows and 93 artifact rows. That paragraph supplied no immutable held-source identity, so these figures are retained as the earlier card's reported observation, not as an independently re-established source population. The report described read-only TOML parsing and declarations, not loader/test execution or CODE/MEMORY acceptance. The current frozen source has eight matching artifact rows.

Historical source-epoch measurement: at code commit `450ade9c7faf2d71efa8412298275f2b5045a5b3`, `mcp/tests/evidence-lifecycle.toml` contained 13 contract rows and 90 artifact rows. The earlier 13/90 observation belongs only to the named `450ade9c/e06f241b` epoch (memory commit `e06f241b37545ee3132d82c13cdc6580452918f5`). This is a historical source observation, not the current catalog population, loader/test execution or CODE/MEMORY acceptance.

## Current contract evidence

## Current Behavior

It removes `mcp/tests/test_session_start_hook.py` from the `_user_settings_guard.py` and Node package-lock consumer lists. And some of them also join the exact consumer lists of the fixtures and support modules they import: `test_curator_card_layouts.py` (the knowledge-file fixtures, `layout.json`, `r21-integrate.py.json` and `knowledge_conversion_test_support.py`), `test_l84_capsule_delivery_proofs.py`, `test_l84_unique_detail_pointers.py`, `test_l84_reviewer_criterion_delivery.py`, `test_mcp_build_staleness.py`, `test_paseo_harness_homes.py` and `test_paseo_running_node.py`; the moved `test_curator_instruction_wording.py` and `test_agent_eval_text_delivery.py` join eight such lists. No other artifact field changes. Registration is dependency accounting, not execution evidence.

No other artifact field changes. Registration is dependency accounting, not execution evidence.

the new `test_changeset_cancellation.py` is declared on the two exact artifact consumer rows the change touches (the same rows that already declare `test_changeset_cache.py`). No artifact or contract identity, owner, lifetime or replacement contract changes; this is consumer reachability, not an execution claim.

## MIK-R177 derived consumers

The catalog declares `mcp/tests/test_mik_r177_gate_groups_identical_copies.py` as an exact consumer of `_user_settings_guard.py`, the portable Node-profile `package-lock.json` and `knowledge_writer_test_support.py`. No artifact, contract, replacement node, category, scope, guard or limit changes; consumer membership is dependency accounting, not proof of an invocation or an acceptance.

## MIK-R118/R124 mark-suite consumers

The source declares `mcp/tests/test_mik_r118_r124_marks.py` as a consumer on sixteen existing artifacts: `_user_settings_guard.py` and the Node-profile `package-lock.json`, `anchor_fixture_models.py`, the nine `fixtures/knowledge_files/` records (including `layout.json`), and `knowledge_index_test_support.py`, `knowledge_rows_test_support.py`, `knowledge_validator_test_support.py` and `knowledge_writer_test_support.py`. The current parsed inventory is 19 contracts and 128 artifacts. This is consumer reachability, not an execution claim.

## Current account — this leaf's lifecycle rows

The case-extent, writer line-range proof, re-point, recovery, command-raise, real-layout and curator-instruction wording test modules are declared on their artifact consumer rows; their evidence lanes are declared in the lane manifest.

## Current source evidence

The existing curator-coherence and read-boundary-oracle artifact consumer lists include `mcp/tests/test_terminal_notice_commit_recovery.py` for its new fixture imports. This is dependency accounting, not proof of execution or acceptance.

## Request-locator consumer registration

`mcp/tests/test_role_handover_locator.py` and `mcp/tests/test_role_locator_replay.py` are declared as consumers on the two existing rows whose exact lists name every governed test module: the shared user-settings guard, `mcp/tests/_user_settings_guard.py`, and the portable Node-profile lockfile fixture, `mcp/tests/fixtures/repository_profiles/node/package-lock.json`. Each list holds each module once, in canonical order between the neighbouring role modules. Registration is dependency reachability, not an execution or acceptance claim.

The current catalog names `test_dashboard_autostart_after_discovery.py` on the canonical settings-guard and Node-lockfile consumer lists. Its source assertions cover scheduling after the discovery answer is produced and the first-call fallback through one latch. The existing L194 publication/landing-workflow consumers remain in both shared lists. These memberships select evidence and establish no invocation or live-host startup result.

## Retained source-epoch evidence

The following source-bound captions restore this card's inherited evidence uses. The parsed current contract above controls today's population. Membership and retained captions establish neither invocation, a passing run nor acceptance.

`mcp/tests/test_memory_quality_source_files.py` is a consumer of the settings-guard and portable Node-lockfile artifacts. The catalog declares 19 contracts and 128 artifacts.

- Durable-artifact declarations include the R53 judgment-row and report-only consumers on the nine retained knowledge_files fixture rows; lane rows remain in test-evidence-lanes.toml.

Issue 380 remains the general multi-row-class limitation; this set citation does not repair product code.

Current source: The catalog declares nine fixture artifacts under mcp/tests/fixtures/knowledge_files/, each introduced by 260928-MIK-L21 and each naming node:mcp/tests/test_knowledge_census_files.py::test_every_census_file_parses_by_schema_and_is_canonical as its replacement contract. This is the complete named nine-artifact class; catalog declarations do not establish execution.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The Node lockfile artifact declares the two reviewer-worklist modules as consumers. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The Node package-lock artifact declares test_reviewer_worklist_process.py, test_reviewer_worklist_reads.py and test_reviewer_worklist_warm.py as exact consumers.

- Worklist process support declares a permanent local-composition artifact and its replacement test node. Anchor: file

- The catalog declares test_converted_onboarding_drift.py on the curator-coherence, Node lockfile and knowledge-conversion artifact consumer lists.

Current source: The current lifecycle catalog declares test_converted_onboarding_drift.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/converted_onboarding_drift_support.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence. It is not declared on knowledge_conversion_test_support.py.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The member-source cases are registered on the read-scope artifact's exact consumer list in canonical ascending order; the older append-at-end account is historical. Anchor: `mcp/tests/test_review_family_member_sources.py`

- All nine retained Doc14 fixture artifact rows declare test_mik_r53_judgment_rows.py and test_mik_r53_report_only_rules.py as exact consumers; these catalog declarations do not establish invocation or acceptance.

- The conversion-toolchain module is declared on the curator-coherence and read-scope artifact rows. Generation support currently declares test_knowledge_read_boundaries.py and test_knowledge_read_paths.py. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

The current targets are the exact curator-coherence, generation and read-scope artifact blocks, selected by the claim-named paths and the declared consumer lists.

Current source: The lifecycle catalog declares test_knowledge_conversion_toolchain.py on the curator_coherence_test_support.py and read_scope_test_support.py consumer lists. generation_test_support.py declares test_knowledge_read_boundaries.py and test_knowledge_read_paths.py among its consumers. These are declarations, not invocation or acceptance.

- The current catalog declares the module on exact artifact consumer lists; these declarations establish no invocation. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The current lifecycle catalog declares test_knowledge_proofs.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/anchor_fixture_models.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_index_test_support.py, mcp/tests/knowledge_rows_test_support.py, mcp/tests/knowledge_writer_test_support.py, mcp/tests/writer_worklist_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The current catalog declares the module on exact artifact consumer lists; membership establishes no execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_knowledge_worklist_leaf.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- Re-reading that code tree and frozen A2 (0f88e54b) finds two: _user_settings_guard.py and the Node package-lock fixture. The merged A3 catalog retains those same two lists. The one-list count was incorrect; these memberships are declarations, not execution evidence. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory adc69d4cd69a8dd86f41cdd876509425ae9939b8, code d59c3493ec682c2ab58fd9d1ed127d08038e90c4, memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_knowledge_currentness.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The Node lockfile artifact declares mcp/tests/test_knowledge_paging.py as a consumer. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_knowledge_paging.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/anchor_fixture_models.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_index_test_support.py, mcp/tests/knowledge_rows_test_support.py, mcp/tests/tool_entry_point_world.py. These are source declarations, not invocation, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- The current catalog declares the module on exact artifact consumer lists; membership establishes no execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The current lifecycle catalog declares test_planned_knowledge_effects.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The Node lockfile artifact declares mcp/tests/test_knowledge_leaf_read.py as a consumer. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_knowledge_leaf_read.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/anchor_fixture_models.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_index_test_support.py, mcp/tests/knowledge_rows_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The Node lockfile artifact declares mcp/tests/test_unexplained_change_disposition.py as a consumer. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_unexplained_change_disposition.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The current catalog declares mcp/tests/test_knowledge_route_chain.py on ten exact artifact consumer lists.

- The current catalog declares the module on exact artifact consumer lists; membership establishes no execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The current lifecycle catalog declares test_reconsideration_surfacing.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- Existing Node package-lock fixture keeps its hand-authored authority, independent-boundary fidelity, permanent lifetime, replacement contract and exact consumer scope; declaration is not invocation.

Current source: The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation.

- The schema version and large-fixture discovery threshold remain explicit.

Current source: The catalog explicitly declares schema_version = "ar-test-evidence-lifecycle/v3" and large_fixture_bytes = 25000.

- The four retained knowledge contracts declare their owners and exact evidence nodes.

Current source: The knowledge-diff-cases, knowledge-generation-cases, knowledge-identity-branching-fixture and knowledge-read-scope-cases contract records declare their owner files and exact evidence nodes.

- The retired closeout fixture-support artifact formerly declared the retained code/memory transaction replacement. It is absent from the merged A3 catalog.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- Closeout-input support declares test_automatic_post_integration_cleanup.py and test_cleanup_repeated_archive_ready.py among its exact consumers.

Current source: Closeout-input support declares test_automatic_post_integration_cleanup.py and test_cleanup_repeated_archive_ready.py among its exact consumers.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- The Node lockfile artifact declares test_worktree_own_environment.py as a consumer; this is dependency accounting, not evidence execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_worktree_own_environment.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence.

- The permanent shared settings guard declares its owner, replacement node and exact consumers.

- Historical pre-L43 catalog ownership/reachability witness; not a current registration or execution claim.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- The role-agent and role-message consumer additions belong to the existing settings-guard, Node-lockfile, Paseo-launch and Paseo-runtime artifact rows; declarations establish reachability, not execution.

- The parked-candidate module consumes the existing checkpoint-landing support artifact without changing its lifecycle contract. Anchor: `mcp/tests/evidence-lifecycle.toml:1171-1197`

Current source: The parked-candidate module test_sync_parked_candidate.py is declared as an exact consumer of checkpoint_landing_test_support.py.

- The parked-candidate module consumes the existing Curator coherence support artifact without changing its lifecycle contract. Anchor: `mcp/tests/evidence-lifecycle.toml:1285-1464`

Current source: The parked-candidate module test_sync_parked_candidate.py is declared as an exact consumer of curator_coherence_test_support.py.

- The parked-candidate module consumes the existing knowledge-conversion support artifact without changing its lifecycle contract. Anchor: `mcp/tests/evidence-lifecycle.toml:3790-3842`

Current source: The parked-candidate module test_sync_parked_candidate.py is declared as an exact consumer of knowledge_conversion_test_support.py.

- The two L57 supports remain permanent integration/local-composition declarations. The merged A3 snapshot recorded three exact consumers for review_curator_fixture_support.py and seven for reviewer_leaf_view_support.py. Declarations establish no invocation or acceptance.

The current catalog declares three exact consumers for `review_curator_fixture_support.py` and eight for `reviewer_leaf_view_support.py`. The latter includes `test_review_validation_reuse.py`. Declarations establish neither invocation nor acceptance.

- The L110 shared-support artifact declares the refusal suite as a transitive consumer through test_tool_answer_table; declarations establish reachability, not execution.

Current source: The current mcp/tests/evidence-lifecycle.toml declares schema_version = "ar-test-evidence-lifecycle/v3". These are source declarations, not test execution, code delivery or acceptance evidence.

- The held consumers of `mcp/tests/curator_coherence_test_support.py` include `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The catalog declares test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/curator_coherence_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account.

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/context_packet_ordinary.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account.

Current source: The catalog declares test_landing_state_refusals.py, test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/fixtures/l109_tool_answers/context_packet_ordinary.json. These are current membership declarations, not a new addition, invocation or acceptance account.

- The held consumers of `mcp/tests/knowledge_writer_test_support.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account.

Block-wide ranges become stale on any edit inside their block.

Current source: The catalog declares test_landing_state_refusals.py, test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/knowledge_writer_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account.

- The held consumers of `mcp/tests/read_scope_test_support.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account.

- Existing Node package-lock artifact includes test_task_document_order.py as an exact consumer; no new artifact/contract or executed invocation is inferred. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The existing Node package-lock artifact declares test_task_document_order.py as an exact consumer; membership is not execution.

- The existing canonical user-settings guard artifact declares test_task_document_order.py as an exact consumer; membership alone is not test execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The canonical _user_settings_guard.py artifact declares test_task_document_order.py as an exact consumer; membership is not execution.

- The reopened-workspace module is declared as a consumer on the existing settings guard, Node lockfile and Paseo-runtime support artifacts; membership does not prove execution.

- The deletion-cancellation module joins the existing settings-guard and Node-lockfile consumer lists without new artifact or replacement contracts. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The settings-guard and Node-lockfile artifact lists both declare test_sync_cancel_deletions.py as an exact consumer.

- The retained conversion-cost tests are declared consumers on the existing three artifact lists.

Block-wide ranges become stale on any edit inside their block.

Current source: The current lifecycle catalog declares test_conversion_cost_scans.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_conversion_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- The current exact consumer populations are eight for comparison, twelve for overview-order and thirteen for repeated cleanup; reviewer-worklist-process support remains declared and the retired conversation/Eve artifacts are not declared. Catalog membership is source reachability, not invocation or acceptance.

Current source: The current exact consumer populations are eight for test_comparison_changeset.py, twelve for test_knowledge_overview_order.py and thirteen for test_cleanup_repeated_archive_ready.py. reviewer_worklist_process_test_support.py remains a declared artifact. The retired conversation_open_test_support.py and eve_adapter_event_test_support.py artifacts are absent from the current catalog. Catalog membership is source reachability, not invocation or acceptance.

- The current catalog declares three exact consumers for `review_curator_fixture_support.py` and eight for `reviewer_leaf_view_support.py`. The latter includes `test_review_validation_reuse.py`.

- The settings-guard artifact declares test_route_review_clean_sync_door.py as an exact consumer. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The settings-guard artifact declares test_route_review_clean_sync_door.py as an exact consumer. This declaration establishes no invocation.

- The current Node package-lock artifact declares that module as an exact consumer; this is source reachability, not an Owner closure plan or execution evidence. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The Node package-lock artifact declares test_route_review_clean_sync_door.py as an exact consumer. This is source reachability, not an Owner closure plan or execution evidence.

- The catalog includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census.

- The Node lockfile artifact declares test_worktree_own_environment.py as a consumer; this is dependency accounting, not evidence execution. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The Node lockfile artifact declares test_worktree_own_environment.py as a consumer; this is dependency accounting, not evidence execution.

- The read_scope_test_support artifact registers test_comparison_changeset as an exact consumer of knowledge-read-scope-cases.

- The review-evidence suites are declared consumers of the shared settings guard and the portable Node lockfile, and of no review-read artifact. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The five test_review_evidence_ modules — bounded_collections, eof, intended, packet and residuals — are declared as exact consumers of _user_settings_guard.py and the portable Node package-lock fixture, and of no other artifact. Catalog membership is not execution.

- The settings guard row retains its metadata and gains the developer-message consumer. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The settings-guard artifact declares test_developer_messages.py as an exact consumer.

- Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The portable Node package-lock artifact declares test_developer_messages.py as an exact consumer and has independent-boundary fidelity.

- Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The current parsed catalog declares 19 contracts and 128 artifacts. These are source declarations, not execution or acceptance evidence.

- Existing artifact consumer lists take this leaf's modules, the list holding the moved curator-instruction module among them.

Current source: The current lifecycle catalog declares test_curator_instruction_wording.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_conversion_test_support.py, mcp/tests/lifecycle_enclosure_test_support.py, mcp/tests/paseo_launch_test_support.py, mcp/tests/paseo_role_tools_test_support.py, mcp/tests/paseo_runtime_test_support.py, mcp/tests/role_first_message_support.py and mcp/tests/writer_worklist_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence.

- Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Current source: The catalog declares 19 contracts and 128 artifacts, including extracted support owners; declarations and replacement nodes are not invocation evidence.

- The current settings-guard and Node-lockfile artifact rows both declare test_task_document_order.py as a consumer. Contract/artifact identity and non-consumer metadata are distinct from membership; these declarations establish neither execution nor acceptance. Recorded citation-source custody: mcp/tests/evidence-lifecycle.toml; recorded commits memory 3f3312878029055ef6bda7c2b1c118915f3a7aa5.

Block-wide ranges become stale on any edit inside their block.

Current source: The current settings-guard and Node-lockfile artifact rows both declare test_task_document_order.py as a consumer. Contract/artifact identity and non-consumer metadata are distinct from membership; these declarations establish neither execution nor acceptance.

- The existing curator-coherence and read-boundary-oracle artifact lists declare test_terminal_notice_commit_recovery.py as a consumer; declarations establish dependency reachability, not execution.

Current source: The catalog declares test_terminal_notice_commit_recovery.py among the exact consumers of mcp/tests/curator_coherence_test_support.py, mcp/tests/read_boundary_oracle_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account.

- The current catalog names `test_dashboard_autostart_after_discovery.py` on the canonical settings-guard and Node-lockfile consumer lists. Its source assertions cover scheduling after the discovery answer is produced and the first-call fallback through one latch. The existing L194 publication/landing-workflow consumers remain in both shared lists. These memberships select evidence and establish no invocation or live-host startup result.

Block-wide ranges become stale on any edit inside their block.

Current source: The current catalog names test_dashboard_autostart_after_discovery.py on the canonical settings-guard and Node-lockfile consumer lists. Its source assertions cover scheduling after the discovery answer is produced and the first-call fallback through one latch. The publication/landing-workflow consumers test_publication_merge_admission.py and test_landing_workflow_setting.py remain in both shared lists. These memberships select evidence and establish no invocation or live-host startup result.

- The canonical settings-guard and portable Node-lockfile consumer lists each include the four surviving L192 regression modules declared in the lane catalog (test_l192_retired_acknowledgement_reclamation.py, test_l192_retired_start_progress.py, test_l192_root_advice_has_no_removed_parameter.py, test_l192_root_instruction_parameter.py); the five removed provider-specific L192 modules (including test_l192_projection_watch_roots.py) are absent. The retired test_provider_current_state.py is absent from the catalog consumer lists. The after-discovery regression and retained publication/landing-workflow modules remain declared on both shared lists. Membership is dependency reachability, not invocation or a passing result.

Current source: The current catalog declares 19 contracts and 128 artifacts. The canonical settings-guard and portable Node-lockfile consumer lists each include the nine retired-provider regression modules selected in the unit-regression lane: test_l192_projection_watch_roots.py, test_l192_provider_safety_prose.py, test_l192_provider_status_closure.py, test_l192_provider_stop_chain.py, test_l192_retired_acknowledgement_reclamation.py, test_l192_retired_start_progress.py, test_l192_root_advice_has_no_removed_parameter.py, test_l192_root_instruction_parameter.py, test_l192_safety_stop_authority_settings.py. Paseo runtime support also declares test_l192_projection_watch_roots.py. test_provider_current_state.py is absent from the catalog consumer lists. test_dashboard_autostart_after_discovery.py, test_publication_merge_admission.py and test_landing_workflow_setting.py remain declared on both shared lists. Membership is dependency reachability, not invocation or a passing result.

Current source: The current catalog declares 19 contracts and 128 artifacts. The canonical settings-guard and portable Node-lockfile consumer lists each include the four surviving L192 regression modules selected in the unit-regression lane: test_l192_retired_acknowledgement_reclamation.py, test_l192_retired_start_progress.py, test_l192_root_advice_has_no_removed_parameter.py, test_l192_root_instruction_parameter.py. The five removed provider-specific L192 modules (including test_l192_projection_watch_roots.py, also absent from Paseo runtime support) are absent. test_provider_current_state.py is absent from the catalog consumer lists. test_dashboard_autostart_after_discovery.py, test_publication_merge_admission.py and test_landing_workflow_setting.py remain declared on both shared lists. Membership is dependency reachability, not invocation or a passing result.

In the earlier 18-contract, 120-artifact snapshot, the dispatch and preview regression modules joined the existing settings-guard and Node-lockfile consumer lists. Citation-preview cases also joined the existing converted-knowledge and memory-quality-sync dependencies. That change retained all previous consumers.

## Evidence references

- The canonical-form findings for the layout, contract rows, artifact rows and consumers lists. [6]
- Which files are governed, and that this catalog is excluded. [7]

- The lifecycle rewrite orders rows and lists and derives nonempty exact consumer sets from source. It drops missing-file consumer entries when the row still lists a surviving file. [8]

- The union merge attribute for this file. [9]
- The real catalogs load through their loaders, which includes the canonical-form refusal. [10]

- The governed files equal the cataloged paths in both directions. [11]

- A line that the union brings back for a deleted file is refused and then removed by the command. [12]
- The loader that validates the file and refuses a catalog that is not canonical. [13]

- The referenced transaction test definition exists in the current source. [214]

- The referenced transaction test definition exists in the current source. [215]

- The shared build_endpoint_fixture builder composes the existing diff fixture and an optional external-memory enclosure for synthetic-identity composition tests. Anchor: build_endpoint_fixture [217]

- The shared build_endpoint_fixture builder composes the existing diff fixture and an optional external-memory enclosure for synthetic-identity composition tests. Anchor: build_endpoint_fixture [219]

- The shared build_endpoint_fixture builder composes the existing diff fixture and an optional external-memory enclosure for synthetic-identity composition tests. Anchor: build_endpoint_fixture [222]

- The referenced transaction test definition exists in the current source. [252]

- The referenced transaction test definition exists in the current source. [257]

- The replacement case recursively scans shared support for unguarded settings-path access. [263]

## Retirements

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

Retired means the anchor no longer stands, not that the cited subject was deleted.

## Historical locator custody

These are retained prior measurements, not renewed source locations or present reference targets. The numbered historical references identify their earlier owners only.

| **Historical source-bound reference account, not an operative override:** The read-scope artifact declares the relationship-line, relationship-movement and relationship-reach modules as exact consumers. (historical reference 221) | n/a | mcp/tests/evidence-lifecycle.toml |

| **Historical source-bound reference account, not an operative override:** The read-scope artifact declares test_knowledge_review_attributed_source_content.py as an exact consumer. (historical reference 223) | n/a | mcp/tests/evidence-lifecycle.toml |

| All nine retained Doc14 fixture artifact rows declare test_mik_r53_judgment_rows.py and test_mik_r53_report_only_rules.py as exact consumers; these catalog declarations do not establish invocation or acceptance.

| **Historical source-bound reference account, not an operative override:** The current catalog declares mcp/tests/test_knowledge_route_chain.py on nine exact artifact consumer lists.

| **Historical source-bound reference account, not an operative override:** The role-agent and role-message consumer additions belong to the existing settings-guard, Node-lockfile, Paseo-launch and Paseo-runtime artifact rows; declarations establish reachability, not execution.

| The parked-candidate module test_sync_parked_candidate.py is declared as an exact consumer of checkpoint_landing_test_support.py. (historical reference 268) | n/a | mcp/tests/evidence-lifecycle.toml |

| At the pre-L109 L53 freeze (CODE d457a9ae / MEMORY bacaaf79), Current source delta inspected statically: The code-base-to-candidate diff adds consumers only to twelve existing artifact rows. Retain the statically parsed 13-contract/93-artifact account and historical earlier counts; catalog declarations are reachability, not a loader, test, lane or acceptance result. This retained 13-contract/93-artifact source observation is historical on the successor with13contracts/101artifacts; it remains no loader/test/acceptance result. Retained historical passed-L111 catalog observation (not a current post-sync census): The current declarative catalog has 14 contract rows and 94 artifact rows. It includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census; older catalog populations are historical.

| At the pre-L109 L53 freeze (CODE d457a9ae / MEMORY bacaaf79), Current source delta inspected statically: The code-base-to-candidate diff adds consumers only to twelve existing artifact rows. Retain the statically parsed 13-contract/93-artifact account and historical earlier counts; catalog declarations are reachability, not a loader, test, lane or acceptance result. This retained 13-contract/93-artifact source observation is historical on the successor with13contracts/101artifacts; it remains no loader/test/acceptance result. Retained historical passed-L111 catalog observation (not a current post-sync census): The current declarative catalog has 14 contract rows and 94 artifact rows. It includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census; older catalog populations are historical.

| Historical source-bound account: the registered-preview comparator support artifact retains its replacement test node and declares test_worktree_start_preview.py and test_master_retirement_readiness.py as exact consumers. These are reachability declarations, not invocation evidence. (historical reference 301) | n/a | mcp/tests/evidence-lifecycle.toml |

| The evidence catalogue registers the `canvas-host-and-presenter-cases` contract and its shared-support artifact `mcp/tests/canvas_host_test_support.py` with internal-canonical authority, affected cadence, permanent lifetime and its exact consumers.

## BUG-R03 final evidence registration

Historical BUG-R03 observation: the BUG-R03 candidate catalog declared `test_sprint_archive_enclosures.py` on the existing curator-coherence support row and `test_tool_answer_table_guards.py` on the existing sweep-support row. Across the L3 comparison from code base `a874131c25b919356a3bd507713ead449b8491cd` to candidate tree `cb321e2ad3b69d960c4ca1ddf9442663278f429c`, 26 existing artifact consumer lists gained 49 edges and lost none; all 17 contract rows, all 116 artifact identities, all non-consumer metadata and all previous consumer edges were preserved. These were registration declarations, not test execution or acceptance.

- The shared review-fact support declares test_file_briefs.py among its 44 exact consumers. [342]

- The schema version and the large-fixture threshold at the top of the file. Anchor: file [1]

- A contract row: identity, owner file and exact evidence node. Anchor: file [2]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [94]

- Worklist process support declares a permanent local-composition artifact and its replacement test node. Anchor: file Anchor: file [98]

- The schema version and large-fixture discovery threshold remain explicit. Anchor: file Anchor: file [212]

- The four retained knowledge contracts declare their owners and exact evidence nodes. Anchor: file Anchor: file [213]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [216]

- The read-scope artifact declares the relationship-line, relationship-movement and relationship-reach modules as exact consumers. Anchor: file [221]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [227]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [229]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [231]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [235]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [238]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [240]

- The Node package-lock fixture declares internal-hand-authored authority, independent-boundary fidelity, permanent lifetime, its replacement contract and exact consumer scope. Declaration is not invocation. Anchor: file [243]

- The catalog explicitly declares schema_version = "ar-test-evidence-lifecycle/v3" and large_fixture_bytes = 25000. Anchor: file [244]

- The knowledge-diff-cases, knowledge-generation-cases, knowledge-identity-branching-fixture and knowledge-read-scope-cases contract records declare their owner files and exact evidence nodes. Anchor: file [245]

- Closeout-input support declares test_automatic_post_integration_cleanup.py and test_cleanup_repeated_archive_ready.py among its exact consumers. Anchor: file [247]

- Closeout-input support names the same retained code/memory transaction replacement node. Anchor: file [254]

- The registered-preview comparator artifact declares its replacement contract and exact consumers test_master_retirement_readiness.py and test_worktree_start_preview.py. Declaration is not invocation. Anchor: file [260]

- The read_scope_test_support artifact registers test_comparison_changeset as an exact consumer of knowledge-read-scope-cases. Anchor: file [264]

- The portable L37 attempt-1 and attempt-2 history fixtures are separate permanent fixture artifacts for the same recorded-meaning regression consumer. Anchor: file [266]

- review_curator_fixture_support.py and reviewer_leaf_view_support.py are permanent integration/local-composition artifacts with three and eight exact consumers respectively. Declarations establish neither invocation nor acceptance. Anchor: file [271]

- The L110 shared-support artifact declares `test_landing_state_refusals.py` as an exact consumer. The refusal suite imports the answer table through `test_tool_answer_table`. That module re-exports the table built by `tool_answer_table_support`, which reads L110 row data. [272]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/context_packet_largest.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [277]

- The catalog declares test_landing_state_refusals.py, test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/fixtures/l109_tool_answers/context_packet_ordinary.json. These are current membership declarations, not a new addition, invocation or acceptance account. Anchor: file [278]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/knowledge_diff_largest.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [279]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/knowledge_diff_ordinary.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [280]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/knowledge_read_largest.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [281]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/knowledge_read_ordinary.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [282]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/read_ar_files_largest.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [283]

- The held consumers of `mcp/tests/fixtures/l109_tool_answers/read_ar_files_ordinary.json` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. Anchor: file [284]

- The held consumers of `mcp/tests/knowledge_index_test_support.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not an execution account. Anchor: file [285]

- The current catalog declares three exact consumers for review_curator_fixture_support.py and eight for reviewer_leaf_view_support.py, including test_review_validation_reuse.py. [297]

- The catalog includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census. Anchor: file [514]

- The registered-preview comparator support artifact retains its replacement test node and declares test_worktree_start_preview.py and test_master_retirement_readiness.py as exact consumers. These are reachability declarations, not invocation evidence. Anchor: file [301]

- The read_scope_test_support artifact registers test_comparison_changeset as an exact consumer of knowledge-read-scope-cases. Anchor: file [304]

- The unit-regression lane names the re-point and recovery modules where its order puts them. Anchor: file [314]

- Diff-scope support declares the relationship line, movement and reach suites among its canonically ordered exact consumers. Target: mcp/tests/evidence-lifecycle.toml. Anchor: file [321]

- Diff-scope support declares the relationship line, movement and reach suites among its canonically ordered exact consumers. Target: mcp/tests/evidence-lifecycle.toml. Anchor: file [322]

- Diff-scope support declares the relationship line, movement and reach suites among its canonically ordered exact consumers. Target: mcp/tests/evidence-lifecycle.toml. Anchor: file [323]

- Diff-scope support declares the relationship line, movement and reach suites among its canonically ordered exact consumers. Target: mcp/tests/evidence-lifecycle.toml. Anchor: file [324]

- Knowledge-writer test support lists the crossing dependent writer test as a consumer. [341]

- The settings guard and Node lockfile each declare the after-discovery, publication-merge-admission and landing-workflow-setting tests as consumers. The after-discovery regression asserts that scheduling follows the discovery answer and that the first call starts the same work when discovery was skipped. [568]

- The catalog declares 26 recording artifacts with their consumer ownership. Issue 414 owns the general derivation limitation. [570]


- The catalog declares test_landing_state_refusals.py, test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/knowledge_writer_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account. [287]





















- The held consumers of `mcp/tests/read_scope_test_support.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. [532]


- The exact consumer populations are eight for test_comparison_changeset.py, twelve for test_knowledge_overview_order.py and thirteen for test_cleanup_repeated_archive_ready.py. conversation_open_test_support.py and eve_adapter_event_test_support.py have no artifact record. reviewer_worklist_process_test_support.py is a declared artifact. These source declarations establish no execution or passing result. [534]




















- The catalog declares test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/curator_coherence_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account. [554]





- The current lifecycle catalog declares test_conversion_cost_scans.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_conversion_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_conversion_cost_scans.py` as an exact consumer. The `knowledge_conversion_test_support.py` artifact row declares `test_conversion_cost_scans.py` as an exact consumer. [559]








- The catalog declares test_terminal_notice_commit_recovery.py among the exact consumers of mcp/tests/curator_coherence_test_support.py, mcp/tests/read_boundary_oracle_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account. The `read_boundary_oracle_test_support.py` artifact row declares `test_terminal_notice_commit_recovery.py` as an exact consumer. [567]



- `mcp/tests/test_family_row_writer_gate_alignment.py` is declared as an exact consumer of `_user_settings_guard.py`, `fixtures/repository_profiles/node/package-lock.json`, `knowledge_writer_test_support.py`, and `writer_worklist_test_support.py` (19 contracts, 128 artifacts). [573]







- The catalog declares 26 recording artifacts with their consumer ownership. Issue 414 owns the general derivation limitation. [570]


- The lifecycle catalog declares `mcp/tests/test_review_open_stages.py` as an exact consumer of `mcp/tests/_user_settings_guard.py` and the portable Node-profile `package-lock.json`. [588]

- The stand-in tool server's artifact row, owned by the live-host world contract. [589]
- The live-host world's artifact row and its permanence rationale. [590]
- The contract `paseo-live-host-world` and its evidence node. [591]


- The catalog declares test_landing_state_refusals.py, test_tool_answer_rows_l111.py among the exact consumers of mcp/tests/knowledge_writer_test_support.py. These are current membership declarations, not a new addition, invocation or acceptance account. [287]
































































































































































































- The seat forwarder support is a permanent `seat-tool-server` shared-support artifact with five exact consumers and the twenty-threads node as its replacement contract. [592]




- Under `261125-DEP-L12`, the lifecycle catalog declares `mcp/tests/task_doc_refusal_test_support.py` as a permanent `shared-support` artifact owned by `task-doc-refusal-repins`, with ten exact consumers: the eight repaired refusal modules plus `test_series_finalize_rules.py` and `test_sprint_archive_enclosures.py`. It adds the shared typed refusal envelope and no contract. [596]

- The lifecycle catalog declares `mcp/tests/test_githooks_l29_repairs.py` and `mcp/tests/test_sync_commit_check.py` as exact consumers on the user-settings guard and portable Node-lockfile artifacts. [343]
- The four DEP-R07 type-checker defect regression modules are declared as exact consumers on the settings-guard and Node-lockfile rows, and `test_organizational_completion_repair.py` is also declared on `node/package.json` and `repository_profile_test_support.py`. [346]
- The three Paseo support rows — launch, role tools and runtime — register the developer-message consumer test_developer_messages.py and declare in-process fidelity. The `paseo_role_tools_test_support.py` artifact row declares `test_developer_messages.py` as an exact consumer. The `paseo_runtime_test_support.py` artifact row declares `test_developer_messages.py` as an exact consumer. [347]
- The catalog declares nine fixture artifacts under mcp/tests/fixtures/knowledge_files/, each introduced by 260928-MIK-L21 and each naming node:mcp/tests/test_knowledge_census_files.py::test_every_census_file_parses_by_schema_and_is_canonical as its replacement contract. This is the complete named nine-artifact class; catalog declarations do not establish execution. [515]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [516]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [517]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [518]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [519]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [520]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [521]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [522]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [523]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [524]
- The permanent shared settings guard declares its owner, replacement node and exact consumers. [525]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [526]
- The role-agent and role-message consumer declarations belong to the existing settings-guard, Node-lockfile, Paseo-launch and Paseo-runtime artifact rows; declarations establish reachability, not execution. [527]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [528]
- The held consumers of `mcp/tests/anchor_fixture_models.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. [529]
- The held consumers of `mcp/tests/knowledge_rows_test_support.py` include `mcp/tests/test_landing_state_refusals.py`, `mcp/tests/test_tool_answer_rows_l111.py`. The existing artifact identity and metadata remain declared; this is not a new addition or execution account. [530]
- The read_boundary_oracle_test_support.py artifact declares test_abandoned_series_closeout.py, test_closeout_refusal_aftermath.py, test_direct_landing_leaf_identity.py, test_enclosure_without_remains.py, test_knowledge_gate_routes.py and test_master_chain_public_routes.py among its exact consumers, alongside its retained metadata and other consumers. Declaration is not execution. [531]
- The native-worklist support artifact mcp/tests/writer_worklist_test_support.py declares mcp/tests/test_closeout_live_gate.py and mcp/tests/test_workspace_wake_zero_census.py as exact consumers. The current declaration establishes dependency reachability, not execution. [533]
- The five test_review_evidence_ modules — bounded_collections, eof, intended, packet and residuals — are declared as exact consumers of _user_settings_guard.py and the portable Node package-lock fixture, and of no other artifact. Catalog membership is not execution. The portable Node package-lock fixture row lists the same five modules. No other artifact row in the catalog lists any of the five modules. [535]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [536]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [537]
- The catalog declares the browser suite as a consumer of the settings-guard and portable Node-lockfile artifacts. [538]
- The existing user-settings guard and portable Node-lockfile artifact rows each declare the digest, manifest and pointer instruction-renewal test modules as exact consumers. Membership establishes dependency reachability, not execution or acceptance. [539]
- The two new modules appear on the settings-guard, coherence-support, L110-rows and Node-lockfile consumer lists. [540]
- The existing artifact rows name the two Lean modules as consumers. [541]
- The settings guard lists the crossing dependent writer test as a consumer. [542]
- The portable Node lockfile lists the crossing dependent writer test as a consumer. [543]
- The lifecycle catalog declares `mcp/tests/test_code_quality_dashboard_lint_scope.py` as an exact consumer of `_user_settings_guard.py` and the Node-profile `package-lock.json` fixture; membership is dependency reachability accounting, not test execution. [544]
- The current lifecycle catalog declares test_converted_onboarding_drift.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/converted_onboarding_drift_support.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence. The `converted_onboarding_drift_support.py` artifact row declares `test_converted_onboarding_drift.py` as an exact consumer. The `curator_coherence_test_support.py` artifact row declares `test_converted_onboarding_drift.py` as an exact consumer. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_converted_onboarding_drift.py` as an exact consumer. It is not declared on knowledge_conversion_test_support.py. [545]
- The current lifecycle catalog declares test_knowledge_paging.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/anchor_fixture_models.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_index_test_support.py, mcp/tests/knowledge_rows_test_support.py, mcp/tests/tool_entry_point_world.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `anchor_fixture_models.py` artifact row declares `test_knowledge_paging.py` as an exact consumer. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_knowledge_paging.py` as an exact consumer. The `knowledge_index_test_support.py` artifact row declares `test_knowledge_paging.py` as an exact consumer. The `knowledge_rows_test_support.py` artifact row declares `test_knowledge_paging.py` as an exact consumer. The `tool_entry_point_world.py` artifact row declares `test_knowledge_paging.py` as an exact consumer. [546]
- The current lifecycle catalog declares test_planned_knowledge_effects.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_planned_knowledge_effects.py` as an exact consumer. The `reconsideration_test_support.py` artifact row declares `test_planned_knowledge_effects.py` as an exact consumer. [547]
- The current lifecycle catalog declares test_knowledge_leaf_read.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/anchor_fixture_models.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_index_test_support.py, mcp/tests/knowledge_rows_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `anchor_fixture_models.py` artifact row declares `test_knowledge_leaf_read.py` as an exact consumer. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_knowledge_leaf_read.py` as an exact consumer. The `knowledge_index_test_support.py` artifact row declares `test_knowledge_leaf_read.py` as an exact consumer. The `knowledge_rows_test_support.py` artifact row declares `test_knowledge_leaf_read.py` as an exact consumer. [548]
- The current lifecycle catalog declares test_unexplained_change_disposition.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_unexplained_change_disposition.py` as an exact consumer. The `reconsideration_test_support.py` artifact row declares `test_unexplained_change_disposition.py` as an exact consumer. [549]
- The current lifecycle catalog declares test_knowledge_route_chain.py on ten exact artifact consumer lists. [550]
- The current lifecycle catalog declares test_reconsideration_surfacing.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/reconsideration_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_reconsideration_surfacing.py` as an exact consumer. The `reconsideration_test_support.py` artifact row declares `test_reconsideration_surfacing.py` as an exact consumer. [551]
- The current lifecycle catalog declares test_worktree_own_environment.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json. These are source declarations, not invocation, code delivery or acceptance evidence. The `curator_coherence_test_support.py` artifact row declares `test_worktree_own_environment.py` as an exact consumer. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_worktree_own_environment.py` as an exact consumer. [552]
- The parked-candidate module test_sync_parked_candidate.py is declared as an exact consumer of knowledge_conversion_test_support.py. [553]
- The existing Node package-lock artifact declares test_task_document_order.py as an exact consumer; membership is not execution. [555]
- The canonical _user_settings_guard.py artifact declares test_task_document_order.py as an exact consumer; membership is not execution. [556]
- The reopened-workspace module test_paseo_reopened_workspace.py is declared as a consumer on the existing settings guard, Node lockfile and Paseo-runtime support artifacts; membership does not prove execution. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_paseo_reopened_workspace.py` as an exact consumer. The `paseo_runtime_test_support.py` artifact row declares `test_paseo_reopened_workspace.py` as an exact consumer. [557]
- The settings-guard and Node-lockfile artifact lists both declare test_sync_cancel_deletions.py as an exact consumer. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_sync_cancel_deletions.py` as an exact consumer. [558]
- The settings-guard artifact declares test_route_review_clean_sync_door.py as an exact consumer. This declaration establishes no invocation. [560]
- The Node package-lock artifact declares test_route_review_clean_sync_door.py as an exact consumer. This is source reachability, not an Owner closure plan or execution evidence. [561]
- The Node lockfile artifact declares test_worktree_own_environment.py as a consumer; this is dependency accounting, not evidence execution. [562]
- The settings-guard artifact declares test_developer_messages.py as an exact consumer. [563]
- The portable Node package-lock artifact declares test_developer_messages.py as an exact consumer and has independent-boundary fidelity. [564]
- The current lifecycle catalog declares test_curator_instruction_wording.py as an exact consumer of mcp/tests/_user_settings_guard.py, mcp/tests/curator_coherence_test_support.py, mcp/tests/fixtures/repository_profiles/node/package-lock.json, mcp/tests/knowledge_conversion_test_support.py, mcp/tests/lifecycle_enclosure_test_support.py, mcp/tests/paseo_launch_test_support.py, mcp/tests/paseo_role_tools_test_support.py, mcp/tests/paseo_runtime_test_support.py, mcp/tests/role_first_message_support.py and mcp/tests/writer_worklist_test_support.py. These are source declarations, not invocation, code delivery or acceptance evidence. [565]
- The current settings-guard and Node-lockfile artifact rows both declare test_task_document_order.py as a consumer. Contract/artifact identity and non-consumer metadata are distinct from membership; these declarations establish neither execution nor acceptance. The `fixtures/repository_profiles/node/package-lock.json` artifact row declares `test_task_document_order.py` as an exact consumer. [566]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. Both settings-guard and Node-lockfile artifact rows declare the four surviving unit-regression L192 retired-provider tests (the five removed provider-specific L192 suites, including test_l192_projection_watch_roots.py, are absent from the shared rows and Paseo runtime support). The two shared rows also declare the after-discovery, publication merge admission and landing workflow setting cases. The retired provider-current-state module has no exact consumer declaration. These source declarations establish no execution or passing result. [569]
- `mcp/tests/test_master_end_document_staleness.py` is declared as an exact consumer of `_user_settings_guard.py` and the portable Node-profile `package-lock.json` artifact, and of no other artifact. [571]
- `mcp/tests/test_state_conversion_worklist.py` is declared as an exact consumer of `_user_settings_guard.py` and the portable Node-profile `package-lock.json`. [572]
- The catalog includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census. [574]
- The Node package-lock artifact declares test_reviewer_worklist_process.py, test_reviewer_worklist_reads.py and test_reviewer_worklist_warm.py as exact consumers. [575]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3 with 19 contracts and 128 artifacts. These source declarations establish no execution or passing result. [576]
- The catalog includes the permanent local-composition tool_answer_l111_test_support artifact and tool-answer-l111-shaped-rows replacement contract. These declarations establish ownership/reachability, not observed execution or a fresh acceptance census. [584]
- The Node package-lock artifact declares test_reviewer_worklist_process.py, test_reviewer_worklist_reads.py and test_reviewer_worklist_warm.py as exact consumers. [585]
- The lifecycle catalog declares schema ar-test-evidence-lifecycle/v3. These source declarations establish no execution or passing result. [586]
- `mcp/tests/test_provider_limit_suppression.py` is declared as an exact consumer of `_user_settings_guard.py`, `fixtures/repository_profiles/node/package-lock.json`, and `paseo_runtime_test_support.py`. [587]
- The settings guard and the Node lockfile declare the seat tool-server modules as exact consumers. [593]
- The explainer-host, canvas-host and launch support rows declare the adopted-seat, seat-record and tool-server start modules. [594]

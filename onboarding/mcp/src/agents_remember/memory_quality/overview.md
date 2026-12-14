# Memory Quality

## Governing Overview
[mcp/overview.md](../../../overview.md)

## Purpose

`memory_quality/` owns the package's memory integrity and style checks, exact governed-memory census, converted knowledge validator, curator checklist rendering, and final memory-coherence certification machinery. It compares authored memory with the paired source and comparison trees, reports mechanical defects and review limitations, and supplies explicit refusal evidence to application and lifecycle owners. Mechanical validity, reference currentness, authored semantic judgment, operational readiness and certification are distinct responsibilities.

Legacy onboarding remains readable and convertible, but ordinary public memory operations refuse unconverted input. The converted-format discriminator is `knowledge/layout.json`; applicability follows the input tree rather than a historical cutover date. The validator checks structure and declared relationships, not prose truth or semantic acceptance, so curator judgment remains necessary when mechanical checks pass.

## Hot Path Summary

For converted memory, an absent onboarding collection is measured as zero routes/cards without creating that directory. An existing non-directory is an error. The added-source checker still reports eligible added sources lacking cards; absence is not permission to call those sources documented. The drift model retains the shared checked/error/notChecked vocabulary and optional error diagnostics.

Landing cut/add observations are report-only; use the measurement owner and canonical Curator/Reviewer duties for independent memory judgment.

`check.py` normalizes the selected names and dispatches the registered checks. Without drift context its default population is style-only; supplied context adds integrity. Required unavailable inputs must be visible in a result rather than interpreted as an empty success. Enforcing findings affect `ok`; report-only findings remain separately counted and sampled. Total counts and bounded detail samples have different meanings.

The runtime style registry now contains only document-shape checks for diff markers, entity-catalog alignment and tables. Its pre-refresh population is entity alignment; its post-refresh population is drift plus those style checks. Legacy Update History, citation range resolution and claim reopening were removed. The public controller refuses unconverted operational input before running the registry; declaration of phase lists does not imply automatic execution by ordinary closeout.

On converted trees the drift slot runs `knowledge.converted`: the knowledge validator with refusing stale-reference findings and separate report-only landing observations. `knowledge_validator/shared_parses.py` (`CallParsePool`, strictly per-call with zero cross-call retention) and `knowledge_validator/context_builder.py` (`build_validation_context`, constructing upfront `ValidationArtifacts` and eliminating the former module-global `rules_census._FINDINGS` memo) allow `converted_check.py`, `knowledge_gate/gate.py`, and `application/memory_quality/knowledge_inputs.py::without_proof` to share strict/lenient parses, the working candidate tree, and byte-verified cross-`CodeTree` reference-anchor observations within one quality call while preserving independent gate and converted-check verdicts. The three surviving document-shape checks run normally; no legacy not-applicable compatibility check remains. A supplied `KnowledgeBasePort` provides the comparison bases (`HEAD` first and, during a merge, `MERGE_HEAD` too) and their named failure. When that port fails, `R24.7-converted-base` refuses and base-dependent `R22.6-anchor-path` refusals are withheld while independently measurable references remain reported. Without a port, the helper attempts converted memory `HEAD` and returns no bases if it is unreadable or unconverted; these are distinct composition contracts, not a universal named-refusal promise.

The application controller owns synchronous/start/poll transport and contract-scoped composition. Its completed whole result retains the computed finding populations; `application/memory_quality/answer.py` selects bounded blocking entries in repair, missing-onboarding and stale-index order. The controller computes that answer once and retains its status/recovery fields beside the whole result, keeping delivery sampling separate from full result retention. It revalidates scope before and after checking, binds the comparison-base port, checks candidate stability, and combines quality, missing onboarding, route-index alignment, governing-overview resolution and knowledge-gate findings. The full leaf-scoped run publishes one deterministic enclosure checklist and its structured attestation. Repository-only diagnostics do not establish candidate acceptance.

The checklist's actionable count is exactly repairable findings plus missing onboarding plus stale route indexes. Knowledge-review summaries, invariants without proof and the rendered knowledge worklist add no independent term. Open worklist items nevertheless become actionable through the application knowledge gate's repair findings. A zero checklist requires explicit source-candidate dispositions in the structured curator-coherence authority; a free-text readiness sentence or path mention is insufficient.

Interactive `finalFullCatalog` remains a non-certifying readiness projection: the controller supplies no affected-closure plan digest and the catalog reports `finalizationEligible: false`. The prepared application adapter and its production affected-execution/final-certification composition were removed. Core certificate issuance and finalization still require their exact result, prefix and current-memory-input authority, but their existence is not a live Gate-5 producer or successful certification execution.

`extents.definition_scope(language_set=None)` owns reusable definition results for one operation (keyed by path, grammar, active provider version, and source lines) and enters `grammars.parsing_scope` (and `language_set_scope` when supplied) for diagnostic parse trees. Nested operations join the active scope; both owners clear their retained state at scope exit. Definition extraction outside its definition scope parses independently.

`style/citations/language_catalog.py`, `language_cache.py`, `language_config.py`, `language_scanner.py`, `language_set.py`, and `tags_engine.py` provide the uniform data-driven language catalog (`package_data/citations/language_catalog.lock.json`, 76 admitted languages: 19 `pypi_wheel` including 15 core pilots, 56 `language_pack` on `tree-sitter-language-pack==0.13.0` with honest `guaranteeTier`, and `builtin_lean`), isolated external grammar cache (`AR_LANGUAGE_CACHE` / `${XDG_STATE_HOME:-~/.local/state}/agents-remember/grammars`, with direct `bindings/<lang>*.{so,pyd}` pack loading and `@cache`-memoized platform tag/wheel selection keyed on immutable `tuple[WheelArtifact, ...]` while keeping `AR_LANGUAGE_CACHE` resolution dynamic), local-only `languages.json`/user-settings override loader, repository scanner and cache warmer (including `all_catalog_language_ids` for `languages warm --all`), explicit `LanguageProvider`/`LanguageSet` `ContextVar` seam (`language_set_scope` and `repository_language_set_scope`), and declarative tree-sitter `tags.scm`/`tests.scm` execution engine (`QualifierSpec`, `widened_span` for parent + preceding sibling `leading_wrappers`, `@container` captures) behind `grammars.py` and `extents.py`. Core dependencies declare only the `tree-sitter` 0.27 line (`>=0.27,<0.28`) with zero `tree-sitter-*` grammar wheels in `pyproject.toml`/`uv.lock`; each `TreeSitterLanguageProvider` loads lazily from verified cached wheels or local custom libraries and hashes its `.scm` queries and non-default policy into its provider version, `LanguageSet.extractor_version` derives one deterministic identity from `tree-sitter` and every registered provider, and `.lean` is permanently reserved for the built-in `LeanLanguageProvider`.

Lean symbol extents come from `LeanLanguageProvider` wrapping the built-in declaration scan. Each alias binder has its own symbol name and shares the command extent through the target identifier. Whole written and full names share the scan's extent, with verified full names taking precedence. If the scanner retains competing namespace qualifications for the requested declaration key, the key is unverifiable and a line range remains available. The sidecar citation check reports this state separately.

TypeScript anchor parsing memoizes each exact `(provider.version, text)` input, including an unresolved spelling, in the active request. Callers without a request owner use the separate process memo on the default `LanguageSet` or parse directly under a scoped override.

MCP tool dispatch and finite CLI handlers establish the operation boundary; the dashboard server handler remains outside it. A background quality worker enters its own fresh context and definition scope. Completed validation results remain independently computed.

`memory_quality/dependent_flags.py` appends four non-blocking `dependent_flags` entries (`pre_base_stale_confirmation`, `deferral_lifted`, `deferral_orphaned`, `deferral_due_warning`) to `reportOnlyFindings` during converted task checks without changing `ok`, `findingCount`, or staleness computation.

## Construction And Ownership

A detached quality computation starts its own request memo and definition scopes. The run registry keeps its existing result ownership and repeatable poll behavior. A retained result has a separate lifetime from the computation that produced it.

`check.py` owns the public package runner, available-check population and pre/post-refresh populations. `integrity/onboarding_drift_check/` owns legacy discovery, classification and bounded summaries. Git reads use the kernel Git-command owner rather than private runners; its repository-selector isolation matters because a verdict must describe the named repository. `models/drift.py` owns the shared status vocabulary. The classifier packet uses required status and optional detail fields; consumers read optional fields with `.get`.

The converted drift summary is built from the converted checker alone. It names its basis, code and memory roots, successfully observed reference-bearing sidecar count, current/stale anchor counts, refusing validator count, report-only count, unreadable sidecars and bounded samples. Stale anchors supply its actionable count; refusing validator violations have a separate count. Sidecars whose references contain only non-code targets can count as sidecars without contributing code/test anchor counts. Unreadable sidecars are named and excluded from those counts. A failed converted-tree measurement returns an error without fabricated counts. A zero observation count therefore needs its unreadable/violation context; it does not itself prove the entire tree was readable.

Report-producing drift calls can write Markdown and a best-effort observer snapshot from the same result. Converted snapshots additionally carry an order-independent `actionableFingerprint` computed from all stale-reference findings before display sampling; an unreadable converted sidecar makes that fingerprint null. Legacy snapshots fingerprint the complete serialized actionable-classification rows. The helper uses compact sorted-key JSON for each finding and sorts those serialized rows without deduplication before hashing their list. The snapshot's measurement `checkedAt` and the displayed sample are not hash inputs. This identity lets the attention occurrence consumer distinguish changed findings without turning a partial or unreadable census into complete disappearance evidence; it is a mechanical finding identity, not semantic truth or acceptance. The shared snapshot-path helper provides the producer/pruning/cleanup filename contract. Snapshots carry measurement time and pair provenance and are dashboard conveniences, not fresh acceptance. Explicit `write_report=False` suppresses both report and snapshot writes; the low-level output object's default is report-producing.

`integrity/check_missing_onboarding.py` owns the pre-code-commit added-source check. Its intended scope is current eligible worktree additions, not whole-repository adoption. Sidecar and inline storage have different absence/readability findings; unsupported storage or non-UTF-8 source is not silently treated as complete. Full prepared certification separately enumerates eligible source paths for its complete missing-onboarding population.

`integrity/governing_overview_resolution.py` resolves legacy declared governing routes. It only grades a card with a nonempty metadata `governingOverview` field. Field targets try card directory, onboarding root and its parent; the first Markdown link in the body's Governing Overview section is resolved card-relative. The two failures are independent. Missing sections or sections without links are observations, not repair obligations. Cards without the field receive no findings from this owner, even if they have a body link. The application publishes this result separately from the closed `checks` population and adds its findings to curator repairs.

`curator_checklist.py` owns deterministic grouping, the three-term count, report rendering and structured attestation. The report and JSON attestation are separate atomic replacements, not one atomic two-file transaction. The attestation binds pair identity, exact candidate trees through dependency records, onboarding root, report path/digest and the complete source-change candidate set. Missing provenance belongs to closeout only when the onboarding document is untracked; tracked historical debt remains repairable. Operational artifacts live outside both Git worktrees and their enclosure owns their lifetime.

`knowledge_review.py` renders recorded assessment links and counted `unresolved`, `stale`, `not-measured` and `partial-scope` limitations. Measured movement differs from absence of measurement. Negative or contradictory counts refuse summary construction; stale plus unmeasured cannot exceed assessment count, and dispositions correspond to recorded assessments. A subject without an assessment gets no disposition row. The implemented partial-scope calculation means missing comparison or scope references; its broader comment about matching the current scope manifest is not an implemented comparison here. The application summary reader reports already-published assessment authority and does not perform a new currentness measurement.

`knowledge_worklist_section.py` renders persisted worklist identity, pairing, digest, incomplete inputs and per-kind facts. Subject-based planning marks, affected entries/routes and mechanical suggestions remain visible. Membership facts name current invariant revision and no_family; touched-record facts name revision/status change and candidate-revision judgment. Onboarding facts show sources, unreadable-sidecar repair and satisfying identities; uncovered unexplained facts use that trace. Rendering neither checks currency nor authors rows and does not replace the ordinary gate's typed current-row predicate. Reconsideration still needs authored still_rejected/raise reasons.

`memory_census.py` and `memory_census_scope.py` own exact governed-memory comparison. Scope names the canonical pair, code mode, candidate tree, baseline, working/committed/memory changes and the actual memory comparison tree, including a converted baseline where appropriate. `converted_cards.py` derives card kind/source from location and a matching-schema sidecar's declared path, using the legacy metadata vocabulary as an internal census shape. Mechanical anchor blob/line/content refreshes are distinguished from counted card edits through onboarding-trace comparison. Census identity proves Git inputs, not acceptance. `future_code_candidate.py` and `memory_candidate_pair.py` now belong to `worktrees/modules/`; the historical moves into this route do not make them current local owners. The prepared-certification application adapter was removed; it supplies no current caller of this census.

`knowledge_validator/` reads directory or Git memory trees and paired code paths, parses authored files, applies one registry and emits sorted violations. Its memory readers include dot-directory paths under `knowledge/` and `onboarding/` and exclude generated route-index caches through the shared path predicate. Its imported rule modules cover structure, references, family routes, census, admission, decisions, reconsideration, history and overview order. The commit API applies whenever the candidate or any comparison base is converted, including merge parents. Standalone conversion is an explicit mode with specific exemptions, not a general commit-rule bypass.

`knowledge_census/` owns byte-oriented migration-census parsing, integrity checks, measures and reports. Its Git inventory and writer belong to `memory/knowledge_census/`; the shared pure `onboarding_routes` selector and `ROUTE_CARD` marker instead belong to this route’s lower `knowledge_census/files.py` reader. The validator registry imports that owner directly, with the same route population and completion test. Baseline/inventory are pinned; claim identity, text, location, kind and applicability remain stable; linked records and routes must resolve. Status and assessment histories grow by prefix against one base and by subsequence against merge parents. The assessable cohort preserves `N = T + F + U + P`; non-claims and historical non-applicable claims remain counted outside it. Measures stay separate, include their counts, and treat zero denominators as not applicable. Realization/relevant truth coverage remains not applicable without a reference inventory. The latest status across censuses governs each route, without mechanically deciding assessment truth.

`final_certification/` retains the deterministic complete readiness catalog; the final certification convenience function and prerequisite-prefix wrapper are removed. The catalog still names the affected-closure, coherence and candidate-pair authorities without creating them or becoming finalization-eligible. Core certification owns green-result issuance, exact predecessor/current-input checks and finalization authority. `gate_five_rails.py` still supplies enforcing memory rail declarations, but rail/catalog data does not execute a gate. The surviving incremental registry declares current checker scope; the removed R06 source-index owner and R07 selected range-resolution executor are not current prepared application consumers.

The knowledge validator refuses deletion of any record a comparison base holds: retirement retains its file. A merge-moved disagreeing row is report-only only outside leaf publication; at publication every mismatch refuses. These narrow mandatory invariant checks are not the full curator memory-quality operation.

### Landing observations, not another gate

`landing_report.py` owns the shared measure: at least eight removed base lines and strictly more than twice the added lines, with order-insensitive multiset deltas. It observes shortened/removed cards and overviews, exempts only proven leaf source deletion when code sides are known, and follows code-named Git renames. It also inventories candidate additions outside `onboarding/`, `knowledge/` and `system/`, retaining sizes and the sum without following symlink targets or counting Git administration. The converted drift slot includes these report-only rows by default; application callers bind the admitted contract base independently from the validator base, and bare diagnostic callers retain their comparison-base fallback. Neither population changes refusing findings, `ok` or the actionable count. The drift-summary reader explicitly uses `include_landing=False`, so its validator/reference counts and conditional report/snapshot filing remain separate. Complete full-leaf rows belong in the enclosure checklist and whole-result log, never as working evidence inside memory.

## Invariants And Boundaries

Complete converted validation is required before memory commits; require_valid_commit has no rule subset or skip. Plain report-only registrations are refused. Each finding instead uses its rule's merge_reports or migration_debt policy. Sync/standalone-conversion reporting is not commit/landing permission. Writer_reports is a narrower across-run repair allowance inside the writer; validator/commit routes still refuse. Every reported finding names its reason and refusing route. These local predicates are not an audit of every Git-writing call path.

The validator judges declared structure, identity, references, ownership, route membership, anchor path existence and history preservation, not prose meaning. Its registered R198 reference rule additionally requires every code/test reference anchor to name the exact paired code blob and resolve to its recorded content identity. Writer and sync-merge routes report that repair debt; publication and full quality refuse it. A gone carried anchor path or family directory retains its separate sync/standalone-conversion reporting boundary. Standalone conversion authors migration input without claiming a publication verdict or paired code-path existence proof.

Family routes are evaluated over realizations, never proofs. Added routes need a real code directory, realizations need coverage and routes need members; retired families retain their exemption. A live unrealized family has a nonempty-territory exception but its separate unrealized finding now uses merge_reports. Genuine export route-unassigned debt is migration_debt: only actual base-carried state reports before migration completion, while new debt refuses immediately. Mechanical suggestions are labelled and never written; route breadth/depth remains curator judgment.

Admission distinguishes new records from genuine derived-ID exports and preserves the retired invariant/family exemption. New unsupported or legacy-unassessed records refuse; reference-only justification is not authored admission. Existing unsupported criteria use merge_reports, not permanent immunity. Legacy-unassessed migration debt compares actual base findings and becomes per-record refusal once migration is complete. Completion covers the union of candidate onboarding routes and census routes, requiring every latest status migrated/excluded and readable censuses; absent status is not completion. Mechanically checkable spans_locations/guarded_by_test support is distinct from human plausibility judgment.

Decision content keeps at least two alternatives, exactly one chosen and reconsideration grounds for rejected/deferred options; supersession is derived rather than stored. Linked alternatives retain in-range non-chosen indexes and base-wise text matching, with simultaneous move/reword and duplicate-text limits preserved. R13.3-governs now refuses a decision with no governed link instead of reporting it permanently; writer-only deferral grants across-run repair, not commit acceptance. Task-origin and requirement-endpoint resolution retain their own owners.

All history-row record subjects must resolve, including retired records. Re-anchor checking reads open histories and, at leaf publication, histories not already closed in a base or supplied frozen commit. A locally set closed flag is not a waiver. Previously closed histories preserve the historical tree they described. Across an owner's attempts only its latest row about a subject is re-anchor-checked. A later disposition may not hide an unlanded `changed` invariant/family judgment: invariant change can remain changed or become deleted; family change can remain changed or become retired. Merge-created mismatches whose identical parent row formerly agreed are reported for the next leaf gate; preexisting mismatches refuse. Revision/examined-member currentness belongs to the gate rather than this structural validity check.

The additional `R48-family-judgment` rule requires new/edited changed family judgments in published history files to carry their own revision and authored effect. Authored revisions must agree with the candidate family. Exact rows already recorded in bases or closed frozen histories retain the historical exemption; merely reusing an ID or setting the candidate closed flag does not create that authority. This rule is refusing and has no writer-report flag.

The registered `R93-crossing-closed` rule (`rules_history.py::OPEN_CROSSING_RULE`, `writer_reports=True`, `merge_reports=False`, skipped only under `conversion=True`) refuses any unclosed crossing history file (`history.crossing is not None and not history.closed`) at every commit, fast-forward, merge, and no-base integrity check unless it is already byte-identical in the target base (`bases[0]` only, never `bases[1:]`) or matches `ValidationContext.exempt_open_crossing` (the single active journal-owned crossing resolved from a directory-backed `KnowledgeTree.source_directory` inside a parked `.sync/memory` worktree). `ValidationReport` also surfaces base-unchanged open history files from `bases[0]` in `inherited_open_history` (`inheritedOpenHistory` in `to_document()`).

Overview rules require the first level-two section after an optional Governing Overview to be `Purpose`, `What This Repo Is` or `What This Area Is`; reject leaf/date section headings; and place numbered citation lines together in the final section's trailing citation region. The rules parse ATX headings outside fences and marker syntax outside escaped/code forms. Once that region begins, only citation lines, blanks and fenced-code lines are permitted. These checks remain refusing and imported into the same registry, but return during standalone conversion or outside leaf publication. Leaf closeout/direct or recorded landing activates them; baseline adoption/status, census and ordinary writer validation do not. Curation conforms adopted scaffold stubs before publication rather than blocking their adoption.

Full converted quality’s reference census reports a code/test anchor current only when it names the exact paired code blob and its locator resolves to the recorded content identity (`observations_of`, `check_references`, and `fix_references` enter `repository_language_set_scope` and `extents.definition_scope()` once per traversal with strictly per-call local read/blob/lines/definitions caches while keeping full `actual_content == recorded_content` verification on same-blob anchors). In that strict census, a moved blob, changed content, absent path, or ambiguous/unresolved locator is stale. The registered R198 rule refuses that debt in full quality and publication, while writer and sync-merge routes report it for repair. Mechanical fixing re-records only unchanged-content movement, requires unique exact-byte recovery for moved ranges, and never rewrites stale claim meaning, notes or target lists. One-sidecar scope restricts the reported population. The application `citation_fix` composition also accepts named-document batches: each converted card is authored and mechanically refreshed separately, refused cards remain excluded from refresh, and a missing name refuses that card without stopping independent siblings. This batching changes scope and transport, not authority to rewrite stale meaning. Authoring-refused sidecars are excluded from mechanical refresh/write so refused card bytes remain preserved while independent siblings can proceed. The exclusion is checked after sidecar enumeration/parsing; it is not a promise that excluded sidecars are never read.

Converted citation maintenance has two current owners. Card authoring resolves curator-authored citation rows against the code working tree, preserves explicit reference numbers, refuses ambiguous reauthoring or malformed sidecars, and removes unused references only for a named card. Mechanical reference repair changes only unchanged-content blob/range movement, with a unique exact-byte match required for moved ranges; stale notes and target lists remain curator work. Application composition excludes authoring-refused sidecars from refresh and continues independent selected cards.

The legacy continuity/retarget planner, projected claim reopening, whole-document/source-cell/frozen-lease transaction, exclusion-register/settings acquisition and capped source-index producers were removed. The converted writer does not supply their cross-file continuity or atomic document-transaction guarantees: it writes accepted Markdown and sidecar text directly. Remaining source-index cache/cleanup records are historical artifact custody, not acquisition or a caller-exclude interface. Exact-tree safety of a later memory Git publication is a distinct closeout guarantee, not document-write atomicity.

The inherited operational policy keeps style checks from blocking the start of normal implementation, places new checks under the appropriate style/integrity responsibility, and reserves mechanical rewrites for focused apply owners. Quality measurement does not repair code or memory; operational report publication is an explicit separate effect outside their worktrees. Curator reruns full contract-scoped quality until repairs reach zero. The legacy refresh policy assigns real commit-derived stamps and once-then-recheck behavior to closeout; converted history traces and exact-output knowledge guards are distinct. This policy does not establish that every ordinary transaction automatically executes the complete quality or certification sequence.

Preview and apply should share eligibility meaning. Historical deliberate exceptions remain named: `worktree_start` omits two reservation-binding checks from preview because they are inseparable from compare-and-swap; carryover apply additionally requires ordinary checkout and cleanliness; abandon/cleanup historically evaluated blockers but differed in verdict/state vocabulary, with cleanup summary omitting blockers. These are inherited exception accounts, not freshly verified behavior at this source head. Prefer shared eligibility evaluation; a prospective plan is not proof that apply enforced or completed it. Legacy migration preview separately distinguishes call success from `planned`/`converted`/`refused` state and outcome, and does not read post-write remaining findings during dry run. Definition-outside-range reporting remains diagnostic rather than changing its enforcing count; GFM pipe unescaping is a bounded cell-to-anchor normalization, not a general escape parser.

## Historical And Verification Limits

This body was adjudicated from the pinned source checkout and the complete input card without executing product entrypoints, tests or certification. It proposes narrative changes only. The parent preserves the original metadata, reference identities and targets; no lifecycle status or acceptance receipt is assigned here.

The former SQLite-era `family_review.py` pipeline and its five-owner status composition are retired accounts, not current ownership. Preserve their intent: grouping must retain all matched conditions and supporting paths/edges; movement, failed measurement and no measurement are distinct; stale records remain readable without reuse; missing assessments are not clearance; semantic conclusions are authored rather than inferred from labels, rationale, bytes or counts. The historical six-state projection vocabulary was `none-recorded`, `stale`, `unavailable`, `unresolved`, `not-measured`, `current`; there was no compatible/default clearance. The three-term actionable formula and factual checklist boundary endure through current owners.

Earlier no-production-tree statements are pre-cutover deployment history, not facts inferred from this checkout. The prepared adapter/continuation no longer supplies a production final-memory caller. Present converted controller and closeout gates have their own source owners, and core certificate authority still refuses unsupported/non-green/currentness-mismatched inputs; none of this inspection supplies deployment or execution acceptance.

The preview-parity ledger/cache account was explicitly superseded by the two-output Git transaction account. Historical private candidate `b34f4a59562b76a3e2413027468e0f699117b36f` is not fresh evidence. The old D32 statement that readiness comparison is reached only after raw `ready-for-closeout`, and that no master leaf had reached it, remains a named historical reach limit; its former execution witness was not established here. The historical refusal to gate missing Governing Overview sections avoided 96 new obligations; that number is not a current census.

The retired whole-new-file regression suites do not prove present coverage. Historical 115 unresolvable findings, 120 definition-outside-range rows, 283 enforced findings and three wrapped-citation constructs in two documents describe their old populations only. The response-address truth table and decoy-Git-selector test are named historical witnesses, not tests rerun here. The historical test-file capacity of 1199/1200 lines and its requested split is not a fresh capacity measurement. The old R2-3 citation-location discrepancy around `_refuse_official_memory` remains historical, not a relocated current source claim.

The linked-alternative reorder experiment used pre-rule scratch `31d761a2`; that scratch and its measured refusal contrast are not re-established. Its enduring algorithmic limits are retained: duplicate option text and a move combined with rewording are not tracked by unique-text matching. Old notes carrying reviewer work to L31/L32, admission/landing work to L09, and demotion/census follow-up to R19 remain historical allocation notes rather than new implementation assignments or completion claims.

The historical preview exceptions, migration continuity reach limit, unavailable semantic review proof, dishonest-stamp limit and memory-file mutex gap remain explicit wherever their original execution witnesses were not accessible or were not examined. Present source can corroborate a predicate or caller; it cannot turn any of those historical delivery/test accounts into current acceptance.

## Retained Route And Coverage Metadata

These inherited tables are retained verbatim for navigation and custody. Their status/coverage cells are not a new lifecycle, test, or acceptance verdict.

| Field                  | Value                                      |
| ---------------------- | ------------------------------------------ |
| sourceRoute            | `mcp/src/agents_remember/memory_quality/`  |

| Source File | Onboarding | Status |
| --- | --- | --- |
| `future_code_candidate.py` | [../worktrees/modules/future_code_candidate.py.md](../worktrees/modules/future_code_candidate.py.md) | **relocated out** by `806649b9`; card moved with it |
| `memory_candidate_pair.py` | [../worktrees/modules/memory_candidate_pair.py.md](../worktrees/modules/memory_candidate_pair.py.md) | **relocated out** by `806649b9`; card moved with it |
| `memory_census_scope.py` | [memory_census_scope.py.md](memory_census_scope.py.md) | covered |

- Format dispatch substitutes converted validation and retires three legacy-format checks; complete counts and samples remain separate.

- report-only landing measurement with separate read-summary scope

Full synchronous quality uses the per-check Git source reader: listed but unreadable files receive named reasons, and readable ignored or binary citations retain content verification with separate notes. Onboarding pathRules do not filter cited content. Source-count and size cases cannot abort the whole check; no retired persistent citation index is restored.

Converted validation parses the product's `converted-reviews.json` catalog separately from an owner's history file. It checks the catalog's document shape without treating it as an owner file for the closed-file rules.

## Evidence
Past-epoch account (retained wording): - Retained reference account (no fresh execution or acceptance inferred): The update-history fixer is a dedicated mutating module rather than a `memory_quality_check` option.

Custody: the preceding sentence(s) retain their original target blob(s) `6782d184c8982f54e6e72e5f11a61aa2c8f88627`; live reference 3 labels only the separately stated current account below.

- The registered memory_quality_check dispatches sync/start/poll requests and returns findings, worklist and checklist evidence rather than semantic certification; formatting remains writer-owned.

- The registered memory_quality_check dispatches sync/start/poll requests and returns findings, worklist and checklist evidence rather than semantic certification; formatting remains writer-owned. [3]

- Retained reference account (no fresh execution or acceptance inferred): The missing-onboarding checker catches newly added worktree files before code commit. [4]

- Retained reference account (no fresh execution or acceptance inferred): The context-packet application entry point that returns `DriftSummaryPacket` from its drift seam. [6]

- Retained reference account (no fresh execution or acceptance inferred): Memory candidate identity excludes consumer cache availability. [8]
- Retained reference account (no fresh execution or acceptance inferred): Complete catalog items become deterministic memory-domain rails and a population-bound configuration digest. [15]
- Core certificate issuance consumes an exact admitted result manifest and earlier-gate prefix and refuses non-green or diagnostic promotion; the interactive complete-catalog projection remains finalization-ineligible. [17]

- Retained reference account (no fresh execution or acceptance inferred): The package's module map and public API. [30]

- Retained reference account (no fresh execution or acceptance inferred): The single registry. [31]

- Retained reference account (no fresh execution or acceptance inferred): The commit route's call, with no skip parameter. [32]
- Retained reference account (no fresh execution or acceptance inferred): The Git adapter the worktree port binds to. [33]
- Retained reference account (no fresh execution or acceptance inferred): One family's route state over its members' realizations. [35]
- Retained reference account (no fresh execution or acceptance inferred): The registry flag a writer reads. [37]
- Retained reference account (no fresh execution or acceptance inferred): The nine census rules. [38]
- Retained reference account (no fresh execution or acceptance inferred): The measures in Doc12's order. [39]
- Retained reference account (no fresh execution or acceptance inferred): The registration with the validator. [40]

- Retained reference account (no fresh execution or acceptance inferred): Stale references are report-only. [41]

- The converted run's one validator and reference-state check, `knowledge.converted`. [42]

- Retained reference account (no fresh execution or acceptance inferred): The runner's dispatch by format.  Anchor: `_converted_check` [43]

- Retained reference account (no fresh execution or acceptance inferred): The commit route's optional base converter. [44]
- Retained reference account (no fresh execution or acceptance inferred): The escaping rule on the validator's grammar. [45]
- Retained reference account (no fresh execution or acceptance inferred): The section and the summary. [48]
- Retained reference account (no fresh execution or acceptance inferred): The planned-effects block and the `planned_untouched` facts. [51]
- Retained reference account (no fresh execution or acceptance inferred): The item table's **Plan** column. [52]
- Retained reference account (no fresh execution or acceptance inferred): A new record is refused for an unsupported claim, legacy-unassessed or a reference-only justification. [53]
- Retained reference account (no fresh execution or acceptance inferred): An export is a record whose legacy ID derives its ID. [54]
- Retained reference account (no fresh execution or acceptance inferred): The route item's facts, its affected set and its suggestion text. [56]
- Retained reference account (no fresh execution or acceptance inferred): The kind-to-renderer table (since MIK-R10 it also maps the two unexplained kinds). [57]
- Retained reference account (no fresh execution or acceptance inferred): A stored superseded is named from the raw document. [59]
- Retained reference account (no fresh execution or acceptance inferred): A decision is never an export for admission. [60]
- Retained reference account (no fresh execution or acceptance inferred): An unexplained item's facts: where, coverage, delete-only, and what answers it. [61]
- Retained reference account (no fresh execution or acceptance inferred): The two unexplained kinds in the renderer table. [62]
- Retained reference account (no fresh execution or acceptance inferred): Moves followed from both sides by unique option text. [63]
- Retained reference account (no fresh execution or acceptance inferred): The refusing guard, registered on import. [64]
- Retained reference account (no fresh execution or acceptance inferred): A reconsideration item's facts. [65]

- Retained reference account (no fresh execution or acceptance inferred): The files the re-anchor check reads. [66]

- Retained reference account (no fresh execution or acceptance inferred): The registering import. [68]
- Retained reference account (no fresh execution or acceptance inferred): The leaf-publication route of the adapter. [69]
- Retained reference account (no fresh execution or acceptance inferred): The section's lead: the gate counts each open item. [70]
- Retained reference account (no fresh execution or acceptance inferred): A converted card's kind and source. [71]
- Retained reference account (no fresh execution or acceptance inferred): What the task edited on a converted tree. [72]

- The converted check's bases: HEAD first and, during a merge, MERGE_HEAD too, each kept only when converted. [73]

- The re-recording scoped to one sidecar. [74]

- Retained reference account (no fresh execution or acceptance inferred): A history file closed in a base or a frozen commit is left out of the re-anchor check. [75]

- Retained reference account (no fresh execution or acceptance inferred): A later row of another disposition that would replace the leaf's changed row is found. [76]
- Retained reference account (no fresh execution or acceptance inferred): The drift item of a converted tree is the converted check's result. [77]
- Adoption-only card discovery scans sorted onboarding Markdown, including dot-directory cards. It skips I/O read errors. Invalid UTF-8 raises a decoding error. [78]

- Mechanical refresh skips sidecars refused by citation authoring before refresh/write. [79]

- One registry includes the working-tree overview rules; applicable commit calls refuse failing reports without a subset parameter. [82]

- Purpose heading, leaf/date heading and trailing citation rules refuse at leaf publication, with standalone-conversion exemptions. Their implementation is tracked in the frozen code tree. [83]

- Governing resolution requires a metadata field, tests field/body independently, and observes missing body links. [85]
- Retained reference account (no fresh execution or acceptance inferred): The shared drift model declares the vocabulary used by drift-check wire responses. [5]
- Decision governs is a refusing rule. [58]
- Converted summary names measured counts and unreadable sidecars; report/snapshot writes are conditional. [86]

- The retained `check_references` helper reports mechanical currentness. Full converted quality and publication separately refuse stale reference anchors through R198. Scoped fixing excludes refused sidecars before refresh/write, after parsing. [87]

- Family judgments newly published or edited require authored effect and their actual revision; exact historical rows are exempt. [88]
- An explicit certificate requires a green certifying result bound to its admitted plan; core finalization authority requires exact green Gates 1–5 and current memory inputs. Readiness alone supplies no certificate. [92]

- Overview-order rules activate at leaf publication, not conversion or ordinary adoption/census/writer validation. [94]

- Named registry policy rather than unconditional report-only flags. [34]
- Family writer deferral and named reporting boundaries. [36]
- Admission findings use route and actual carried-state policy. [55]

- Migration completeness covers candidate onboarding and census routes. [95]

- Membership, record and onboarding fact rendering. [96]
- Converted snapshot identity uses all stale findings rather than the sampled packet and is withheld for unreadable sidecars; legacy snapshots hash their complete actionable rows, independently of snapshot time. [97]

- report-only landing measurement with separate read-summary scope [80]

- The per-check reader bounds file reads, preserves citation verification and reports skipped sources. [98]

- Named converted-base refusal depends on the supplied port; no-port HEAD reads can yield no bases; reported base failure withholds anchor-path refusals.  Anchor: `_comparison_bases` `converted_knowledge_check` [81]

- Retained reference account (no fresh execution or acceptance inferred): The MCP application entry point builds drift context, including temporary leaf-base provenance, and calls the package runner.  Anchor: `run_memory_quality_request` `_execute_memory_quality` [1]

- The memory registrar exposes `memory_quality_check` to agents and routes it to the start, poll or whole-run payload. Anchor: `memory_quality_check_payload` [2]

- Retained reference account (no fresh execution or acceptance inferred): The application surface projects readiness with no affected-closure plan. [16]
- Interactive catalog projection supplies no affected-closure plan and does not claim certification eligibility. [89]

- The curator checklist renderer owns deterministic grouping, closeout-provenance separation and atomic publication. [7]
- The defaulted without-proof input, row shape and informational rendering. [47]
- The checklist's defaulted worklist inputs. [49]
- Checklist actionability has three terms; operational report and attestation receive separate atomic writes and exact bindings, and the returned whole result retains the three blocking populations. [84]

- MCP dispatch enters one definition scope before tool validation and handler execution. [101]

- Finite command handlers enter definition_scope; parser registration leaves the dashboard handler unwrapped. [102]

- The background quality worker starts in a fresh context and opens its own request memo and definition scopes for the computation. [103]

- Retained reference account (no fresh execution or acceptance inferred): The refusing and the merge-reported rule. [67]

- Retained reference account (no fresh execution or acceptance inferred): The one symbol-binding rule. [46]

- `definition_scope` owns call-local definition results keyed by path, grammar, active provider version, and lines, joins nested scopes, enters `parsing_scope`, and clears retained values on exit. [99]

- `parsing_scope` retains diagnostic parse trees and declarative `tests.scm` call sites only within the active call and clears them on exit. [100]

- TypeScript anchor parsing reuses exact inputs and unresolved answers within one native request, keyed by active provider version. Unscoped callers use the separate process memo on the default `LanguageSet`. Anchor: `typescript_anchor_identifier`, `_process_typescript_anchor_identifier` [104]

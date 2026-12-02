# Memory Repository Lifecycle And File-Derived Knowledge

## Governing Overview
[mcp/overview.md](../../../overview.md)

## Purpose

This area connects memory-repository lifecycle operations with knowledge read from a selected memory text tree. Knowledge files are authority; their SQLite index is a disposable representation for forward and reverse lookups and the retained logical readers. Deleting an index loses no authored knowledge. This area does not own task approval, task status or Git attribution policy.

The route includes baseline adoption, converted recovery-leaf carryover, conversion and structural boundary crossing, text census inventory/publication, index capture/build/cache/query, and retained knowledge schemas, codecs, reads, anchor observations and comparison accounting. Application-layer knowledge writing owns ordinary record, entry and history authoring. Retired canonical database mutation, batch, copied-candidate, publication, portable import/export and changeset-merge accounts must not be read as current write routes.

## Hot Path Summary

A successful new converted baseline can refresh source briefs, folder indexes and the tree stamp after durable publication. The refresh uses the paired code source and requires effective exclusion of the derived folder.

Recorded Lean symbol reads use whole-name lookup and preserve uncertain exact keys as unsupported locators with no ranges; `_defining_extents` delegates to `extents.qualified_spans` so recorded anchor reads share holder-containment semantics with writer and conversion. The definitions memo retains scope metadata and keys by active provider version and script test-file class, and `CodeObjects` restricts process-global `SYMBOL_SPANS` reuse to the default `LanguageSet`. Native converted-card citation authoring uses the live reader. Legacy format 1 selects its historical reader before span lookup.

MIK-R109 adds reverse-locator queries on `KnowledgeIndex`: `entry_sidecar`/`entry_sidecars` identify declaring sidecars, `record_paths` identifies authoritative record files, and `uuid_text_ids` resolves projected UUIDs to text IDs. They read the existing index tables; schema, derived-cache custody and text authority stay unchanged. Caller-visible naming/state projection remains in the application layer.

A selected Git tree is read through objects without checkout; working-directory identity is captured with disposable Git index/object storage. Indexed JSON supplies parsed content. Nonexcluded onboarding Markdown and indexed-record Markdown companions ride alongside it unparsed for card and decision/facet comparison; record prose needs its indexed JSON sibling, onboarding prose does not. The builder skips Markdown before decoding JSON. JSON and comparison Markdown under the two knowledge roots can live in dot directories. Generated route caches and census data stay outside the index. Other tracked bytes can affect the captured tree key without becoming indexed documents.

The builder parses recorded files, writes `ix_*` relationships and projects the surviving logical tables. Parsing/schema/location/duplicate-ID problems name the offending file and make the index partial; cross-document integrity belongs to the knowledge validator. A complete build is consequently not a substitute for validator acceptance. The query surface carries tree key, converted state, completeness and problems in `Answer` values for its substantive lookups. The UUID-to-text-ID helper returns a plain optional string rather than an `Answer`.

The cache lives outside Git working trees, normally under `<coordination-root>/runtime/knowledge-index`. It recalculates a directory key for each lookup, rejects a cache inside a Git worktree before creating it, rebuilds files whose index format, record-model revision or key does not match, installs a completed temporary index by replacement, and evicts by age and budget. The budget is a 16 GiB total with a 2 GiB guarantee and a 4 GiB ceiling for every active master, and each index records the `<repo>/<master>` claims it serves in a bounded `<index>.masters` sidecar on a hit and on a build; a pass re-derives each master's state from its own document, evicts files only retired or completed masters hold first, then the least recently used files of active masters above their ceiling, then cross-master least recently used, never below an active master's guarantee, and reports a shortfall it cannot fit. A cold build takes that destination's own `.<destination stem>.build.lock` and rechecks reuse under it, so two destinations build at once; a separate `.evict.lock` directory guard orders the rename, the reopened index and pruning and never covers a build. Only a missing lock capability or a 60-second acquisition timeout lets a lookup coordinate process-locally. Defaults are fourteen days and 16/2/4 GiB; the retained current file is excluded from eviction and a report states each master's usage, guarantee and ceiling. `INDEX_FORMAT` is `ar-knowledge-index/v8`, with history identity `(path, id)` and derived FTS5 virtual table `ix_fts`. The filename binds the index format, the record-model revision and the tree key; the loaded build's source digest is metadata on the file, never part of its name. A process without a loaded build identity uses a private cache-instance namespace and reuses no persistent dataset. `open_cached_index` reopens the shared namespace's existing index only for a loaded build identity, without touching usage bookkeeping; age and budget eviction still cover every SQLite namespace. A landing may also ask the cache for the master's next base through `prewarm`: it builds through the same temporary, rename, lock, attribution and eviction path and is admitted only within the budget's free room, so a speculative entry never evicts another. A build also reads and fills a persistent parse store at `<directory>/parses.store`, one file inside the cache directory with its own `.lock`, keyed by each document's blob, path and record-model revision, and resolves the review proofs its standing resolution may consult in one batched Git read; a store failure falls back to parsing, and neither changes the index's rows.

Readers open existing index datasets through SQLite read-only handles. The store validates the one declared schema, reads identities/revisions, rechecks revision payload seals, and computes logical identity. Recorded-scope selection and paging remain separate operations. Application consumers supply exact selected datasets and source bindings; the index does not promote a record into an obligation or an approval.

## Construction And Ownership

Conversion reuse follows the current request owner when one is active. The reviewer child separately retains exact-byte document parses under entry and graph-weight limits and validates placement for each input file.

### Lifecycle and first baseline

`baseline.py` resolves lifecycle requests and consumes drift/ledger information. On converted memory, attributed history takes precedence as `already-adopted`; otherwise the payload distinguishes unavailable history, old-format cards, validator violations and actionable drift. Old-format-card detection belongs to first adoption, not ordinary validation of an existing baseline. Metadata-key first cells and Update History headings count; incidental prose mentions do not. `accept_drift` accepts stale anchors only, never legacy-card or validator refusals.

Converted first adoption validates the selected immutable tree with no comparison bases and with the code commit being attributed. An unbound validator refuses. Where changes require staging, preparation and validation use a private index; prepublication refusal or an exception during that interval leaves the worktree index untouched. Prepared `.gitignore` bytes are restored only when current bytes are provably those owned by preparation; concurrent external edits are preserved. When restoration returns normally, the original exception is re-raised; the unlink, write or chmod performed during restoration can themselves raise and mask it. This is the implementation boundary, not an unconditional original-exception guarantee.

Publication constructs a commit from the validated tree, uses a conditional branch update, and verifies the resulting commit tree. The implementation reads the parent HEAD inside `_publish_validated_tree`, after validation, and subsequently reads the branch name; it does not carry a ref/HEAD observation captured at validation into this helper. Thus exact tree publication is supported, while the inherited stronger claim that the branch must still point where validation saw it is not established by this local implementation. Publication and subsequent real-index preparation also lie outside `_prepare_stage_validate`'s restoration handler; the broad claim of rollback for every possible adoption exception exceeds that interval's source evidence.

`carryover.py` plans paired documents/sidecars at matching conversion versions, proves landed code per path, observes every code/test/entry anchor at official code and resolves outgoing record dependencies. Apply rechecks the exact configured open recovery leaf and source units, skips divergent target edits, imports approved pairs and missing records, regenerates indexes and validates the resulting worktree. Current moved content alone is rebound. Source history remains a reading aid; no staging, ref mutation, carryover commit or ledger refresh occurs. The recovery curator writes its own rows and normal closeout publishes. Unconverted input retains central conversion guidance.

An existing legacy root first answers `legacy-format` with conversion guidance; it cannot be adopted until it converts. An unattributed root converts in place before adoption; an official legacy line converts as one new leaf's first memory change and lands through normal converted validation. The command, read-only legacy database reader and conversion-format version 1 remain permanent because other clones and machines can retain unseen unconverted lines.

### Index and retained logical representation

`knowledge_index/tree.py` owns captured identity and matching bytes. Directory capture copies the real index with its timestamp, clears assume-unchanged and skip-worktree flags in the scratch copy for present paths, and preserves an absent skip-worktree path so sparse checkout does not become deletion. Its bytes then come from the committed blob. An ordinarily absent path is captured as deleted. Indexed bytes are checked against captured blob IDs; three unstable captures lead to refusal. These source predicates establish construction, not an execution verdict for any current worktree.

`build.py` retains each history file by path and the merged history of an owner, including reopened-leaf attempts. At build time it derives standing and writer from the selected memory tree's records, history and converted review facts. When a recorded reviewed tree is available, retained record content can be verified through the bound memory repository. The index stores current standing in `ix_record` and named revision evidence in `ix_revision`, so indexed reader queries need no history-file scan. History rows in the index retain their file path. `history_row(id)` returns all matching rows, since separate closed files may reuse an ID; the caller disambiguates by path.

`query.py` answers exact-path entries, invariant/family knowledge, incoming relationships, history by owner/subject/ID, proof entries, live invariants without proof, directory/subtree entries, direct-directory entries, live entry paths, path-target links and record enumeration. Directory prefixes respect boundaries: `dash` does not include `dashboard`. Live entry paths are returned once per entry, so repeated source paths can occur; this is an entry population, not distinct-file enumeration. Family governance checks the path, its ancestors and root route `.`. The root family route therefore covers root-level and deep paths. The list of live invariants without proof is information, not a gate: admission can use criteria other than a proving test.

`projection.py` maps text identities to deterministic UUID5 identities in a fixed namespace and derives revision identity from `<ID>@<revision>`. One text record contributes one revision in the selected logical projection. The revision's projected state comes from the same derived standing as direct index lookup. Projected provenance carries origin and record file, with a fixed epoch placeholder that must not be interpreted as recording time. Revision seals use the store's own invariant/family payload digest over the projected cells. Retired invariant/family records are omitted from the logical live representation, along with affected membership/realization rows; their records, entries, links and history remain visible in `ix_*`. Missing referenced invariants similarly leave their relationship visible in the index while preventing projection into referentially constrained logical tables. Proofs, routes, links, history and facet records use direct index tables rather than invented logical tables.

`knowledge/schema.py` owns one composed schema, its manifest, exact DDL, indexes, immutability triggers, required features and fingerprint pin. The surviving eight logical tables are repository, invariant, invariant revision, family, family revision, family member, source anchor and realization claim. The effective declaration is `ar-knowledge-sqlite/v10`, with `user_version = 10` and a new fingerprint pin. The logical revision row carries derived state. A v9 index refuses to open and the index cache rebuilds it. The index creates the logical tables it fills. Database triggers express immutability even for writes outside the usual operation. The pin checker rejects changed composition and explicitly directs callers not to repin the constant merely to accept a changed schema.

`connection.py` opens read-only handles with a one-second busy timeout. Its schema inspection checks the declared version, required tables, column order and required trigger names; these checks should not be inflated into a claim that opening recomputes every aspect of installed DDL. `store.py`, `families.py`, `memberships.py`, `records.py` and `view_source.py` provide the retained read vocabulary. Store identity enumeration returns every invariant or family identity in the bound namespace, ordered by its identity column, without a policy filter or computed count. Families are peer subjects, not inferred from invariants. The view reader reads membership from its dedicated table; it supplies recorded facts while application views own selection and classification. SQL ordering in row queries should not be confused with ownership of presentation policy.

`logical.py` canonicalizes declared tables, including empty tables, in manifest order, rows in primary-key order and columns in declared order, decoding typed JSON so equivalent JSON serialization does not change logical identity. It excludes physical database layout, database file location, journal/header state, mtimes, Git locations, ledger/cache state and rendered views. This exclusion does not mean authored path values or projected provenance fields disappear from the logical rows.

### Recorded reads, anchor observation and comparison

`knowledge/read.py` owns finite recorded-scope selection and whole-item paging. Directly containing families are frozen before membership expansion; families discovered through admitted members form an advertised, untraversed frontier rather than an invitation to recursive expansion. Identity selection does not choose a latest revision by insertion time or display version. Items have a declared stable order: invariant revisions, family revisions, memberships, realization claims, then advertised family links. Paging preserves the selection total on every page, reports cumulative emitted items separately, and leaves the current slice size in `len(page.items)`. A too-small budget cannot split an indivisible item or advance the position.

The application seam binds the read-only selected snapshot, permits a task-free baseline, and treats a cursor as a binding rather than a newly chosen scope. `read_refusals.py` keeps absence, snapshot mismatch, incomplete selection and budget failures distinct. An absent identity, a path without registration and a path invalid as a selector are different facts. Inherited path-selector intent admits literal `*`, `?` and `[` while refusing leading `:`; this proposal does not independently re-establish the entire selector-validation path. Registration absence never means no obligation or no semantic impact. `with_proofs=True` changes the path refusal wording to realization-or-proof claims for family-complete leaf reading; ordinary recorded-scope wording remains the default.

`read_anchors.py` observes recorded attribution against the requested tree, preserves its identity on every outcome, and never supplies content, reanchors ranges, searches for a replacement locator, or substitutes HEAD, a branch, a worktree or Markdown. No requested tree is a supported `not_requested` state. A resolver probes tree availability when constructed, not once per anchor. Exact symbols carry all defining extents; file locators carry no resolved range. An exact recorded blob with an out-of-bounds or unreadable line range remains `exact_recorded_blob` but has no resolved range and states why. Blob identity and usable locator extent are deliberately separate facts.

`read_anchor_memo.py` owns bounded, thread-safe LRU storage; `read_anchors.py` owns admission of successful content answers. Keys include repository root and complete object IDs, and grammar identity for parsed definitions. Refs and abbreviations are not admitted. Definite path absence can be remembered as an immutable tree-content answer, but object-store availability is not such an answer. The requested anchor resolver checks exact tree availability, path and recorded blob identity. Warmed locator content can remain available after that blob becomes unreadable. The unrequested wrapper reports that no tree was selected. Those are the two production call sites of this implementation.

`tree_observation.py` owns the shared source vocabulary and probe seam. `TreeChange` preserves the raw Git path, status, renderability, mode-change flag and reason for unknown content. Unavailable measurement differs from an empty measured change set. `TreePaths` checks agreement when entries are supplied, and requires partial state when unrepresentable paths are supplied; it does not require entries for every nonempty path-only value. Non-UTF-8 pathnames remain preserved separately and make the report partial. The display carries this limitation beside counts. The inherited production measurement uses delimiter-safe `git diff --raw -z --no-renames`, with acquisition owned by `application/review_source_inventory.py` rather than a second display-layer measurement.

`diff_attribution.py` owns pure arithmetic over that one supplied measurement: attributed, confirmed unregistered and undetermined are disjoint path buckets. Unchanged registered paths are context, not changes; multiple resolved links count a changed path once. Unresolved registered mappings remain visible rather than becoming absence. Attribution requires recorded bytes at the recorded path. Confirmed absence requires every required side to license it: `inspected` and independently established `known_empty` do, `unavailable` does not, and no supplied sides do not. The same `licenses_absence` predicate serves partitioning and the acquisition owner's subject-scope decision. A known selected-subject link establishes selected attribution; exclusive-outside labeling additionally requires complete subject scope. Unmeasured source population has no denominator, not zero. Non-text-carriable paths remain outside the reported path denominator with an explicit partial-measurement limit.

`diff_display.py` retains the shared seams through re-exports and carries one source observation with its partition. The former `attributed_paths(comparison)` was deliberately removed without replacement; `SourceAttribution.attributed_paths` is the measured partition's property, avoiding unchanged mapped context being counted as change.

`requirement_endpoint.py` locates the owning task under the coordination task plane and delegates packet/version resolution to `requirement_owner.py`. No coordination root and an invalid repository directory name produce named unresolved endpoint states. When the task root can be located it remains attached to an unresolved owner answer. Packet confinement and packet identity belong to the delegated owner, not an assumed absence of checks in this root helper.

Approval reads only `requirements/manifest.json` in approved-requirement-corpus format and its packets list. It reports the highest approved integer `v` version for the stable ID, no approved entry, or unknown with a reason for unreadable/missing/malformed input. `newer_than` requires comparable versions and a strictly higher approved version; unknown approval never supplies a newer-version trigger. Requirement links resolve endpoints; reconsideration first resolves, then checks approval at the resolved root, and unresolved endpoints trigger nothing.

The manifest read records the digest of exactly its read bytes, absence or named read failure. Packet observation is delegated: `tasks/task_intent.py` records task-root and packet-locator resolution, confines the Markdown packet, reads its bytes once and verifies stable ID/version. Outside a recording context these observations do not accumulate. The mandatory gate evaluates inside a recorded-read block and keeps that read set with the verdict. Reuse rechecks locator/existence observations before byte identities, so a retargeted locator invalidates reuse even for identical target bytes. These mechanisms are source contracts, not a fresh test result.

### Conversion, structural crossing and census

`conversion/convert.py` builds a conversion from memory files, the legacy database, code objects and pinned conversion version `1`, with the paired code commit additionally supplying the declared fallback for cards missing an anchor commit. This fallback is a specific conversion rule, not authority to add other approximations. The layout conversion is a no-op for a tree already holding `knowledge/layout.json`. Unsupported conversion versions refuse; whole converted-tree validation occurs before results are returned for writing. A refused conversion writes nothing.

The separate revision-standing conversion operates on an existing text tree. It removes old stored state words, adds writer evidence where needed and writes usable archived review facts into `knowledge/history/converted-reviews.json`. Each converted review fact normalizes worktree `role-reports` and absolute report references to durable `notes/reports/<rel>` paths via `worktrees/role_reports.py`'s shared `ROLE_REPORT_DIRECTORY`, `COLLECTED_REPORT_PARTS`, and `collected_report_ref` definition without touching the filesystem, leaving invalid, empty-tail, traversal, and non-report references unchanged. Closed attempt histories and authored meaning, conditions and links stay intact. The conversion accepts only attributable evidence. When competing legacy rows name one revision number, exact retained-content proof can establish reviewed standing without attributing an unresolved writer. A second conversion of the same inputs preserves the produced bytes. `conversion/state_conversion.py` also defines the shared `state_conversion_only` predicate so the knowledge worklist treats conversion-only JSON diffs (canonical legacy status removal and validated writer-stamp addition) as untouched without hiding non-canonical formatting, non-legacy status edits, existing writer changes, or other field edits.

`cards.py` converts legacy presentation into text cards and numbered references. Conversion and native card-reference authoring pass captured symlink modes through RowContext: symlink blobs are link-entry bytes, not referent contents or missing files; file/range anchors may bind those bytes, but named symbol anchors refuse before extraction. Citation coverage/deduplication and unmatched-note preservation stay separate. CodeObjects distinguishes blob absence from Git failure and may answer prefetched content locally; this is not an unconditional fresh availability probe.

`legacy_db.py` is a read-only export boundary rather than a retained canonical writer. It exports invariant/family heads with derived IDs, preserved legacy identity and origin, revision position in predecessor chains, empty family routes and legacy-unassessed admission. Realizations retain recorded blob/locator identity and compute content from that recorded blob, preserving visible staleness; derived-ID collisions refuse by name. `inputs.py` owns input acquisition and finished-file publication.

`base.py` converts an unconverted comparison base at its own paired code commit when the code store holds that commit and otherwise at the caller-supplied code commit, at the candidate's pinned version, keeping mechanical conversion separate from semantic change. Crossing moves leaf no-impact markers into source-bound history: each file row binds its paired-commit blob or absent sentinel; an overview binds every tracked source below its route. That full provenance set is not automatically a later changed-path-only answer, so currency may require a new row. An unreadable paired tree raises a markers-step CrossingError, not invented absence. Structural converted merges preserve version disagreement and authored conflicts; commit validation remains the managed consumer's responsibility.

`crossing.py` merges Markdown by lines, sidecar references by number, realizes/proves by entry ID, and records/other JSON by fields. Mechanical anchor fields are blob, content and line numbers. Authored-versus-mechanical decisions preserve the authored side whole; both-mechanical changes choose incoming; deletion defeats a merely mechanical modification. Differing authored edits remain curator conflicts. Reference alignment moves prose markers together with their reference mapping rather than requiring manual curator renumbering. Conflict markers are explicit validator-refused JSON, not silent acceptance of one side; record conflict resolution belongs to the writer and increments beyond the higher revision. Later reads report anchor staleness after crossing. The writer-aware merge excludes writer stamps and legacy state words from structural conflicts. Exact selected content retains its side's eligible writer and review proof. On a stripped tie, stored bytes keep the sole side changed from base (absence at base counts as changed on both sides), else the sole state-form side (no legacy typed status word and a stored writer), else own; crossing selection treats stripped equality as tied so stamp-only ties join both sides' admissible reviews and write no crossingSelections row when both lines share selection history. When the result combines actual meaning changes from both sides, the product stamps that revision and records it in the applicable writable history. Competing contents at one revision number retain their content-specific evidence.

`card_authoring.py` is a distinct converted-card reference authoring route using the code working tree. Citation rows become evidence lines and resolved sidecar references; an existing trailing reference number reauthors that number, placeholders remain prose, and missing sidecars can be constructed. Removing unreferenced entries is limited to the explicitly named card. Invalid sidecars, conflicting reuse of a cited number, and adjacent merged tables involving citations produce named card refusals. Every card is prepared before the write phase, but passing cards are written even when others were refused. Markdown and sidecar are consecutive `write_text` calls; this is not a demonstrated atomic pair or batch transaction. Cards without citation tables are untouched except the named-card pruning case.

`knowledge_census/inventory.py` mechanically inventories pinned code and memory commits through Git objects. It identifies sources/artifacts and nearest governing overview routes, importing the actual overview-route selector from the lower `memory_quality/knowledge_census/files.py` reader while retaining the public census-package re-export. Artifact enumeration includes dot directories and excludes generated route caches. It inventories paths without reading source content or authoring semantic claims. Unreadable baseline commits/trees refuse without an inventory. `writer.py` checks census candidate files against the existing base before publication, refuses unconverted memory and uses per-file atomic writes. Initial creation writes inventory first and baseline last as its commit point; inventory-only interrupted creation is refused by validation and can be completed by retry. This is not an all-files transaction. Bounded census measurement/reporting belongs to memory-quality owners; the earlier migration-to-canonical-store writer is retired.

`durable_evidence.py` defines `<task_root>/notes/reports` once because evidence must survive cleanup of enclosure/worktree-group directories. Single-artifact publication retains its one-plain-filename rule; directory-shaped comparison generations derive their root here instead of inventing a second durable location.

## Invariants And Boundaries

Text authority, derived indexing, validator integrity and lifecycle publication are distinct responsibilities. The index cannot author an obligation, its complete state cannot certify the whole tree, and recorded proof absence cannot become a delivery gate. Authored scope/family relationships are not inferred from folder proximity, names or symbols. A recorded absence, an unavailable observation, an unsupported locator, stale bytes and an invalid selector are separate outcomes.

Logical identity is independent of database storage location and physical serialization, while recorded path/provenance values remain semantic inputs. One pinned schema and store-owned revision seals replace the retired generation-dispatch account. Read-only handles prevent dataset repair during reads; no fallback generation or working-tree substitution is authorized by these read contracts.

Source measurement and attribution share one population and one absence predicate. Partial or unavailable observations retain their limits, and unmeasured counts are not fabricated as zeros. Snapshot/cursor mismatch cannot return a page assembled from mixed revisions. Exact recorded blob identity does not by itself establish a usable line-range locator.

Converted adoption requires validation and refuses legacy-format cards independently of accepting drift. Converted carryover writes only the admitted recovery worktree, validates/rolls back its own extent and makes no commit or source-history copy. Structural crossing resolves mechanical differences under declared rules while preserving authored conflicts for the curator. Prevalidation preparation, conditional ref publication, per-file atomic publication and multi-file rollback are different guarantees and must be described at their actual scope.

Current tree review requires the judgment pane rather than projecting supporting-record channel bags, curator-assessment displays or applicability summaries. The pane carries this leaf’s selected-subject history rows in attempt order and proof entries with authored facets and after-code currentness; these are not executed proof results or inferred semantic conclusions. Measured no judgment and unreadable history remain distinct. Task context has no selected knowledge subject and reports unavailable judgment rather than an empty successful collection. No cross-repository authority contract is established by this overview merely because lifecycle helpers address external memory or readers refer to code objects.

Historical pre-L57 supporting-record contract, not a current wire or collection producer: Current review retains curator-owned assessments/evidence and their authority availability. Detection signals, verification observations, evidence claims and the removed authored-effects matrix remain unavailable without measured counts. Proof entries and worklist history retain their own answers; neither substitutes for a retired canonical supporting-record channel.

## Historical And Verification Limits

The retired SQLite account remains provenance: insert-only sealed revisions; shared post-insert lineage checks evaluated before writes; family identity and revision graphs; recorded anchors with identity-plus-digest removal; exact membership pairs with both read directions and stale-caller removal; anchored realization transactions; shared endpoint checks; typed operation/table refusal context; schema fingerprinting; and lock-guarded mutation, copied candidates, publication, portable roundtrips and changeset merging. These responsibilities explain earlier intent but do not authorize reinstating their deleted writers.

Named historical limits remain explicit. The former fifteen-trigger account disclosed a `family` identity immutability gap; its old witness and exact former enforcement are not re-established by the current eight-table schema inspection. The former detection input identity included namespace/route/policy/extractor/vocabulary versions, declared inputs, per-side digest/tree/root/task/selector binding and the run ID. Its digest deliberately identified an execution as well as inputs; the run-independent-input-digest question remained open, and the module did not select which run a scope should report. Detection and observation-row codec owners are retired; the old extraction/re-export account through `evidence_records` is historical, not a present public codec door.

The former registered-scope account required exact declared datasets, exact changed-path anchors, side-specific membership and only the declared composition policy, independent of R07 retrieval/paging. It refused named unresolved inputs rather than silently constructing a partial scope, and inferred no membership from proximity. Its current owner is not re-established here; preserve it as inherited semantic intent rather than claim the retired module executes it.

The KS-L23 repair account remains historical: old-side primary-key selection for changeset deletes/updates; post-replay precommit route-cycle refusal; detection identity separation for multiple coverage items; and corrections to envelope registry, generation-wrapper and citation-schema documentation. Its append-only selectable-generation policy belongs to that retired substrate. Its pyright lesson remains a reporting limit: broad and scoped invocations were not interchangeable evidence, and claimed repairs were described as real types rather than suppressions. Historical registry sizes, schema counts and uncommitted-worktree statements describe their old bases, not this checkout.

The anchor-reuse incident remains a named historical warning: a receipt could name `other` while the stored realization referred to `resolve_budget`; the former repair used a shared stored-anchor read and refused mismatched supplied path/blob/locator before planning, while preserving matching reuse, allocation-per-creation, revision-keyed anchor identity and separate claim identity. The current former-owner reader/caller pair is not established by this proposal, so its preservation is historical intent, not a new acceptance claim.

The inherited curator candidate-source/progression account is not resolved to a present owner here. It described exact working-source capture and progression of only draft candidate code after matching predecessor receipt and logical dataset under the existing lock, while preserving strict opening, knowledge/allocation state and the original before half. Keep that named continuity intent and its receipt-to-resolution sharing as unverified historical claims; do not infer a replacement operation or whole-call-path absence from this uncertainty.

Earlier claims that the installed runtime never reached conversion/index/census before MIK-R37 describe pre-cutover timing, not present reachability. The old publication sink's `database_frozen` claim names a retired `knowledge/publication.py`; no present sink is established here from that old name. KS-L15's manifest repointing was a citation-only account, not a route behavior change. Superseded evidence-table formatting and numbered references are provenance managed separately by the parent.

Historical test passes, counts, performance figures (including the anchor memo's approximately 1.3–1.6 seconds to 0.3 seconds), golden-digest claims and delivery statements are inherited observations, not fresh acceptance. This proposal examined all supplied card prose and bounded source witnesses at the named checkout. It ran no product code or tests and makes no execution, publication or certification verdict. Old witnesses not examined or no longer present remain explicitly historical/uncertain.

## Historical Reference Provenance

These retired source accounts preserve earlier intent only. Their former citation numbers are inert, not current source guarantees.

- Historical pre-L57 reference account only; the named supporting-record acquisition/availability/applicability owner is removed, not a current wire guarantee: Retained reference account (no fresh execution or acceptance inferred): Current record owner marks retired classes unavailable. (historical reference 28; retired in L57)

- Historical pre-L57 reference account only; the named supporting-record acquisition/availability/applicability owner is removed, not a current wire guarantee: Retired supporting-record channels remain unavailable without fabricated counts or proof/worklist substitutions. (historical reference 166; retired in L57)



- Retained reference account (no fresh execution or acceptance inferred): The per-file detail for the module that gained the export.


- Retained reference account (no fresh execution or acceptance inferred): The memo module's tables and admission test. 

- Parser completeness is distinct from validator integrity and history files are retained by path. 

- Packet owner confinement and recorded locator observations support gate memo invalidation before byte rechecks. 

- Retained reference account (no fresh execution or acceptance inferred): The cache refuses a Git working tree. 

- The cache refuses a Git-worktree location and evicts by age/size around temporary-file publication. 

- Retained reference account (no fresh execution or acceptance inferred): The retained line is one consumer entry of the shared curator-coherence fixture author `mcp/tests/curator_coherence_test_support.py`; the former knowledge-merge case harness and its `contract:common-base-merge-cases` registration are retired with the canonical database, and no current contract id replaces them.

Anchor: `_approved_packet_ref` `changed_observations`

- Retired at the fifth freeze d59c3493: mcp/tests/evidence-lifecycle.toml:1159-1159 - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/memory/knowledge/read_anchor_memo.py::BoundedMemo - the bytes it recorded now occur 8 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/memory/knowledge_index/cache.py::KnowledgeIndexCache - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/memory/knowledge_index/build.py::_parse_knowledge_file - the bytes it recorded now occur 2 times in the file, so no single home can be named and it is not given to the likelier one; mcp/src/agents_remember/kernel/recorded_reads.py::changed_observations - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

## Evidence

Anchor: Build charter, `ParsedTree`, `_parse_knowledge_file`

- Retained reference account (no fresh execution or acceptance inferred): A missing object against a Git failure. [2]


- Retained reference account (no fresh execution or acceptance inferred): Live entry paths, links to a path, and every record of a kind. [6]

- Retained reference account (no fresh execution or acceptance inferred): The shared link query `_incoming` delegates to. [7]



- Retained reference account (no fresh execution or acceptance inferred): Every record ID of one kind, sorted; since MIK-R29 the reader's `records_of_kind` is built on it. [10]

- Retained reference account (no fresh execution or acceptance inferred): The absence refusal, naming proof claims when the leaf read asks. [13]


- The requested anchor resolver checks the selected tree. Its unrequested sibling reports that no tree was selected. Both call the same anchor implementation. [16]


- Retained reference account (no fresh execution or acceptance inferred): The memo module's tables and admission test. [17]

- Retained reference account (no fresh execution or acceptance inferred): The bound-checked line-range observation. [18]

- A recorded symbol observation returns the defining extents when the selected key is established, sharing `extents.qualified_spans` containment. [19]


- Retained reference account (no fresh execution or acceptance inferred): **The partition arithmetic and its four rules, with the one predicate behind both the bucket and the exclusive-outside label.** [20]

- Retained reference account (no fresh execution or acceptance inferred): **The shared observation vocabulary and its two construction rules.** [21]

- Retained reference account (no fresh execution or acceptance inferred): **The display seam: one observation, the carried partition, the two established omissions, and the deliberate non-replacement.** [22]

- Retained reference account (no fresh execution or acceptance inferred): **The exported root, and the shipped value it returns.** [23]

- Retained reference account (no fresh execution or acceptance inferred): The single-file publication the export deliberately does not replace. [24]

- Retained reference account (no fresh execution or acceptance inferred): **Its first consumer, which derives the whole generation layout from it.** [25]

- Retained reference account (no fresh execution or acceptance inferred): The per-file detail for the module that gained the export: the durable root and the shipped value it returns. [26]

- Retained reference account (no fresh execution or acceptance inferred): The two operations and twelve codes the merge added to the shared vocabulary. [39]

- Retained reference account (no fresh execution or acceptance inferred): **The read half's selection policy: `F0` frozen before membership expansion, the advertised-and-untraversed frontier, and the declared item order.** [41]

- Retained reference account (no fresh execution or acceptance inferred): Whole-item paging over an already-selected scope. [42]

- Retained reference account (no fresh execution or acceptance inferred): **The corrected page counts: the declared total on every page, the walk's cumulative figure, and the slice size in `len(page.items)`.** [43]


- Retained reference account (no fresh execution or acceptance inferred): **The three genuinely different facts of a path refusal, and the corrected predicate (`*`, `?`, `[` admitted; leading `:` refused).** [45]

- Retained reference account (no fresh execution or acceptance inferred): The read's refusal vocabulary, one factory per observable failure point. [46]

- Retained reference account (no fresh execution or acceptance inferred): **The one decoder a read page and the logical digest share.** [47]

- Retained reference account (no fresh execution or acceptance inferred): The read's path lookup, which is how a path seed selects. [48]

- Retained reference account (no fresh execution or acceptance inferred): The edge lookup the directly containing family set is derived from. [49]

- Retained reference account (no fresh execution or acceptance inferred): The read's composition seam and its three boundaries (read-only handle, task-free baseline, cursor-as-binding). [50]


- The selected current nodes assert sibling-realization/family discovery, a one-item page advertising another location, and unavailable tree lookup distinct from path absence. [51]


- Retained reference account (no fresh execution or acceptance inferred): The retained logical body encoder and logical digest operate with the one composed CURRENT_GENERATION; its structural guard checks the pin, and the store opener is read-only. No deleted generation registry supplies these current owners. [65]

- Retained reference account (no fresh execution or acceptance inferred): The two portable operations and the one code they added to the shared vocabulary. [68]

- Retained reference account (no fresh execution or acceptance inferred): The candidate list is the path and every ancestor, nearest first, ending with the root route `.`; `families_governing` matches routes against exactly this list. [84]

- Retained reference account (no fresh execution or acceptance inferred): A family routed at the root governs a root-level file and a deep file. [85]

- Retained reference account (no fresh execution or acceptance inferred): **Every invariant identity the namespace records, ordered by the identity's own column, with no filter and no count.** [88]

- Retained reference account (no fresh execution or acceptance inferred): **The same enumeration for the surface's other admitted subject kind.** [89]

- Retained reference account (no fresh execution or acceptance inferred): The row decoder both new reads use, so a listed identity is a decoded identity rather than a column tuple. [90]

- Retained reference account (no fresh execution or acceptance inferred): The consumer's entry half: the catalogue enumerates every recorded identity of both snapshots under the recorded namespace — no per-subject comparison runs and no subject is dropped to imply a smaller population (`ICR-R09@v1`). [91]

- Retained reference account (no fresh execution or acceptance inferred): **The status-bearing change: the raw path as the address, Git's status, the renderability and the reason an unknown is unknown.** [95]

- Retained reference account (no fresh execution or acceptance inferred): **The observation's two renderings and its two honesty rules: paths and entries cannot disagree, and an unrepresentable path implies a partial observation.** [96]

- Retained reference account (no fresh execution or acceptance inferred): **The advertised command, now the delimiter-safe interface the measurement itself reads.** [97]

- Retained reference account (no fresh execution or acceptance inferred): **The expansion detail that states a partial observation's own limit instead of only counting the paths it could carry.** [98]


- Retained reference account (no fresh execution or acceptance inferred): Source-path observation cases moved with meaning preserved. [100]





- The index builder reads a memory snapshot and reports the file and reason for each recorded parse or placement problem. [103]




- Retained reference account (no fresh execution or acceptance inferred): The pure conversion, its version pin and its validation. [107]

- Retained reference account (no fresh execution or acceptance inferred): No anchor text lost: it is kept in the note. [108]

- Retained reference account (no fresh execution or acceptance inferred): The read-only reader. [109]

- Retained reference account (no fresh execution or acceptance inferred): Rule 7 for any comparison consumer. [110]

- Retained reference account (no fresh execution or acceptance inferred): Rule 8's item rules and conflict markers. [111]



- Retained reference account (no fresh execution or acceptance inferred): The card authoring's entry. [114]

Numbered findings [116] and [149] describe converted carryover planning, conversion refusals and apply-authority checks; their notes and targets were revised for this candidate. The inherited source accounts remain in the immutable base and M1 evidence; they do not establish execution by a retired owner.



- Retained reference account (no fresh execution or acceptance inferred): Two tables with no blank line between them are refused when either holds citations. [118]


- Retained reference account (no fresh execution or acceptance inferred): The reconsideration step resolves the endpoint and asks for the approval. [129]


- A kept gate verdict is served only while its recorded observations match. [130]


- Retained reference account (no fresh execution or acceptance inferred): The manifest lookup returns the highest approved version. [131]

- Retained reference account (no fresh execution or acceptance inferred): A requirement endpoint triggers only on a newer approved version. [132]

- Retained reference account (no fresh execution or acceptance inferred): The gate's warm pass becomes the refusal when a packet locator is retargeted to identical bytes. [133]

- Retained reference account (no fresh execution or acceptance inferred): The endpoint's state, code, detail, task root and key. [134]

- Retained reference account (no fresh execution or acceptance inferred): The task root, or none for a repository that is not one directory name. [135]

- Retained reference account (no fresh execution or acceptance inferred): The resolution: no root, a root outside tasks, or the owner's answer; no packet is recorded here. [136]

- Retained reference account (no fresh execution or acceptance inferred): The approval answer and the comparison with a version. [137]

- Retained reference account (no fresh execution or acceptance inferred): The manifest read records the bytes, an absent manifest or a failed read. [138]

- Retained reference account (no fresh execution or acceptance inferred): The approval lookup with its three states. [139]

- Retained reference account (no fresh execution or acceptance inferred): The latest approved version of one ID. [140]

- Retained reference account (no fresh execution or acceptance inferred): The owner the packet question is handed to. [141]

- Retained reference account (no fresh execution or acceptance inferred): The owner records the two resolutions and the packet's bytes. [142]

- Retained reference account (no fresh execution or acceptance inferred): An unreadable baseline is refused. [143]

- Retained reference account (no fresh execution or acceptance inferred): Every write is checked, then written atomically. [144]

- Converted first adoption preserves attributed-history precedence, lists legacy cards and refuses them without a drift waiver. [145]

- Knowledge text is authority; the retained package owns derived schema/codecs/reads rather than canonical writers or approval. [146]



- Converted baseline validates a paired immutable tree; publication reads its comparison parent after validation. [147]


- Adoption distinguishes legacy-card/validator/drift refusals and drift acceptance cannot clear the first two. [148]




- History lookup returns every matching path-bearing row and proof absence is informational. [152]



- Read handles and identity enumeration retain their separate boundaries. [156]

- Selection freezes directly containing families before expansion; paging preserves total and cumulative counts. [157]


- A selected tree can identify the exact recorded blob while retained content resolves its locator after blob loss. A cold missing blob can preserve the identity without a resolved locator. Anchor: `_observed_entry`, `_recorded_lines`, `_blob_definitions` [158]



- Attribution requires a measured denominator and licensed side inspection; no inspected sides license no absence. [159]

- Path/entry equality is conditional on supplied entries, while unrepresentable changes require partial state. [160]

- Requirement approval records exact manifest reads and distinguishes approved, not approved and unknown. [161]

Retired at the fifth freeze d59c3493: mcp/src/agents_remember/application/knowledge_gate/memo.py:83-92 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c052b2593b85d9baf425cc1d5c46f384b13fc9ea. Retired means the anchor no longer stands, not that the cited subject was deleted. [162]

- Converted card authoring prepares all cards, reports refusals, then writes passing Markdown and sidecar files consecutively. [163]

- Legacy export preserves recorded anchor identity; crossing keeps authored conflicts explicit and separates mechanical edits. [164]

- Census validation precedes per-file atomic writes; baseline-last creation has an explicit interrupted-creation state. [165]

- Durable task reports have one shared root, distinct from the single-file publication route. [167]

- Unparsed onboarding versus indexed-record prose companions. [168]

- Captured symlink modes passed to range/symbol authoring. [169]

- Paired-code crossing marker provenance. [170]

- The response requires judgment and retains knowledge/source identity without the removed supporting-record fields. [171]

- Selected-subject history and membership rows are rendered in attempt order, with proof entries supplied separately and explicit none/unavailable states. [172]

- The regression asserts required judgment and absence of removed wire channels; this is source/assertion evidence, not a fresh test run. [173]


- Converted carryover requires matching layouts and exact recovery-leaf authority, writes paired worktree units and leaves curator rows/publication to ordinary closeout. [174]



- Retained reference account (no fresh execution or acceptance inferred): The package map. [101]


- The conversion and index packages describe their module boundaries. [106]

- Carryover admits matching converted roots; unconverted inputs retain central conversion refusal. Planning reads candidate evidence without writing memory. [116]
- Carryover checks the central cutover refusal for an unconverted input; converted apply requires the exact configured open recovery leaf. [149]



- KnowledgeIndexCache names its shared namespace by the index format and the record-model revision, and uses a private namespace when the loaded build identity is unknown; the loaded build digest is metadata and the known-build gate, never part of the name. [175]


- open_cached_index opens the shared namespace only for a loaded build identity and performs no usage bookkeeping; an unknown identity yields no reusable index. [176]



- Index build derives current standing and writer evidence from one selected tree. [189]




- The declared cache schema stores both current standing and per-revision writer evidence. [190]


- Revision-standing conversion plans stored state-word removal and companion review facts. [191]

- Crossing merges authored fields and applies selected-side or product writer evidence. [192]

- Retained reference account (no fresh execution or acceptance inferred): The two proof lookups. [113]
- Retained reference account (no fresh execution or acceptance inferred): The count model that refuses its own arithmetic contradiction at construction. [44]
- Retained reference account (no fresh execution or acceptance inferred): Entries at or under a directory, and of the files directly in it. [5]

- Projection uses deterministic identities, store-owned seals and retains retired/unprojectable facts in direct index tables. [154]
- Retained reference account (no fresh execution or acceptance inferred): The store's own seal on each projected revision row. [8]
- Retained reference account (no fresh execution or acceptance inferred): The index keeps each history file by path. [117]
- Retained reference account (no fresh execution or acceptance inferred): The captured-state key. [102]
- Captured bytes match a disposable captured tree; sparse-checkout omission is treated distinctly from deletion. [150]
- Retained reference account (no fresh execution or acceptance inferred): The capture copies the index with its time. [119]


- The current logical store is schema v10, with an explicitly pinned fingerprint. The rebuildable index uses layout v8. [155]



- The schema's v2 record explains the inaugural cache rebuild after the payload-seal change. A cached index whose format differs from the current format is rebuilt. [9]


- Retained reference account (no fresh execution or acceptance inferred): Retired records are left out of the projection. [104]
- Retained reference account (no fresh execution or acceptance inferred): Rule 8's steps. [112]
- Parser completeness is distinct from validator integrity and history files are retained by path. [151]

- `state_conversion_only` defines the single canonical predicate for recognizing state-conversion-only record JSON diffs. [193]

- Retained reference account (no fresh execution or acceptance inferred): **The probe this route's expansion is reached through, now a one-line delegation to the review's own observation.** [99]

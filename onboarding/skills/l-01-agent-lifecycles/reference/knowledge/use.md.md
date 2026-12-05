# skills/l-01-agent-lifecycles/reference/knowledge/use.md

## Governing Overview

[overview](../../overview.md)

## Purpose

Explains how all nine roles combine attributed repository knowledge with direct code inspection at their working step, choose and complete `knowledge_read` views, and follow per-role boundaries across all eight non-Bootstrap roles (Architect, Orchestrator, Manager, Worker, Reviewer, Investigator, Curator, and Consolidator).

## Code Commentary

A fuller `read_ar_files` reply can include the source file's rule text. A compact reply can name a missing saved brief. Open a current saved `briefs/<path>.md` in the memory root when present. The next write covering the file or its folder renews a missing or older saved brief when the writer can refresh it. `knowledge_read` (`view="curation_bundle"` as Curator leaf default, `view="impact"`, `view="search"`, `view="records"`, `view="dependent"`, and structural/specialist views) provides direct attributed-knowledge retrieval while keeping retrieved claims subordinate to reading source code and running tests.

The workflow binds `memoryRoot` on `agents-remember-task`—or omits `memoryRoot` when `contractPath` (leaf seats) or `repo_id` (official trees) names the selection, noting that a bare `repo_id` inside a leaf enclosure refuses—with automatic code-tree pairing from `contractPath`, `repo_id`, or `memoryRoot` (overridden by `repositoryRoot`/`codeTreeId`), pages every view through `continuation` until complete, and selects the view that fits the question: `view="curation_bundle"` with `contractPath` as the Curator leaf default (computing the worklist once against `B..C` and `K_B..K_C` and writing content-addressed `knowledge-curation-bundle-<16hex>.{md,json}` under `<enclosure>/reports/` without modifying Git or building a derived SQLite index; open `markdownReport` first and `report` lossless JSON only for `> 4096 B` clamped diffs or full metadata/raw anchors), `view="impact"` for files/folders (compact by default—preferring one `impact(files=[...])` sweep over looping `source_context` per file and passing `compact=false` for full family guarantees/siblings), `view="search"` for concepts/terms, batched `view="records"` (up to 25 text IDs, paginated up to 20 per page) without opening JSON files one by one, `view="dependent"` with `staleOnly=true` (compact by default for closeout triage; `compact=false` for full moved-link and unverifiable rows), and `view="record"` with `compact=true` to bound large records' timelines and entry documents inside the answer bound. Native file opens remain reserved for source code, tests, saved briefs, onboarding cards, and any record detail not carried by `records` or `impact`. Stale memory may orient only when labelled stale and checked against code; a recorded proof describes what a test demonstrates rather than a fresh passing run; refusals, partial indexes, and unverified currentness are reported as gaps; and setting facts come from their authority (`server_info`, resolved memory settings, user settings), never from omitted compact fields.

Role sections cover all eight non-Bootstrap roles with anti-overreach boundaries: Architect (`impact`/`search`/`records` for diagnosis/planning; `consolidation_proposal` only for consolidation planning), Orchestrator (`impact`/`search`/`records` for sprint scope/overlap/rulings; read-only compact `dependent` triage only), Manager (`impact`/`search`/`records` for leaf scope/rulings; compact `dependent` closeout triage without replacing Curator/Consolidator authoring or full receipts), Worker (`impact`/`records` pre-edit and on failing-test `proves` links alongside briefs; no memory authoring, `writers`/`consolidation_proposal`, or dependent sign-off), Reviewer (`impact`/`search`/`records` on every changed file plus memory-lane `dependent(staleOnly=true)` receipts without filtering the diff), Investigator (`search`/`impact`/`records`/`dependent` alongside code/logs without editing code/memory/tasks), Curator (leaf intake starting with `knowledge_read(view="curation_bundle", contractPath=...)` opening `markdownReport` first and lossless `report` JSON fallback for `> 4096 B` clamped diffs/full payloads, `search`, batched `records` up to 25, `dependent(staleOnly=true)`/`compact=false` for full-repository standing-dependent closeout verification alongside `curation_bundle`'s `B..C`-touched stale dependents, keeping `knowledge_diff` and post-write full `memory_quality_check` intact and stopping once `curator_coherence` `validate` returns `state="valid"` and `closeoutReady: true` unless code or memory changed or assessments need rendering, and reserving `view="impact"` strictly for `incomplete`/refused bundles, zero-diff/foundation tasks, or out-of-scope `familySiblings`/`weaknesses`), and Consolidator (`impact`/`search`/`records` on `consolidationList` families/rules and compact/full `dependent` verification with zero code edits). `view="writers"` and `view="consolidation_proposal"` remain specialist consolidation surfaces.

## Evidence



- Knowledge and code reads are used together, and stale memory is labelled. [1]


- Reads bind the selected memory root with automatic code-tree pairing, cover `curation_bundle` (Curator default, `markdownReport`/`report`), text-bearing `impact`, `search`, and `records` views plus compact `dependent` triage, page to completion, and reserve native file opens for source code, tests, briefs, and uncarried documents. [2]
- Recorded proofs are not passing runs, and gaps and counts are reported without claiming completeness. [3]
- Setting facts come from their owning source. [4]

- Per-role sections apply `knowledge_read` across all eight non-Bootstrap roles (Architect, Orchestrator, Manager, Worker, Reviewer, Investigator, Curator defaulting to `curation_bundle` with `impact` narrowed to fallbacks, and Consolidator) with anti-overreach boundaries and without filtering the review diff. [5]





- The Reviewer role reference index links this file under Baseline/knowledge. [6]






- The knowledge-use detail names `briefs/<path>.md` under the memory root. The Worker role directs the pre-edit brief read. Fuller runtime rows can include rule text. Compact rows can retain a pointer even when the saved brief is missing. [8]

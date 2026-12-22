# mcp/src/agents_remember/application/knowledge_worklist/touched_records.py

## Governing Overview

[knowledge worklist overview](overview.md)

## Purpose

This module registers `touched_record` and detects JSON or Markdown changes to decisions and facet records that existed in the memory base, exempting state-conversion-only JSON diffs (`state_conversion_only`) when the Markdown sidecar bytes match. Its facts carry both sides' revisions and statuses; the satisfying leaf `record` row must match the candidate revision and the kind of change.

`_deferral_only_dependent_change` detects when a `DependentRecord` changed only in `deferrals` (plus `revision`/`writer`) with unchanged Markdown and marks its `touched_record` item with `facts["deferralOnly"] = True`.

## Code Commentary

### Logic

The detector filters base record IDs by the supported decision/facet prefixes, locates the JSON and optional Markdown on both sides, and compares their bytes. When Markdown sidecar bytes match and the JSON diff satisfies `state_conversion_only`, the record is skipped as untouched; any Markdown change, addition, or deletion still raises. A new record raises no item because iteration starts from the base. A missing candidate record is left to structural validation, not silently treated as a retirement judgment.

`_EXCLUDED_TOUCHED_PREFIXES` removes `weakness` (`WKN`), `proof_package` (`PPK`), and `formal_claim` (`FCL`) from `TOUCHED_RECORD_PREFIXES`: changed weaknesses, proof packages, and formal claims never raise generic `touched_record` items. For weaknesses, what can raise instead is the advisory `weakness_anchor` item MIK-R118 defines, and only under its own predicates: it is assembled from the code change paths, so it needs an open weakness at the base whose anchor lies at a changed code path — a new weakness, a record-only change, a closed weakness or a change outside the anchor raises nothing. Formal proof packages and claims carry their own typed verification records and never request prose history rows. A weakness still takes a `record` history row when a leaf names one, so the item's subject pattern stays the full record-row pattern. The two statuses an item carries are read through `record_status`, the one lifecycle word for records that carry one.

The only status-mark exemption is a JSON-only change to `under_reconsideration` backed by the current leaf's own `raise` row in an open history file. Changed prose, another JSON field, a foreign raise or a closed attempt prevents that exemption. The per-owner merged history aggregate is deliberately not used to establish this permission.

### Invariants And Boundaries

- A newly retired status requires `retired` at any revision; otherwise a higher revision requires `changed`, and the remaining case requires `no_impact`.
- Markdown addition, deletion and editing can raise an item even when the JSON bytes do not change.
- The detector creates items, not history rows, and does not infer authorship or acceptance from a file change.
- This is the general detector contract. The packet's L53 producer limitation exempts this leaf's own Curator record repairs from writing the new row kind; that handoff qualification is not implemented as a new byte-comparison exception here.

## Evidence

### Repo-Internal References

- The registered satisfying-row contract prioritizes newly retired status before revision growth. [1]
- A qualifying raise must belong to the current owner and an open individual history file. [2]
- The status-only exemption rejects other JSON field changes. [3]

- JSON/prose comparison of base records skips unchanged or `state_conversion_only` JSON diffs when Markdown sidecars match, emits revision/status facts, and leaves structural deletion elsewhere. [4]

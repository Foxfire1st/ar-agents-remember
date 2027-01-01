# mcp/src/agents_remember/application/knowledge_gate/predicates.py

## Governing Overview

[Application overview](../overview.md)

## Purpose

Dispatch every worklist kind to its own satisfying predicate over parsed leaf history, candidate knowledge and actual code currentness. Missing predicates and unreadable observations are not generic-row passes. A Git read failure or timeout raises `GitReadFailed` and makes the whole gate run `incomplete`; a persistently unavailable object or unsupported grammar is instead an ordinary not-current observation that leaves its item open.

## Code Commentary

Invariant rows must cover the required touched/moved/stale entries and every declared addition, retirement or reanchor; their recorded revision must match the candidate invariant, and surviving covered entries must be current at C. A leaf-owned record change retains its governing changed/deleted disposition while it differs from the parent line. That governing-disposition check precedes missing-cover and revision diagnostics; when it fails, the reason also lists any missing covers. Family rows separately check own-revision drift, hidden guarantee changes, the exact examined member union, member revisions and uncovered invariant obligations. These predicates are structural/currentness admission, not an independent review of whether reasons or effects are true.

Ordinary onboarding admission now consumes a typed `OnboardingTraceRow`, the winning row's own history-file closed flag, exact `sourceBlobs`, and counted-change facts. A current `updated` row needs a counted change; `no_impact` needs the current source binding; sourceless rows answer only from their closed historical file. Counted Markdown alone is not a new ordinary answer. Missing blobs, changed sources, sourceless open rows and unsupported update claims each have their own named repair reason. [1]

Unexplained covered changes keep the existing `no_invariant` requirement. An uncovered change instead consumes its own onboarding-trace facts and applies the same typed onboarding/currentness rule; mere presence in a subject-to-ID map is insufficient. [2]

The new `unassigned_invariant` predicate requires a typed membership row and compares its recorded revision with the subject invariant in K_C. `touched_record` requires a typed record row at the item's revision, with disposition derived via the exported `expected_record_disposition` single source of truth (shared with the writer's `history_check.py` pre-check): newly retired wins, otherwise a deferral-only dependent change (`facts.get("deferralOnly") is True`) requires one of `DEFERRAL_RECORD_DISPOSITIONS` (`deferred`, `re_deferred`, `deferral_lifted`), otherwise an increased revision needs `changed`, otherwise `no_impact`. `changed_document_open` stays strict (`changed` only). These are distinct row classes, not substitutions for invariant/family changes or an authorization to write through an unsupported producer. [3]

The following retained registration summary is historical: its reconsideration wording must be read
with the current candidate/code-aware dispatch and link-target predicate described below, not as an
assertion that the old row-only reconsideration adapter remains in use.

Registration covers the membership and touched-record kinds as well as the prior invariant, family, route, onboarding, unexplained, planned and reconsideration kinds. Family-route conditions remain addressed by subject, and planned/reconsideration kinds retain their registered rules. It also covers the two mark kinds, `weakness_anchor` (MIK-R118 rule 7) and `changed_document` (MIK-R124 rule 5). [3]

The gate also registers the `consolidation_target` predicate (`knowledge_worklist/consolidation.py::consolidation_target_open`, KNO-R05@v3): every listed family and reached rule requires a current invariant/family history row, admitting `stands` (meaning-neutral) and `unresolved` only on listed subjects (`consolidationListed`) and refusing missing listed records with `task_doc (set_field consolidationList)`.

The earlier amended R53 rollout exception was task-scoped, not a general relaxation of these
candidate-code predicates. Its former deferred-work statement is not a current implementation
contract: family admission here continues to check own revision, guarantee disposition, examined
members, member revisions and open invariant obligations.

### Governing changes, reconsideration and removed link targets

Invariant-row diagnosis first protects the changed/deleted row that governs a leaf-owned meaning change.
If that check fails, its restatement remedy is returned before an independent missing-cover or revision
mismatch, with missing cover IDs appended when present. Only after the governing row is valid does the
predicate separately reject missing covers, revision drift and non-current surviving entries.

`reconsideration_candidate` now calls `reconsideration_gate_reason` with the item, candidate knowledge,
opened code tree and the subject-to-row map. A `CodeReadError` from that call becomes `GitReadFailed`, so
the gate handles it as an incomplete read rather than an ordinary answered item. This call-site contract
does not make a row-map lookup alone sufficient.

`link_target` does not admit a history-row answer. It consults `holds_target` for the item facts' record
and target key in K_C: while the removed target's link remains, the remedy is to remove or restate that
link through the writer. Once K_C no longer holds that target, the predicate returns no open reason.


### The weakness and changed-document predicates (MIK-R118, MIK-R124)

`weakness_anchor` answers the item raised when a task changed the file a weakness is anchored in. Its subject is the
weakness's ID, and the leaf answers it with a `record` history row about that weakness at the revision K_C holds. A
`changed` row answers — the record file differs in K_C, because the anchor moved with the code or the weakness was
closed — and a `no_impact` row answers too, saying the weakness still stands where it stood. The kind is advisory:
the gate reports an unanswered weakness and refuses nothing for it.

`changed_document` answers the item raised when a task changed a document that has a dependent record. Its subject is
the dependent's ID, and only the confirmed record answers it:

- the leaf's history file must hold a `record` row about the dependent, and the row's revision must be the revision
  K_C holds;
- the row must be `changed`. A `no_impact` row does not answer: only the record written in this task is the
  confirmation the item asks for;
- the record K_C holds must be a dependent naming the document the item names, so a row about some other record
  proves nothing about this document;
- `confirmed.task` must be this task's, and must differ from the task the item was raised against. A record still
  confirmed by the previous confirmer is that confirmer's judgment, and a third task's confirmation is not this
  task's answer;
- every `stands_on` link must still hold the value the confirmation recorded at C: a whole-file link's blob, an
  anchor link's locator resolving to the recorded bytes, or a record link at its revision in the candidate. A link
  that has moved means the confirmation describes the previous code, and the item stays open with the remedy to write
  the dependent again in this task.

A document the leaf deleted carries `facts["documentDeleted"] = True` while its candidate `DPD-*` still exists in K_C: `changed_document_open` refuses any `changed` confirmation while the record remains stored (requiring removal with `remove: true, fields: {}` and a `retired` row with `effect="retire"`). Once removed from K_C, `_removed_document_reason` accepts a `retired` row with `effect="retire"` about the removed record and refuses any other disposition or effect.

### Verdict and witness projection

`item_verdict` calls `item_open_reason` and carries its actual row ID, or `counted change` when the predicate answers without history. `_witness_row` follows covered-hunk row subjects, uncovered onboarding-trace subjects and family-route subjects. An incidental row is not credited when the same predicate also answers with `history=None`. A reason gives `open`; a `GitReadFailed` gives `undecided`, distinct from the mandatory gate run’s incomplete handling. The reviewer consumes these values and neither waives nor satisfies an item.

## Evidence

### Repo-Internal References

- Display verdicts reuse the registered gate predicate, including the history-free witness check. [7]
- The row lookup follows the kind’s actual history subject. [8]


- Row-own closed provenance and source/count currency. [1]
- Covered versus uncovered unexplained admission. [2]

- Membership/record revision and disposition predicates with registrations. [3]



- Governing changed-row violations take diagnostic precedence and retain missing-cover details. [4]

- Reconsideration delegates with candidate knowledge and code, translating CodeReadError into GitReadFailed. [5]
- Link-target items are answered by absence of the target in candidate knowledge, never by a history row. [6]

### Docs References

The earlier amended rollout rule and deferred-work scope are historical external task context, not
evidence of current scheduling or completion. These statements do not claim fresh test execution
or independent MEMORY acceptance.

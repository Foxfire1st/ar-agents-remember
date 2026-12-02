# mcp/src/agents_remember/application/review_source_inventory.py

## Governing Overview

[application route overview](overview.md)

## Purpose

The one owner of the **source half** of a review: the exact, status-bearing change inventory of a
bound tree pair, and the pane that renders it. A review is a comparison between two bound Git object
identities and, independently of that, between two knowledge datasets; this module owns the first
half only, and it owns it as **one measurement**.

Three properties are the reason the module exists rather than living inside the review adapter:

1. **The inventory is measured from the pair, not from a knowledge selection.** Nothing here reads a
   database, a claim or an invariant, so a candidate that records no subject — or whose datasets do
   not exist at all — still has its complete source change inventory. That is the packet's entry
   requirement: the task context is the entry, and knowledge availability cannot remove a source
   change from the list.
2. **Every path is an address, so the Git interface is delimiter-safe.** Git quotes and escapes a
   pathname containing a tab or a newline when it prints lines, and a reader that split those lines
   would hold a *different* string from the one the file is reached by. The observation therefore
   reads NUL-delimited records and never splits on whitespace inside a name.
3. **Status, mode and renderability are three separate facts, and a failed measurement is a state
   rather than an empty list.** An addition, a deletion, a modification, a type change, a mode-only
   change, a symlink and a submodule pointer each keep their own entry, and one whose content cannot
   be rendered says so instead of disappearing. A failed measurement publishes `unavailable` with the
   reason; a partially-carried one publishes `partial` with its entries intact — never a fabricated
   empty list labelled complete.

The pane projection lives here too, because it is the same responsibility seen from the surface:
the source pane is the inventory plus the measured attribution partition of that same inventory.
Nothing in this module selects a record, ranks a path or states what a change means.

**Why it is a module and not a function in the adapter.** The review adapter is over the repository's
file-size rail, its Scope required the touched responsibility to move out before behavior was added,
and the extraction had a second reason of its own: `application/knowledge_diff.py`'s
`git_tree_difference_probe` used to be a *second* implementation of "what did these two trees change"
(line-oriented, `--name-only`). It is now a one-line delegation to
`tree_difference_observation`, so the comparison's expansion and the review's inventory read one
observation rather than two that could disagree.

## Code Commentary

Source measurement combines raw metadata and numstat in one fixed NUL-safe Git command. Its shared diff tuple still pins prefixes, colour and external-driver behavior. Request-local tree observations retain exact tree/blob identity; they add no cross-request currentness shortcut.


### The measurement

- `tree_difference_observation(before, after, *, object_inputs=None)` delegates one combined raw/numstat observation to `_measure_tree_difference`, with request-local memoization when `memo_tree_observations` is open (keyed including `object_inputs`); optional `object_inputs` passes a scratch capture's alternate object store (`GIT_ALTERNATE_OBJECT_DIRECTORIES`) so dirty worktrees are observed read-only with zero writes to `.git/objects`.
- `_RAW_ARGS` aliases shared `TREE_DIFF_ARGS`: `diff`, `PARSED_DIFF_OPTIONS`, `--raw --numstat --no-abbrev -z --no-renames`. One command returns metadata/path and numstat records; renames remain deletion/addition and NUL delimiters preserve whole pathnames.
- `_diff_records` parses both record kinds without assuming order. Invalid raw metadata/path/object-id data refuses the observation; malformed or incomplete numstat classification retains raw entries as partial with unknown numstat-derived content; mode-derived symlink/submodule kinds remain known. Empty output is a measured empty change set. The former separate `_NUMSTAT_ARGS`, `_raw_records` and `_content_classification` implementation is retired.
- Each record becomes a `TreeChange` with a status (`added`, `deleted`, `modified`, `type_changed`, or
  `unknown` for another letter), a content kind (`submodule` and `symlink` from the mode, `binary` or
  `text` from the classification, else `unknown`), and the mode-change flag. Entries are sorted by path.
- A path with a byte that is not valid UTF-8 (`is_text_path`) is kept apart in `unrepresentable` and
  reported by its byte form (`byte_form`); the observation is then `partial`.
- A side without a tree ID, a side without a root, a failed raw call and malformed raw output each give
  `available=False` with the reason. No branch, working tree or `HEAD` is read in place of a tree.

### The inventory and the pane

- `review_inventory(before, after, probe=None, observed=None)` renders an observation as
  `ReviewSourceInventory`: state `measured` or `unavailable`, one entry per path, the `partial` flag, a
  detail sentence, the command and the two tree IDs. An observation that names paths without entries is
  listed with status and content `unknown`.
- `inventory_command` returns the text `git -C <root> diff --no-color --no-ext-diff --src-prefix=a/
  --dst-prefix=b/ --raw --numstat --no-abbrev -z --no-renames <before> <after>`, with a placeholder for a side that named no
  tree. The text is built from the same `_RAW_ARGS` tuple the measurement passes to Git,
  `PARSED_DIFF_OPTIONS` included.
- `inventory_limitations` declares `limitation:source_inventory_unavailable` or
  `limitation:source_inventory_partial`.
- `source_pane` composes the inventory, the locations of the traversed relationships
  (`source_locations`), the relationships themselves, the attribution's three path lists and six counts.
  A count that was not measured carries its reason and no value (`_stated_or_absent`).
- `attribution_limitations` declares `limitation:unknown_attribution_changed_paths` when the attribution
  was not measured or has undetermined paths, in the second case with the counted omission.

### Logic

**`tree_difference_observation` is the production `TreeDifferenceProbe`, and it answers with a
status-bearing entry per path.** It compares two sides only when each named an exact tree **and** is
resolvable in the root it named; anything else is reported as an observation this run could not make,
never as an empty change set, and the two trees are addressed by object id and never by a branch, a
working tree or `HEAD`. `_measure_tree_difference` runs the shared combined raw/numstat command once. Invalid raw data refuses the observation; invalid or incomplete numstat records retain the raw path set with `partial` and unknown numstat-derived content, while mode-derived symlink/submodule kinds remain known. `--no-renames` still renders a rename as deletion/addition rather than assigning a new path to an unrelated baseline anchor.

**`_diff_records` refuses invalid raw data rather than skipping a change.** It consumes each metadata token with its following path, validates modes and full object IDs through `_raw_record`, and parses interleaved numstat tokens by record kind. Invalid classification alone leaves the raw entries partial; empty output is measured empty. The former `_raw_records` symbol is historical, not the current parser.

**The content classification consults the mode first, then the measurement.** A gitlink (`160000`) is
a submodule pointer and a symlink (`120000`) is a link target; neither is text or binary in the sense
`--numstat` measures, so the mode decides those two and everything else is answered by the numstat
measurement. A path that measurement did not cover is `unknown` — with the reason stated on the
entry — rather than assumed to be text.

**Two honesty rules make one measured population out of two lists.** A changed path whose **name** is
not valid UTF-8 decodes to lone surrogates (`U+DC80`-`U+DCFF`), which this surface's own text fields
refuse; `is_text_path` is where that is observed and `byte_form` renders such a path as its exact
bytes in an ASCII-safe spelling (`b'src/caf\xe9-latin1.py'`). The measured changes are partitioned
into `entries`/`paths` (the text-representable ones) and `unrepresentable` (the rest, kept in full),
`partial` is set, and `detail` names the byte form. Nothing is re-encoded — a re-encoded name would
address a file this repository does not hold — and nothing is dropped, because a partial change set
must never read as a whole one.

**`review_inventory` is the review's own value for one pair, and it is honest about resolution.**
`probe` is the same injectable observation seam the comparison takes, so a case that substitutes an
observation measures one review rather than two. `observed` is the measurement to render for a caller
that has already made exactly this one: the attribution partition counts that same observation as its
denominator, and handing it in is what keeps the inventory and the partition two renderings of one
measurement rather than two measurements that have to agree. An observation that reported paths
*without* the statuses beside them is still listed — one entry per path, each stating that its status
and content were not measured — because the alternative is a measured-empty list, which is the one
thing a partial observation must never become. `listed_total` is the length of the list beside it,
and an unavailable observation lists nothing.

**The states, and what each one says.** `state="measured"` means this list is the whole change set of
the pair, including the measured empty set two identical trees produce, and a measured empty set says
so in its own words ("the two requested code trees hold identical content … which is a measured empty
change set and not an unmeasured one"). `state="unavailable"` means nothing was observed, and the
`detail` carries the reason — an unresolvable root, a tree this repository does not hold, an output
that is not the declared format. `partial=True` is the third fact and is not a weaker measurement of
the path set: every changed path is listed and one field of some entries could not be reported.

**`inventory_command` names the two requested object ids and the root they were compared in**, never a
branch, a working tree or `HEAD`, so a caller can reproduce the whole change set from the value
without reading this module — and reproducing it cannot silently become a comparison of whatever is
checked out now. A side that named no tree is stated as such rather than substituted.

**`inventory_limitations` declares the inventory's own state at the top level of a response**, which
is what `knowledge_review._limitations` calls: `limitation:source_inventory_unavailable` or
`limitation:source_inventory_partial`, plus nothing when there is no limit. A limit a reader has to
open a pane to discover is a limit the response did not state.

**`source_pane` is the inventory plus the measured partition of that same inventory, in that
order.** The inventory is the pane's first required field and is present whether or not a knowledge
comparison was made. `attribution` is the partition of those same changes — one accounting at the
changed-path granularity of which of them either bound snapshot registers a valid mapping for — and
every attribution field and count below is read from it rather than recomputed from the displayed
items. That is the correction this pane needed: the three buckets are disjoint and exhaustive over
the measured changes, so an unchanged mapped file can no longer appear in a list of changed ones,
and a path whose attribution a side's silence left undetermined is carried beside the two
conclusions instead of being folded into either. A selection filters attribution, never the source
changes in the declared comparison.

**The pane's recorded-association half is `ICR-R08@v1`'s, and this module composes it rather than
re-deriving it.** `source_pane` takes the traversed `relationships` sequence (defaulting to the empty
tuple, so the module still renders a pane for a caller that traversed nothing) and renders the
address view through the traversal module's own `source_locations`, which is exactly what this module
used to build itself: one location per recorded realization side, each carrying the identity both
sides sit under and the movement it belongs to. The three private helpers that built it here —
`_location`, `_realization_read_item` and `_change_state` — **moved out** when the relationship
vocabulary arrived; `_location` and its address helpers now live in
`application/review_relationship_display.py`, and the change state is
`application/review_recorded_relationships.py`'s `recorded_change_state`. Nothing is duplicated: the
pane composes one implementation. The source-measurement helpers now use `_diff_records`/`_raw_record` and one combined command; the former raw-only parser and separate classification helper are retired.

**The counts state their unit and their scope, or their reason.** `_remaining` gained the sixth row,
`unknown_attribution_changed_paths`, so the confirmed-unregistered zero and the undetermined count
are visible together in the list the dashboard already renders; `_outside_selection_total` renders
the outside-selection count only when a subject was selected, `_unregistered_reason` and
`_undetermined_reason` state each count's scope, and each count with no value carries its own
reason constant rather than sharing one spelling. `attribution_limitations` renders the partition's
two facts in the same spelling the comparison route uses
(`limitation:unknown_attribution_changed_paths` plus `omitted:attribution_not_determined:N`), and an
unmeasured partition declares the limitation with **no** counted omission — a count of 0 would be
the measured zero the requirement forbids.

### Conventions

`__all__` publishes the eleven names the adapter consumes: `SOURCE_INVENTORY_REFERENCE`, `attribution_limitations`, `byte_form`, `inventory_command`, `inventory_limitations`, `is_text_path`, `memo_tree_observations`, `review_inventory`, `source_pane`, `source_tree_side` and `tree_difference_observation`. The observation values remain frozen dataclasses and wire construction remains model-owned. Request-local ContextVar state memoizes available observations by repository and resolved endpoint trees; nested scopes join and scope exit resets the table. Unavailable observations are not memoized. The module writes no file; the measurement uses one combined Git diff, with endpoint resolution where memo-key construction requires it.

### Invariants And Boundaries

- **It reads Git and nothing else.** No database, no claim, no invariant and no knowledge selection
  reaches this module, which is exactly why a task with no knowledge still has a source review.
- **A pathname is bytes.** The observation is NUL-delimited, a path is carried whole, and a name that
  is not valid text is carried by its exact byte form rather than re-encoded, dropped or raised on.
- **A failed measurement is a state, never an empty list.** `unavailable` carries its reason and lists
  nothing; `measured` with zero entries is the different sentence for two trees that agree.
- **Paths and entries are one measurement.** `TreePaths.__post_init__` (in
  `memory/knowledge/tree_observation.py`, re-exported by `memory/knowledge/diff_display.py`) refuses
  a value whose `paths` are not exactly its entry paths, and refuses an `unrepresentable` path on an
  observation that is not `partial`.
- **`listed_total` is the length of the list beside it**, enforced by
  `ReviewSourceInventory`'s validator, so a count can never describe a population the response does
  not carry.
- **The advertised command is the interface the measurement used.** `inventory_command` prints
  `git diff --no-color --no-ext-diff --src-prefix=a/ --dst-prefix=b/ --raw --numstat --no-abbrev -z --no-renames <before> <after>`, and `memory/knowledge/diff_display.py`'s `TREE_DIFF_COMMAND`
  was changed to the same spelling for the same reason: the address a reader acts on must be the one
  the response preserved.
- **The pane is the inventory plus the measured partition.** This module adds no selection,
  no ranking and no meaning; every attribution field is read from the partition value rather than
  recomputed, and an unmeasured partition declares its limit with no counted omission rather than
  reporting zero.
- **Rank.** `serving` may not import `application`, so the pane the HTTP surface renders is composed
  at this tier and reached through the adapter the composition root wires.

### Todos

None recorded.

## Evidence






### Docs References

No domain documentation source is configured for this repository (`system/sources.md` carries no
`Domain Documentation` entries). The statements below are grounded in repository source only.

No configured domain documentation could be checked.

### Repo-Internal References

Every claim on this card is checkable in the shipped candidate: this module's own docstring and
functions, the `TreePaths`/`TreeChange`/`TreeDifferenceProbe` vocabulary it fills in
`memory/knowledge/diff_display.py`, the review models it builds, the adapter that calls it, and the
cases that measure it against real repositories. Three details a reader should carry: the observation
is **one** implementation now, shared with the comparison's expansion through
`knowledge_diff.git_tree_difference_probe`; raw metadata and numstat classification are asked in one combined NUL-safe measurement. A non-UTF-8 name remains a partial result with exact byte-form custody rather than losing the source inventory.

- The selected source location, now rendered by the recorded relationship's own display owner from the movement side (this module no longer builds it): the recorded role kept `None` rather than guessed, the comparison's own change state carried, and the counterpart address named only when the other side records exactly one. [56]
- The comparison's own statement about one claim's source observation, carried verbatim by the recorded-relationship owner (the moved `_change_state`), and the union-item payload the recorded side is read from. [57]
- **The comparison's own expansion, which had been the second implementation of this question and is now a delegation to this module's observation.** [59]
- The independent, byte-safe Git observation both review suites compare against, deliberately a different Git question and deliberately read through the production runner. [62]





### Cross-Repo References

No cross-repository behavior is implemented in this file. It reads one repository's Git objects through
the shipped runner and carries no identity that ranges beyond the repository namespace the request
names.

No meaningful cross-repo references found.


- The current comparison viewer renders named changed-file rows and explicit byte-form cannot-open rows in All changes; the backend inventory supplies wire data, not this UI. [66]


- Comparison list/diff requests use the held comparison number; changed-file controls open only eligible listed files, while byte-form paths remain displayed cannot-open facts.

- Comparison list/diff requests use the held comparison number; changed-file controls open only eligible listed files, while byte-form paths remain displayed cannot-open facts. [68]
- Comparison list/diff requests use the held comparison number; changed-file controls open only eligible listed files, while byte-form paths remain displayed cannot-open facts. [69]

- The module docstring: measured from the pair, delimiter-safe, three separate facts, failure as a state. [27]




- A path that cannot be carried as text. [30]
- The content kind of one record. [33]
- The command text of an inventory. [34]
- The inventory value for one pair. [35]
- The pane: inventory, locations, relationships, attribution lists and counts. [36]
- A count is a value or a reason, never both. [37]






- The review body is identical under a hostile Git configuration. [39]
- The published surface: the one reference constant, the probe, the inventory, the pane projection and the three limit helpers. [41]


- The status vocabulary that names Git's letters and states `unknown` for a letter outside it, and the two modes that decide a path's kind before any byte is read. [43]
- The stated reasons an inventory carries: an uncomparable pair, an output that is not the declared format, a tree without its root, an unclassified content, an unstated status and an unrepresentable name. [44]
- The observation's own record: Git's two modes, the change letter, the raw path, and the two properties the mode answers (submodule, symlink) plus the one that separates "the bytes moved" from "only the permission word moved". [45]
- **One bound endpoint as the observation's own side: an object id and the root it resolves in, travelling together or not at all.** [46]
- **The declared limits: unavailable, partial, or neither — stated at the top level of the response because a limit a reader has to open a pane to find was not stated.** [47]
- **The non-UTF-8 boundary: the predicate that observes a surrogate-escaped byte and the exact byte form that carries the name instead of re-encoding it.** [49]
- **The kind of one entry, decided by mode first and measurement second, and the reason an `unknown` is unknown.** [50]
- **The command that reproduces the inventory, naming the two requested objects and never a branch, a working tree or `HEAD`.** [51]
- **The review's own inventory value: the injectable probe seam, the already-made observation a caller hands in, the paths-without-statuses rendering, the measured/unavailable state, the count that is the list's own length, and the unrepresentable remainder.** [52]
- The sentence a measured inventory publishes about itself, including the one that separates a measured empty set from an unmeasured one. [53]
- **Pane 2: the inventory first and unconditionally, then the measured partition it is read from, the address view the recorded-relationship traversal renders, the relationships themselves, the six remaining counts, expansion and the three bucket lists.** [54]
- **The scope of each count and the two partition facts in the comparison route's spelling.** [55]

- The adapter's composition: the observation made once and handed to both renderings, before any dataset is opened and before the selector branch, and its limits declared at the top level. [60]

- **The cases that measure this module against real repositories: population and per-path status against an independent Git observation, the tab/newline name, one entry per renderability kind, unavailable versus measured-empty with its control, the paths-only partial rendering, and the non-UTF-8 byte form.** [61]


- **The cases that measure the inventory through the real composition and the real route: no knowledge at all, an unusual name carried by the shipped capture, non-text and mode-changed paths, and a non-UTF-8 name that leaves the review openable and partial.** Anchor: `test_a_task_context_review_lists_the_complete_source_inventory_with_no_knowledge_at_all` [63]


- Retired at the fifth freeze d59c3493: dashboard/src/panels/changeset/ChangeSetViewer.tsx:253-294 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit c861abfeff33c9ef8f1ca066604c8f971b613361. Retired means the anchor no longer stands, not that the cited subject was deleted.

- The module declares pair-bound measurement, delimiter-safe addresses, separate status/mode/renderability, and explicit failed-measurement states; its source pane combines the inventory with attribution. [40]
- **The wire value this module builds, with the count checked against the list and the unrepresentable rule enforced at construction.** Anchor: `ReviewSourceInventory` [58]

- The current shared tuple combines raw metadata and numstat in one NUL-safe command, with parsed-diff options, --no-abbrev and no renames. [28]
- One combined Git observation, unavailable/partial answers, and available-only request-local memoization. [29]
- Historical _raw_records reference retained; the current mixed raw/numstat parser is _diff_records and validates metadata through _raw_record. [31]
- Historical separate _content_classification reference retained; classification is now parsed with raw records inside _diff_records. [32]
- The retained parsed-diff test checks PARSED_DIFF_OPTIONS in the current combined _RAW_ARGS and prefix/colour/driver options in code.BLOB_DIFF_ARGS. The former separate raw/numstat tuple account is historical. [38]
- One combined raw/numstat Git question with --no-abbrev, --no-renames and -z. [42]
- **The measurement itself: the two object ids, the delimiter-safe read, the content classification, the partition into carried and uncarried changes, and the unavailable answers that are never empty change sets.** [48]

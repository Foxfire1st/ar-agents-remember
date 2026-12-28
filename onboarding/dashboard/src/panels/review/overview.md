# dashboard/src/panels/review/ — Intent Review

## Governing Overview

[Panels overview](../overview.md)

A retained explanation can show the saved revision’s advisory inventory beside its interaction coverage. The frame can also give the storage-limit omission as a plain reason. Both follow the addressed revision.

## What This Area Is

The intent reviewer reads one leaf comparison as a page of changed intent and recorded source locations. Its navigation tree and reading column share one ordered change-set model. A named target selects its subject; an unnamed opening stays unselected. The page presents recorded facts and judgments without authoring knowledge or granting lifecycle approval.

What governs the look is the memory layer's design text, not this card: [`system/DESIGN.md`](../../../../../system/DESIGN.md) for this page's colour roles, measures, density, states and control patterns, and [`system/TREATMENT.md`](../../../../../system/TREATMENT.md) with [`system/TECHNIQUES.md`](../../../../../system/TECHNIQUES.md) for the explanation pages its Explanation tab shows. The process — the reference first, then look and operate in a browser — is [`system/design-guidelines.md`](../../../../../system/design-guidelines.md); the values are `dashboard/src/styles/tokens.css` mirrored in `dashboard/panda.config.ts`.

## Hot Path Summary

Start at ReviewSurface for the question-bound read cycle, retained comparison frame and cache. reading/useReviewPage composes the shared model, selection, walk and scroll owners. changeSetOrder builds the pure model; tree/ReviewTree renders its compact navigation and reading/ReadingColumn renders its content. The shell supplies the leaf’s retained explainer column outside this route, defaulting to its placeholder while no seat exists. A landed leaf's review opens the comparison its enclosure records as delivered; the page keeps that default apart from the highest recorded number and states once when the comparison on screen is not that pair. The Explanation tab can show a pending browser notice in its first line. A retained revision can show a last-render failure above the page. When the body chooses the “No explanation yet” block, the block shows the last-render failure if present. A build, request form or unreadable state can use the body instead. The empty block offers an end-to-end explanation and describes optional grades.

## Construction And Ownership

The opening reads summary, review context, outline/catalogue, leaf-wide trees, the shown subjects' cards and the lane. The shown invariant population controls card-read chunks. A requested older comparison carries its number through the relevant readers and is read-only. An unavailable measurement remains unavailable rather than becoming zero.

The record the page reads is state the surface can leave. A target may ask for the leaf's recorded comparison, and the delivered action clears that frame so the page returns to its own default. The comparison menu lists every recorded number, carries the delivered pair as its own row and marks which number holds it, while the mismatch line and the delivered identities sit in the page's existing note and technical-details parts. Following the delivered link changes the comparison through the page's own selection and starts no model and no role.

One sort orders both consumers. Changed retains real changes and selected or walked context; All exposes the catalogue. The tree-only filter matches family and subject identity/title/effect and location path/symbol/role. A multi-family invariant draws its locations at its first displayed occurrence. Entries sharing a recorded region draw one card and traversal stop while retaining distinct identities and entry-based counts.

The tree holds one-line family, subject, changed-location and counted group rows, then the pinned Worklist and Code without invariant navigation. The reading column holds full statements, server-computed formal proof evidence (`GuaranteeEvidence.tsx` mounted in `FamilyGuarantees.tsx`, `SubjectReview.tsx`, `FamilyReviewCenter.tsx`, and `ReviewWorkspace.tsx`, rendered strictly distinct from `PRF-*` test proofs with non-verified states, partial/unknown scope, uncovered clauses, and disputed assumptions outside disclosures, at most one grouped `identifiers` disclosure, fit layout with zero nested scroll boxes, and clickable `knowledge/formal-sources/**` links opening the memory comparison pane), recorded steps, changed cards, the two closed unchanged/not-comparable location groups and the inline code-without-invariant lane. Group rows reveal their reading-column group; they expand no code inside the tree. Raw identifiers, origins and comparison records belong in the closed Technical details fold after the content.

A family or invariant tree row shows its supplied candidate revision state alongside the reason. The state tag's title and the row's accessible name include the supplied writer's role and model. The reading column shows state and writer in subject and family headings and beside invariant location counts. Equal family revision IDs can carry different states in the two snapshots, so a same-revision guarantee block keeps and labels both sides.

Code cards use one remembered Changes only/Full context choice. Their layout follows the measured reading content width: split at 1080 pixels and unified below. Full context is the recorded range; whole files open through the comparison viewer. The wording-diff layout control has its own retained owner.

blockIdentity supplies comparison-bound entry and hunk identities for selection, traversal, URL restoration and tray references. changeTraversal visits drawn changed blocks followed by lane hunks. Selection landing, tree-row reveal and settled reader-position retention have separate owners; their source mechanisms do not constitute new browser measurements.

The Review | Explanation switch stays in the top line. Each shown or compared saved revision carries its own binding, time, isolated frame and trusted stale list, and a claim return selects its resolved Review block with the walked tree retained. Published categories and grades feed the one change-set model: a category’s declared scale orders drawn changed blocks with Priority ties and an Ungraded (n) group, while chips retain presenter-inference labels, reasons and stale marks. Before work exists, the planned page uses the product’s planned · no changes line under a truth line saying nothing is built yet, an intended notice, deterministic-only effect orders and packet bodies rendered as Markdown by the dashboard’s existing renderer; the chip says planned and the page carries no review refusal. A matching live no-work move renews deterministic reads; work-bearing moves present the watcher’s notice and explicit Update instead of waking an explainer.

## Invariants And Boundaries

The tree's height and contained scroller come from CSS. Hidden sidebars stay mounted and release their width; the shared SidebarToggle remains reachable. After the opening reads settle, an in-view lane file reads its classification and text without a gesture. Deferred file work remains limited to eight concurrent file tasks; card-mark work also waits for engagement. Pending reads retain page blocks and named failures occupy their requested slot. Catalogue completion chooses no subject, and no page or chat-column open starts an agent.

Server readers own immutable comparison operands, currentness, recorded effects, refusals and continuation cursors. Family context never substitutes for a selected subject's exact revision. The Explanation tab replaces the reading body with the retained generated page and its trusted surrounding controls; switching back restores the deterministic Review body, while the tree and shared chat keep their separate owners.

## Evidence

- Mounted fixture assertions distinguish no-gesture lane reads from engagement-gated card marks; these are source assertions with stubbed visibility and transport.

- A landed leaf's review opens the comparison its enclosure records as delivered, and the page keeps that default apart from the highest recorded number. 

- The mismatch line and the delivered identities reuse the page's existing note and technical-details parts.

- Retired at the fifth freeze d59c3493: dashboard/src/panels/review/reading/ReviewPage.opening.test.tsx:90-144 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 10e466b17feee2530c06b2670fef496c6c9e755f; dashboard/src/panels/review/reading/useChangeSet.ts::useChangeSet - the bytes it recorded now occur 3 times in the file, so no single home can be named and it is not given to the likelier one. Retired means the anchor no longer stands, not that the cited subject was deleted.

## Retirements

- Retired at the fifth freeze d59c3493: dashboard/src/panels/review/reading/TechnicalDetails.tsx:194-208 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 10e466b17feee2530c06b2670fef496c6c9e755f. Retired means the anchor no longer stands, not that the cited subject was deleted.

- One ordered model for both page consumers and view/filter boundaries [1]

- One tree scroller with retained navigation and pinned lane [2]

- Shared reading content, notes, lane and provenance composition [3]

- Explicit target selection without catalogue-driven selection [4]

- Opening completion opens the in-view lane path independently of engagement. [5]

- The shared file gate distinguishes opened and engaged state and admits at most eight file tasks. [6]

- A visible text lane file holds one gate slot for classification and text together. [7]

Retired at the fifth freeze d59c3493: dashboard/src/panels/review/reading/TechnicalDetails.tsx:194-208 - the region it cited is not in the file at the candidate and no re-point was possible; it was removed in commit 10e466b17feee2530c06b2670fef496c6c9e755f. Retired means the anchor no longer stands, not that the cited subject was deleted [10]

- The Review \| Explanation switch stays in the top line. Each shown or compared saved revision carries its own binding, time, isolated frame and trusted stale list, and a claim return selects its resolved Review block with the walked tree retained. Published categories and grades feed the one change-set model: a category’s declared scale orders drawn changed blocks with Priority ties and an Ungraded (n) group, while chips retain presenter-inference labels, reasons and stale marks. Before work exists, the planned page uses the product’s planned · no changes line, an intended notice and deterministic-only effect orders with inert packet bodies. A matching live no-work move renews deterministic reads; work-bearing moves present the watcher’s notice and explicit Update instead of waking an explainer. [11]

- The header shows a pending browser notice or a last-render failure for a retained revision. The “No explanation yet” block shows a last-render failure when present. [12]
- The tree’s single trailing cell may include a state tag with writer role and model in its title. [15]
- Review member rows show supplied state and writer next to their location counts. [16]
- Same-revision and equal-wording family guarantee blocks label both snapshot states. [17]

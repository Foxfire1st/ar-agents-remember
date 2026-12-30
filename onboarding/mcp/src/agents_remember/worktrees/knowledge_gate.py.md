# mcp/src/agents_remember/worktrees/knowledge_gate.py

## Governing Overview

[worktrees route overview](overview.md)

## Purpose

**The mandatory invariant gate at the worktree layer's routes (MIK-R09).** Every route that commits or lands memory asks the gate before it moves anything. The gate ranks above this layer and is reached through `services.KnowledgeGatePort`; this module decides whether it applies, with marker probes that read no knowledge, refuses a converted route whose port is unbound, and owns the closeout's own write: the memory commit that publishes a leaf sets `closed: true` in its history file. It also keeps a direct landing's closing across calls in per-generation receipts until that generation is decided, resolves a master's standing document base (`master_document_base`), and answers the landing routes' stale-document field (`landing_document_answer`).

## Code Commentary

**A contract that carries the removed mode is never "nothing to judge".** `leaf_cutover_refusal`, `leaf_gate_refusal`, and `direct_gate_verdict` each refuse a disabled contract with the opt-out refusal first, before any probe. An external contract with no converted side meets the unconditional legacy-format refusal; absence of converted memory elsewhere is not a gate exemption. A disabled contract remains refused by its distinct mode boundary before the marker probe.

**Applicability (rule 6).** `converted_memory(repository, *treeishes)` is true when any named side holds `knowledge/layout.json`; a side Git cannot read raises `GateProbeError`, never "unconverted". The cutover lock refuses every unconverted operational input, naming crossing sync or the first-conversion procedure as applicable. **No bypass (rule 5).** `GATE_UNBOUND`: a converted route with no bound `knowledge_gate` is refused. No function takes a flag that skips the gate.

`parent_memory_tip(contract)` is the tip of `memory_source_branch`, the validator's base for a leaf. `leaf_gate_refusal` is the strict closeout validator's gate: probe, port, then the tip, then `port.leaf_refusal`. `leaf_pre_review_gate_refusal` mirrors the same disabled/cutover/port checks and delegates to `port.pre_review_leaf_refusal` when available (falling back to `leaf_gate_refusal`) so pre-review Curator coherence checks defer missing Reviewer `formalReplay` to closeout and landing. `direct_gate_verdict` probes the candidate tree and `HEAD`, then forwards optional `leaf_id` to `port.direct_verdict`. Landing callers can suppress worklist persistence without suppressing judgment. `landing_gate_verdict(request)` probes the landed memory commit and its bases, runs `memory_commit_refusal` (validator) first, and returns a `LandingGateOutcome(hard_refusal, verdict)` keeping cutover, probe, unbound-port, and validator refusals in `hard_refusal` strictly separate from the typed `LandingGateVerdict` (so validator failures can never enter the post-landing debt path). `landing_gate_refusal(request)` delegates to `landing_gate_verdict(request).combined_refusal(request.memory_commit)`, formatting non-empty verdict findings through `landing_debt.format.format_landing_refusal`.

`master_document_base(contract, *, code_commit, memory_commit)` resolves a master's standing document base by walking `contract.sync_log` newest to oldest: a `repository-default` entry supplies `(codeSourceCommit, memorySourceCommit or memoryBaseTo)` (falling back to `memoryBaseTo` when memory sync was skipped), and any other entry supplies `(codeBaseTo, memoryBaseTo)`. It checks ancestry with `require_ancestor` (surfacing unreadable synced commits as explicit errors instead of returning false) and returns the first pair whose code and memory commits are both ancestors of the judged `(code_commit, memory_commit)` pair, falling back to `original_base_pair(contract)` when no synced pair qualifies.

`landing_document_answer(contract, code_commit=…, memory_commit=…, master_end=False)` builds the stale-document field a landing answer carries (MIK-R124 rule 4): it returns `None` on an unconverted line, answers `{"state": "uncomputable", "detail": ...}` on a `GateProbeError` or unreadable `master_document_base` ancestry error (`RuntimeError` / `subprocess.SubprocessError`), and otherwise calls `document_staleness(..., full=master_end).answer(name_already_stale=master_end)`. When `master_end=True`, it also passes `series_contract` (when present) and `document_base=master_document_base(contract, code_commit=code_commit, memory_commit=memory_commit)` so every document is examined against the standing base with own-leaf attribution, parent-line repair checks, and per-kind answer sections.

`close_owner_history` closes the owner's latest history file, creating one for an owner without history. The same update can add the review fact already qualified by the closeout caller. An already closed file remains byte-identical. It returns a `HistoryClosing` whose `restore()` returns whether it restored owned bytes, preserving a concurrent edit instead of overwriting it. A direct landing's closing outlives the call in per-generation receipts (`keep_direct_closing` / `forget_direct_closing` / `settle_direct_closing`); a restore happens only while the file's bytes still equal the closed bytes, so a later edit is never overwritten. A probe Git cannot answer is never unconverted memory.

## Evidence

- Disabled contract refused before the cutover probe [19]



- Disabled contract refused before the validator gate [21]



- Disabled contract refused before the direct verdict [22]

- Conversion probe reads one marker, nothing else [23]

- The owner history closing adds an eligible review fact only in the same write that closes the file. [25]

- `master_document_base` walks `contract.sync_log` newest to oldest using `require_ancestor` (surfacing unreadable synced commits) for the latest synced pair contained in the judged pair, falling back to `original_base_pair`. [26]
- `landing_document_answer` catches `GateProbeError` and unreadable `master_document_base` ancestry errors as `uncomputable` and otherwise passes `series_contract` and `document_base` when `master_end=True`. [27]

- Provides leaf_pre_review_gate_refusal delegating to port.pre_review_leaf_refusal for pre-review Curator checks while keeping leaf_gate_refusal strict. [28]

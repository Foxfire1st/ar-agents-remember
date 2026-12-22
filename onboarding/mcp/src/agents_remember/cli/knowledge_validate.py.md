# mcp/src/agents_remember/cli/knowledge_validate.py

## Governing Overview

[mcp/overview.md](../../../overview.md)

## Current source account — Standalone validator input and observation contract

The help table includes `R198.1-reference-anchor`: code/test anchors must name the paired blob and resolve there to recorded content. This rule refuses publication and full quality, with writer and sync-merge reporting dispositions. The `R22.3-sidecar-without-markdown` row names references without their Markdown card, matching the validator's entries-only exception. The table describes eleven decided rules and six writer-reported refusing rules; arguments and exit behavior remain as described below.

The standalone command accepts optional --coordination-root for requirement endpoint observations. It judges every authored record as new without --base and exposes that fact in text/JSON notes. A working code checkout is read through code_tree_from_working_directory, while --code-commit uses the named Git tree. Endpoint observations never themselves refuse; validator refusal still decides exit1, unreadable inputs exit2, and passing or out-of-scope inputs exit0. No command execution is claimed here.

This source-bound correction covers the described L54 seams only. Unrelated inherited prose and references below are preserved, not recertified; no installed behavior, test execution, permission, landing or MEMORY acceptance is inferred.

## Current evidence

- Optional root and baseless notes are explicit CLI output, not validator task-plane mutation. [7]
- The code working-directory reader, validation and optional endpoint observation are composed before the exit decision. [8]

- The argument parser keeps RawDescriptionHelpFormatter so the rule table's line breaks survive, and its epilog names each decided rule with the route that refuses it, adding R198.1-reference-anchor. [1]
- Printing the report or its JSON. [2]
- Inputs, the out-of-scope answer and the exit statuses. [3]

- Current source assertions distinguish the fixture pass with `--base` (carried legacy report) from the baseless malformed-marker JSON refusal (both marker and legacy debt refuse); no command was run for this account. [5]

- Current source delta inspected statically: Add the preserved help-table policy and correct the stale blanket fixture-pass caption while retaining arguments, read-only/no-skip behavior and exit codes. [6]

## Current Guidance

- **`agents-remember knowledge-validate MEMORY_ROOT --code CODE_ROOT [--code-commit REV] [--base REV ...] [--json]`:** Standalone read-only curator invocation of `validate_tree` over the memory working tree's `knowledge/` and `onboarding/` files against the paired code working tree (or `--code-commit`) and optional `--base` memory commits.
- **`add_arguments` / `run`:** Uses `RawDescriptionHelpFormatter` to preserve the decided-rule table (including `R198.1-reference-anchor`), reads candidate/base/code trees (exit `2` on unreadable inputs), exits `0` when unconverted/out-of-scope or passing, and exits `1` when any registered rule refuses. Every registered rule runs (no skip flag and no `conversion` mode). Supplying `--base` compares carried legacy debt against base rather than treating it as new.

- Registered in `cli/__main__.py` via the declarative `add_arguments` + `set_defaults(func=run)` pair. [4]


## Historical Account

<details>
<summary>Inherited source-epoch account (non-operative predecessor narrative)</summary>

> The following complete predecessor retains earlier observations and provenance (including the pre-MIK-R37 unconverted-worktree observation and earlier fixture-pass captions); current operational guidance lives in the sections above.
>
> - Design authority: coordination-root note `Doc14` (`notes/ar-intent-reviewer-and-beyond/Doc14-text-canonical-knowledge-layout.md`) and requirement packet `MIK-R22@v1` of task `260928_maintained-invariant-knowledge` (outside the code and memory repositories, named as prose).
> - Historical pre-MIK-R37 observation: the then-unconverted real memory worktree was out of scope; this read-only command's out-of-scope result is not a current legacy mutation/landing permission.

</details>

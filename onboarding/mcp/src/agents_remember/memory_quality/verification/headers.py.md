# mcp/src/agents_remember/memory_quality/verification/headers.py

## Governing Overview

[memory_quality/overview.md](../overview.md)

## Purpose

Scans emitted `.bendtt` declaration headers with a single line-header regex (zero custom Bend2 or Lean AST parsers) and provides Bend2's injective `bendtt_name` / `decode_bendtt_name` identifier mapping.

## Code Commentary

- `scan_emitted_headers()` normalizes `\r\n` and `\r` to `\n` and splits strictly on `"\n"` (never `str.splitlines()`, which splits Unicode line separators such as U+2028).
- Skips empty, indented (`" "`, `"\t"`), and `#` comment lines; matches remaining unindented lines against the single permitted regex `_EMITTED_HEADER_RE` (`^(opaque\s+)?([^\s:]+)\s*:\s*(.+?)\s*=\s*$`).
- Fails closed with `VerificationError` on malformed unindented headers (`malformed_emitted_header`), any `opaque ` stub (`opaque_declaration_rejected`), duplicate emitted or decoded names (`duplicate_emitted_declaration`), or zero declarations (`empty_emitted_declarations`).
- Computes each `CheckedDeclaration(name, emittedName, declarationDigest)` using `decode_bendtt_name()` and `models/knowledge_files/formal.py::formal_declaration_digest` so proof-body edits preserve signature identity while signature edits change `declarationDigest`.
- `bendtt_name()` matches upstream Bend2 `safe.ts::name_tt` (`_` -> `__`, ASCII letters/subsequent digits/`.` verbatim, other codepoints -> `_<hex>_`), and `decode_bendtt_name()` inverts it.

## Relationships

- Called by `memory_quality/verification/runner.py::_run_bend_emit_step`.
- Reuses `CheckedDeclaration` and `formal_declaration_digest` from `models/knowledge_files/formal.py`.

## Evidence

- Encodes Bend2 declaration names injectively into BendTT emitted identifiers matching safe.ts::name_tt. [1]
- Inverts bendtt_name encodings back to Bend2 declaration names. [2]
- Scans emitted .bendtt headers with one regex and strict LF split, refusing opaque stubs, duplicate names, malformed headers, and empty output while computing declarationDigest. [3]

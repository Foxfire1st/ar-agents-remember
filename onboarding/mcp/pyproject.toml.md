# mcp/pyproject.toml

## Governing Overview

[overview.md](overview.md)

## Purpose

`mcp/pyproject.toml` defines the installable MCP package metadata, PyPI README
metadata, package version, license and project links, runtime dependency boundary, optional development
dependencies, console scripts, and setuptools package discovery root.

The project declares the PEP 639 licence expression `LicenseRef-MITNC-1.0` with
`license-files = ["LICENSE"]`. The pattern is relative to `mcp/`, so the wheel and the sdist carry
`mcp/LICENSE`, the byte-identical package copy of the root `LICENSE`. The project also declares
Homepage, Documentation, Repository and Issues links through `[project.urls]`.

## Current source account

Package data explicitly includes cli/*.mjs in addition to package_data assets, so the installed wheel carries the native JavaScript bridge next to its Python caller. Development sandbox tooling under scripts remains outside this package.

The editable distribution in the uv lock carries the package version declared here. The runtime reads the installed distribution metadata and uses the same version when running from a source checkout without an install.

## Code Commentary

### Logic

The package builds with `setuptools`, publishes as `agents-remember-mcp`, uses
`mcp/README.md` as its package README, and supports exactly the Python 3.14 minor line
(`>=3.14,<3.15`).
Runtime dependencies include `httpx` (`>=0.29,<0.30`, backing the curated pipeline's single local-AI plugin in a plain server install), `mcp` (`>=2.3.0,<3`), `pydantic`, `tiktoken`, `fastapi` (built-in
`fastapi.sse`), `uvicorn`, and `websockets` (`>=17,<18`): Pydantic owns public response validation,
tiktoken backs response token accounting, and FastAPI/uvicorn serve the local dashboard. `watchfiles` (`>=1.1,<2`) is the native filesystem watcher behind the dashboard's
change-driven projection pacing (`serving/change_watcher.py`); the serving layer degrades
loudly to interval-driven full refreshes when it is missing, so the dependency is core for
adaptive behaviour, not for the daemon to run at all. The webstack is a **core** dependency (not an optional
extra) so `agents-remember dashboard` works on a plain install. Development-only
quality tools live under the `dev` optional dependency group: Coverage.py, pytest, pytest-cov, pytest-xdist, Pyrefly (`>=1.5.0,<2`), Radon, and Ruff.
Ruff declares the range `>=0.17.6,<0.18`, so a worktree and a package-dev
environment resolve the same minor line from the lock and a patch release inside it needs no
declaration change.
The xdist range is deliberately bounded to major version 3 because root pytest `addopts` owns
`-n=4`; the dependency supplies that executor while the root configuration governs raw and
wrapped pytest uniformly.

Two console scripts are declared: the umbrella `agents-remember`
(`agents_remember.cli.__main__:main`, the front door for subcommands such as
`dashboard`) and `agents-remember-mcp`
(`agents_remember.mcp.__main__:main`, the MCP server). setuptools discovers import
packages from `mcp/src`. The `[tool.setuptools.package-data]` block ships package-owned
runtime assets — `package_data/**/*` plus `package_data/benchmarks/.gitignore` — so
`runtime_install` can reconcile the runtime docs and system/benchmark assets into a coordinator
from a pip/uvx install with no source checkout. Skills remain served from the package
rather than being copied into the coordinator. Dotfiles need their
own explicit entry; `**/*` does not match them. The separate `cli/*.mjs` declaration
also carries the native JavaScript bridge beside its Python caller; it is not runtime scaffold
content under `package_data`, and development sandbox tooling under `scripts` stays outside the wheel.

### Classifiers Declare The Supported Floor And Platforms

`classifiers` is not decoration here — it is a place a consumer can read the supported
interpreter line and the supported platforms without cloning. It lists Python 3.14 only
(matching `requires-python = ">=3.14,<3.15"`) and the two operating-system classifiers
`POSIX :: Linux` and `MacOS`. Windows is supported **through WSL**, which presents as Linux to the
interpreter and therefore deliberately carries no separate classifier — the absence is a decision,
not an omission, and the inline comment in the file records it. The list has no licence classifier:
the `license` expression is the package's licence declaration, and the clean-checkout public-docs
test fails on a `License :: OSI Approved` classifier.

The language line agrees with `requires-python` here. The repository-root `[tool.ruff]
target-version` stays `py313` as an explicitly reasoned **non-runtime syntax-rewrite policy**
(one comment line states the reason), while Pyrefly targets 3.14 and the managed
development runtime, Dagger graph, GitHub packaging workflow, and GitHub deterministic quality
workflow all use uv-managed Python 3.14 (per `scripts/python-runtime-contract.env`, with no exact patch pin). Acceptance remains lifecycle-owned; Dagger executes the acceptance profiles, while the
GitHub jobs prove deterministic lint/package behavior under the same runtime line and are not
a per-minor interpreter matrix.

### The Dashboard Bundle Is Packaged But Not Committed

`package_data/**/*` is **recursive** (setuptools globs package data with `recursive=True`), so
whatever is present under `package_data` at build time ships. That deliberately includes the
cockpit bundle at `package_data/dashboard/` and its `package_data/dashboard.fingerprint` sidecar,
neither of which is in version control.

The consequences a packager must know:

- **The release job owns the build.** `publish-mcp-to-pypi.yml` runs `npm run build` and then
  `scripts/sync-dashboard.py` **before** `python -m build`, because package data is read from the
  source tree at build time. It then asserts both the wheel and the sdist contain
  `agents_remember/package_data/dashboard/index.html` and
  `agents_remember/package_data/dashboard.fingerprint`, so "the release quietly shipped no
  dashboard" is a build failure rather than a support ticket.
- **Building from a checkout with no bundle still succeeds.** The glob simply matches nothing.
  Packaging does not fail; the installed server reports the absence itself (`serving/static.py`
  answers 503 naming the build command), which is why no packaging-time guard is needed here.
- **Nothing in this file needs to change when the frontend changes.** The declaration is a glob
  over a directory, not a manifest of assets.

The package `version` tracks the release line, and this declaration is its authority: the
lock's editable entry and the source-checkout fallback copy it, and the Evidence section below
records the value they currently share. It is the same string `server_info` reports, and it
stays aligned with `agents_remember.mcp.SERVER_VERSION` (see invariant below).

### Parser Runtime Pin And External Grammar Catalog

Core dependencies declare only the `tree-sitter` runtime at the 0.27 line (`>=0.27,<0.28`, with the lock resolving 0.27.0); no `tree-sitter-*` language grammar wheel is declared in `mcp/pyproject.toml` or `mcp/uv.lock`. All language grammar wheels (and `tree-sitter-language-pack` wheels) are pinned with per-platform URLs and SHA-256 digests in `mcp/src/agents_remember/package_data/citations/language_catalog.lock.json` and installed lazily on demand into the external language cache (`AR_LANGUAGE_CACHE` or `${XDG_STATE_HOME:-~/.local/state}/agents-remember/grammars`) without mutating the MCP venv.

### The SQLite Binding Is A Binary Wheel With A Build-Time Capability

`apsw` declares the range `>=3.53.4.0,<4`: the repository's binary-wheel SQLite binding for the
derived knowledge index, admitted across the project's 3.x line while the lock resolves one release.
Three facts justify that declaration:

1. **Why APSW at all.** The index is built and queried through APSW (index build, query and projection
   modules); this surface does not use the standard library's `sqlite3` binding.
2. **Why the constraint stops at the 3.x boundary.** The index's schema relies on build-time SQLite
   features (STRICT tables, deferrable foreign keys, `RAISE(ABORT)` triggers, recursive CTEs), so the capability belongs to each resolved wheel rather than to the APSW project version line. The range admits
   later 3.x releases, every resolved wheel has to be proven on each supported platform, and a move
   to the next major line stays a deliberate declaration change.
3. **What was actually proven, and what was not.** The leaf's spike installed the resolved release from a prebuilt
   `cp313` manylinux x86_64 wheel (no compiler, no source build, no fallback) and exercised one-row
   changeset attach/diff/apply, an aborting conflict, a consistent WAL-inclusive backup and the leaf's DDL; the
   lock now resolves the range to `cp314` wheels after the Python 3.14 move. macOS
   wheels exist in the lock (x86_64 and arm64) but **no macOS host executed the spike**, so the macOS
   classifier's support claim remains an unresolved acceptance item for the owning seat — it is disclosed rather
   than narrowed silently.

The constraint is recorded in two places that must agree: the dependency line here and the editable
distribution's `requires-dist` specifier in `mcp/uv.lock`; the lock's single resolved `apsw` package
entry stays exact. The in-file comment above the entry is the durable record of the reason, so a
later reader does not have to reconstruct it from a report.

### Invariants And Boundaries

- Runtime package dependencies should stay separate from source-development
  quality dependencies; Pydantic and tiktoken are runtime dependencies because
  modeled responses and token metadata are part of normal tool output,
  FastAPI/uvicorn are runtime dependencies because the dashboard ships in the
  package and must run on a plain install, and `httpx` (`>=0.29,<0.30`) is a
  runtime dependency because the curated pipeline's single local-AI plugin runs
  on a plain server installation without the `dev` extra.
- Release version bumps should keep this project version aligned with
  `agents_remember.mcp.SERVER_VERSION` so installed server payloads report the
  same version that PyPI installs.
- Pyrefly, CRAP-Calculator, and the source quality wrapper rely on the `dev`
  optional dependency group, not the base MCP runtime dependency set.
- The package discovery root is `src`; package modules should remain under
  `mcp/src/agents_remember/`.
- The installable runtime scaffold is shipped as `package-data` under
  `agents_remember/package_data/`; assets `runtime_install` reconciles into a
  coordinator must live inside that tree to be packaged by a pip/uvx install.
- `package_data/dashboard/` and `package_data/dashboard.fingerprint` are **generated at release
  time and git-ignored**. Do not commit them, do not add them to this file as explicit entries, and
  do not make packaging fail when they are absent — a source build without Node is a supported
  state whose documented remedy is `npm --prefix dashboard ci && npm --prefix dashboard run build && python3 scripts/sync-dashboard.py`.
- The wheel and the sdist must both carry the bundle. The release workflow, not this file, is where
  that is enforced.
- The supported minor line is stated by `requires-python` and the Python classifier here; the
  repository-root `[tool.ruff] target-version` is an explicitly reasoned non-runtime
  syntax-rewrite policy (`py313`) and is not a second runtime declaration. Raising or lowering
  the runtime declarations without the policy comment is a defect; the Dagger acceptance image is
  separate execution provenance, not a substitute for the exact runtime contract.
- The absence of a Windows classifier is deliberate (Windows is supported through WSL). Do not add
  one to "fix" the list.

## Evidence

### Repo-Internal References

- The quality plan composes the selected development tools; coverage and production CRAP remain diagnostic. [1]

- Public response contracts depend on Pydantic and token accounting depends on tiktoken. [3]

- The declared `mcp` dependency requires `>=2.3.0,<3` so installs carry `MCPServer.remove_tool` and the 2.x SEP-2133 `Extension` API while staying below `mcp` 3. [22]

- The derived knowledge index declares its SQLite binding as a 3.x range, with its schema-feature reason recorded inline above the entry. Anchor: `apsw` [4]

- The lock's editable distribution records the same range as a direct requirement and resolves one exact `apsw` release with its platform wheels. [6]

- Production complexity scoring loads Radon and refuses when its development dependency is unavailable. [7]
- The MCP console entry point resolves through `agents_remember.mcp.__main__`. [8]


- MCP server payloads report `SERVER_VERSION`, resolved by the kernel helper from installed package metadata with the source-checkout release fallback. [9]

- The package README documents the installable MCP command and setup-oriented tool surface for PyPI/package readers: the What you need, Install steps, Start and stop the dashboard and the host, Tools, and More sections. [10]




- `runtime_install` reconciles packaged runtime docs and runtime assets into a coordinator; skills remain served from the package. [11]
- The release job builds the frontend, places the bundle, packages with the locked project venv, and then verifies both distributions carry the bundle and its fingerprint sidecar. [12]
- The placement step whose output this recursive glob picks up at build time. [13]
- Both generated dashboard paths are git-ignored, with the reason recorded inline. [14]
- An installation with no bundle reports the absence instead of failing, which is why packaging needs no guard. [15]

- Ruff keeps its syntax target at Python 3.13; this is explicitly independent from runtime requirements and Pyrefly language configuration. [16]
- Package metadata directly bounds the interpreter line and declares its Python classifier. [17]


- Root pytest configuration selects four workers by default. [2]

- Package data declares the general package-data tree and the canvas Markdown and JavaScript resources. Tests pin the general and Markdown patterns and check the generated capability copy against the source. [18]


- The editable locked distribution records version 3.6.1. [19]
- The package metadata declares version 3.6.1. [20]
- The runtime reads package metadata and uses version 3.6.1 in an uninstalled checkout. [21]
- The package metadata declares `license = "LicenseRef-MITNC-1.0"` and `license-files = ["LICENSE"]`, and its classifiers name no licence. [24]
- The clean-checkout public-docs case requires the root and package licence copies to be byte-identical and the package licence keys to hold, and refuses an OSI licence classifier. [25]

- `httpx>=0.29,<0.30` is declared as a base runtime dependency in `[project.dependencies]` for the curated pipeline's single local-AI HTTP plugin, complying with the `0.x` minor-line range rule. [23]

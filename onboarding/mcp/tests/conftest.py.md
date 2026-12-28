# mcp/tests/conftest.py

## Governing Overview

[Tests overview](overview.md)

## Purpose

Composes the ordinary, isolated pytest process for this repository and offers certification as an
explicit option. A plain test run on a developer machine works without a daemon, a lifecycle-worker
identity or a Dagger capability; `--certify` asks for genuine Dagger admission before it loads the
certifying services.

## Code Commentary

### At import

- The candidate's `mcp/src` and `mcp/test_support` are put first on `sys.path`.
- The hermetic bootstrap activates the environment of this pytest process
  (`activate_current_pytest_environment`).
- Before redirecting `HOME` and XDG directories, `_HOST_LANGUAGE_CACHE` captures `AR_LANGUAGE_CACHE` (falling back to `${XDG_STATE_HOME:-~/.local/state}/agents-remember/grammars`) and passes it into `_ISOLATED_ENVIRONMENT` so hermetic test runs reuse pre-warmed grammar wheels without touching host config or mutating the venv.
- A temporary directory under the process's temporary root — `TMPDIR` when set, otherwise the system default — becomes `HOME`, the XDG config, data and cache homes and
  `CODEX_HOME`; a private `TMUX_TMPDIR` scopes tmux to this pytest process. Git's global and
  system configuration are switched off. Subprocesses of a fixture
  therefore do not inherit the developer's setup.
- Inherited opt-ins and credentials are removed from the environment by
  `_strip_inherited_service_inputs(os.environ)`: every name that starts with `AR_RUN_`, `AR_SPAWN_`
  or `AR_HOSTED_`, every name that ends with `_API_KEY`, `_ACCESS_TOKEN` or `_AUTH_TOKEN`, every
  harness or cloud credential in `_HARNESS_CREDENTIALS`, and a short list of other named variables,
  among them the live opt-ins `AR_CLAUDE_STREAM_SMOKE`,
  `AR_CODEX_APP_SERVER_LIVE_SMOKE`, `AR_CODEX_APP_SERVER_LIVE_CONFORMANCE`, `AR_LIVE_PASEO_HOST`,
  and the formal verification cache override `AR_VERIFICATION_CACHE`.
  A test that needs such an input builds its own environment. The live-host lane opts in only with
  the command-line option `--live-paseo-host`, which a run cannot inherit from its shell. The
  function takes any mutable mapping, so `test_paseo_live_host_world.py` checks on a plain
  dictionary that it removes `AR_LIVE_PASEO_HOST` and each of the names in `_HARNESS_CREDENTIALS`
  and keeps `PATH`; it checks no other name.
- `_HARNESS_CREDENTIALS` names, one by one, the credentials whose names the suffix rule misses:
  the Claude Code login, refresh, session, bridge, trusted-device, messaging, client-key, artifacts,
  memory, HFI and Slack tokens, `ANTHROPIC_IDENTITY_TOKEN`, the AWS keys and tokens a Bedrock harness
  can run on, `GOOGLE_APPLICATION_CREDENTIALS`, the two GitHub Enterprise tokens and the two MCP
  client secrets. Its comment says these are the names the pinned Paseo host's provider code and its
  bundled Claude SDK read. Inherited `TMUX` and `TMUX_PANE` are removed so a fixture cannot attach through
  the developer's launcher state.
- `pytest_plugins` registers three plugins: `pytest_bootstrap`, `evidence_lanes`, and
  `database_retirement_guard`. The second
  carries the collection hook that loads the lane manifest through `load_lane_manifest` and refuses
  the run when the loader refuses. Because that loader lists the repository's files through Git, a
  test run needs a Git checkout. The third registration watches the worker process for the
  database access and file mutation routes named by the retirement guard; the registration is
  a source fact, not evidence that this curation executed the guard.

### Hooks

- `pytest_addoption` registers the two ini names `unit_case_budget` and `integration_case_budget`
  without a default, the option `--certify`, and the option `--live-paseo-host`, which
  `paseo_live_host.require_live_opt_in` reads before the live-host lane builds its world. The budgets are declared once, in the
  repository-root `pyproject.toml` under `[tool.pytest.ini_options]`.
- `pytest_configure` reads the `[files]` table of `mcp/tests/test-evidence-lanes.toml` and keeps
  the files of the `integration` and `stress-durability` lanes as the set of integration files.
  This is the first read of the manifest in a test run and it does not go through the loader. When
  the manifest cannot be read or does not parse, the hook raises a `pytest.UsageError` with the
  text of `unreadable_catalog` from `catalog_canonical.py`: the file's name, the error and, for a
  parse error, the sentence that two rows may have been interleaved by a merge and that the file is
  restored from the landed commit. It refuses by name a manifest without a `[files]` table and a
  table that lacks the `integration` or `stress-durability` lane it reads. With `--certify` the
  hook then prepares the certifying bootstrap and imports the certifying plugin; a refused Dagger
  admission becomes a `pytest.UsageError`.
- `pytest_ignore_collect` skips the integration files before they are imported when the mark
  expression is exactly `not integration`.
- `pytest_collection_modifyitems` gives every item of an integration file the `integration` marker.
- `pytest_collection_finish` counts the collected items with and without that marker and compares
  each count with its budget. A budget below 1, which is what an undeclared budget reads as, or a
  count above the budget ends the run with a `pytest.UsageError`.
- `pytest_unconfigure` attempts bounded `tmux kill-server` while the private environment still
  targets the test-owned server. Its `finally` restores the environment, closes the bootstrap's
  lease and removes the temporary directory even when tmux cleanup times out or fails to start.
  The original cleanup exception remains visible; no developer default server is targeted.

### Fixtures

- `module_tmp_path` (module scope) gives a module's shared fixture one folder named after the module and removes it when that module's tests end. A `tmp_path_factory` folder otherwise outlives the run whatever the retention policy says, and all seats on a host share one temporary root; the nine module-scoped fixtures that build large shared trees take this fixture.
- `_user_data_home` is automatic: it creates one data-home folder per test beside the test's `tmp_path` (not inside it) and removes it when the test ends, also after a failure. It takes no `monkeypatch`, so it is set up before and torn down after every patch a test makes, and its removal runs with the real `os` functions.
- `_user_settings_home` is automatic and sets each test's `XDG_CONFIG_HOME` to its own temporary user-config directory (`tmp_path / "user-config"`) and sets `XDG_DATA_HOME` to that test's `_user_data_home` folder, so neither user settings nor data home leaks between cases and `tmp_path` stays clean. With `tmp_path_retention_policy = "failed"` in the root `pyproject.toml`, a passing test's `tmp_path` is removed at its teardown; only a failed test keeps it. `_user_settings_env_intact` is an automatic teardown enforcement for MIK-R137 rule2: after the test yields, it derives the settings write path through the single `_user_settings_guard.user_settings_path_for_write` owner. Refusal of the account's real path becomes an AssertionError. A derived path must be the test's `tmp_path`/descendant or the run-wide isolated root/descendant; both are allowed because fixture teardown order need not retain the per-test environment. Outside either root fails by name rather than repairing the environment. A test that clears environment for an assertion must restore what it cleared; the guard carries protection while it is cleared. No guard, allowlist or real account settings are changed or probed by this curation.
- `worktree_services` binds the default worktree services for one test and resets them afterwards.
- `_integration_composition` is automatic: a test with the `integration` marker gets
  `worktree_services` unless the run uses `--certify`. A unit test asks for the fixture only when
  it needs that boundary.

### Outside scratch isolation and ownership at teardown

The session fixture gives code running in this pytest process an isolated outside scratch parent and restores the previous parent and socket limit at teardown. A product served in a subprocess does not load this fixture and can allocate under the normal product parent. Teardown examines both parents and removes only roots whose marker proves that their coordination root is this run's own temporary base or lies beneath it; roots owned by parallel workers remain.

The module is a governed test artifact: `mcp/tests/evidence-lifecycle.toml` holds its row with the
scope `all-tests`.

## Evidence

- Automatic settings teardown derives through the single write guard and fails for a real-account refusal or a path outside the per-test/run-wide temporary roots; it never repairs or relaxes settings. [19]

- The candidate's source and test-support roots come first on the import path. [1]
- Integration files are skipped before import in a run that excludes integration. [4]
- The collected items are counted against the two budgets. [5]
- The worktree services are bound and reset by a fixture. [6]

- The lane manifest is read once for the integration files, an unreadable manifest is explained, and certification asks for Dagger admission. [13]
- The refusal text for a manifest that cannot be read or parsed. [14]
- The start-up hook explains a lane manifest that does not parse, and refuses by name a manifest without a `[files]` table or without the two lanes it reads. [15]

- The pytest environment owns a private tmux directory. [16]

- Environment, lease and temporary cleanup follow an attempted private-server kill even on failure. [17]

- The three registered plugins and the comment on the Git checkout. [10]

- The environment is restored and the temporary directory removed.  Anchor: `pytest_unconfigure` [7]
- The isolated home directories and the switched-off Git configuration. [8]
- Per-process fixture isolation, subprocess exception and coordination-root ownership at teardown. [20]

- The live-host lane's opt-in is a registered command-line option. [21]

- The two budget names are registered without a default, beside the certify option. [2]

- The harness and cloud credentials the suffix rule misses, each removed by name. [22]

- The removal of inherited opt-ins, credentials, and `AR_VERIFICATION_CACHE`, including the live-host opt-in `AR_LIVE_PASEO_HOST`, by one function over any mutable mapping, applied to the process environment at import. [9]
- Inherited tmux launcher variables and `AR_VERIFICATION_CACHE` are scrubbed from the test environment. [18]

# mcp/src/agents_remember/kernel/source_digest.py

## Governing Overview

[MCP overview](../../../overview.md)

## Purpose

Computes the build's identity: the content address of the importable Python source under a package root. This file holds the only copy of that rule. The serving build stamp and the seat forwarder both use it, so a forwarder and a seat server that read the same package name the same build.

## Code Commentary

`runtime_source_digest` walks the package root with `os.scandir` alone and no path objects. It collects every `.py` file, follows no link to a folder and leaves out a folder that cannot be listed. Files under a `__pycache__` folder are excluded, and a root inside `__pycache__` gives no files. The walk uses `os` alone so that each forwarder, which computes the identity at its start, keeps little memory.

The files are sorted by their path parts, as path objects sort. The hash starts with the domain prefix `agents-remember-python-source-v1` and a null byte. For each file it adds the `/`-joined relative path, a null byte, the decimal byte length, a null byte and the file's bytes. The answer is `sha256:<hex>`. A root with no Python files, or any `OSError` during the walk or a read, gives `None`. The version or the checkout commit alone cannot tell equal-version wheels or dirty candidates apart; this address can, and it stays the same when the same package moves.

SHA-256 comes from the interpreter's built-in `_sha2` module, so the forwarder does not load OpenSSL through `hashlib`. Where `_sha2` is missing, the file falls back to `hashlib.sha256`. A test pins the same value both ways and asserts that `serving/build_info.py` exposes this same function object.

The optional `deadline` is on the clock of `time.monotonic`. The function looks at it before each file is read and once more after the last file. Once it has passed, `TimeOver` is raised and no identity is given, so a read that ends after the deadline counts for nothing.

Limits: every file is read whole, once per call, and there is no cache here. The module imports only `os`, `time` and the SHA-256 constructor, because the forwarder loads it by its file path.

## Relationships

`serving/build_info.py` imports `runtime_source_digest` and stamps the process's serving build with it in `resolve_serving_build`. `process_serving_build` caches that stamp once per process. Other product callers reach the function through `serving/build_info.py`; `serving/build_currentness.py` uses it to read the installed package's current digest.

The seat forwarder (`mcp/seat/forwarder.py`) loads this file by its path from the package's `kernel/` folder. `Seat.locate` runs the digest inside the build reader of `mcp/seat/children.py`, with the start's or the call attempt's deadline, and turns `TimeOver` into the reader's `late` answer. The forwarder puts the digest's first digits into the seat's socket name (`mcp/seat/place.py`). It joins only a server whose greeting carries the same full digest (`mcp/seat/wire.py`). A seat server compares the digest it loaded with the one its socket was named after (`mcp/seat_server.py`).

## Evidence

- The module states that this is the one build-identity rule, shared by the serving stamp and the forwarder, and that it uses `os` alone for the forwarder's memory. [1]
- SHA-256 comes from `_sha2`, with `hashlib.sha256` where that module is missing. [2]
- The walk lists `.py` files with `os.scandir`, does not follow folder links and skips folders it cannot list. [3]
- A passed deadline raises `TimeOver`. [4]
- The digest hashes the domain prefix and, per sorted file, path, length and bytes; it excludes `__pycache__`, gives `None` for no files or an `OSError`, and looks at the deadline before each file and after the last. [5]
- The serving build stamp imports this function and records its result as the process's source digest. [6]
- Build currentness reads the package's present digest through `build_info.runtime_source_digest`. [7]
- The forwarder loads this file by its path and reads the identity through the build reader with its deadline. [8]
- A test pins one value with and without `_sha2` and asserts that the serving stamp uses the same function object. [9]

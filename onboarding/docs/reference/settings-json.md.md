# docs/reference/settings-json.md

## Governing Overview

[Repository overview](../../overview.md)

## Purpose

Describe the four settings files, where each lives, what it holds and when each is read.

## Code Commentary

The page distinguishes the user settings file, the repository settings file and the memory settings file, all named `settings.json`, by their locations. It lists the keys each file holds, including the coordination and workspace roots, code repositories, dashboard port, tool log, the host block `paseoRuntime`, and user-layer-only `orchestration.curatorPipeline` / guided-pipeline Curator seat (`"curator-pipeline"` with exact profile keys and read-only `agents-remember curate --check`) rules. Comments are not JSON and refuse the load.

## Invariants And Boundaries

The page is a reference for the files the product reads; it does not create a settings writer or grant a change. The host block is written once by the first Bootstrap start and never rewritten over an existing one.

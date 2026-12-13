# docs/roles.md

## Governing Overview

[Repository overview](../overview.md)

## Purpose

Name the role agents, the document each works on, how a start happens and who coordinates the work.

## Code Commentary

The page lists the nine roles, with Bootstrap as the taskless first-run role, and explains starting them from the dashboard's role launcher or a parent role agent. Paseo-hosted role chats each receive a bound `agents-remember-task` seat server, `.handover.*` launch files, held-message steering, and dashboard Revive, whereas a Curator configured with the user-layer `"curator-pipeline"` harness runs as a detached `_curate-execution` process with `pipelineLaunchSpec`, verified Reviewer intake, no Paseo chat or seat server, and no Revive. The page also describes coordination order, consolidation tasks, inter-agent messages, turn-end rules, and where developer questions reach the user.

## Invariants And Boundaries

The page presents roles; it does not grant a start, a parent or an approval. The task documents and the shared instructions own those rules.

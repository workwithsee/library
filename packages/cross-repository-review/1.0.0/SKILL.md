---
name: cross-repository-review
description: Follow a changed contract through registered repository folders at identified revisions.
---

# Cross-repository review

## Collect changes
Resolve selected folder IDs with workspace-layout. For each repository record its branch and immutable HEAD. For a working review include staged and unstaged diffs and untracked file contents relevant to the contract. For a revision review resolve the supplied base and head separately in each repository before comparing. Report dirty changes separately from committed changes. Use the packaged Git status and revision commands or their equivalent read-only Git invocations. Finish by checking that reviewed revisions still match.

## Trace consumers
Identify the concrete changed surface (field, CLI argument, file layout, exported symbol or behavior). Search each selected consumer for its declarations, calls, fixtures and examples. Read surrounding code and compare both sides. For each finding name producer and consumer, revisions, paths and an observable failure or compatibility condition. List inspected compatible consumers and selected folders you could not inspect. An empty diff in a consumer does not establish compatibility.

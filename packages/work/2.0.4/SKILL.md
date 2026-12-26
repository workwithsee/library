---
name: work
description: Implement an assigned S.E.E. story and record verification evidence against its saved criteria.
---

# Work

Use the supplied working folder and instructions. Resolve workspace-layout for missing or additional folders only. Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

When behavior changes, assess Help and Knowledge, update affected guidance within scope and record implementation and test paths. Maintain one authoritative account per purpose. Distinguish proposed, delivered and superseded behavior, link replacements and preserve historical evidence.

Read the assigned story with story_get. Confirm its scope, milestone, dependencies, criteria and any work already recorded. Read prerequisite stories and check their completion before changing the working folder. If work is blocked, record the blocking id or missing input and the evidence for it. Leave unfinished criteria open.

Read `see:/projects/{project}/stories/config`, substituting the assigned project ID. Work in the selected project folder and follow its own instructions. Make the change described by the story. Verify each criterion with the relevant test, observation or record. For every check, record what ran, where, and the result. Save partial progress when a check fails or a decision is needed.

Use story_update for implementation notes and the final summary. Group the indices supported by evidence and call `story_set_criteria_checked` once with `checked=true` and the latest conflict_token. Reuse the token returned by each successful write. On a stale write, reread the story and reconcile the indices against your evidence. Set Done only when all saved criteria are satisfied. Use `story_get(response_format="concise")` to verify the saved status is Done and every individual criterion is checked before reporting completion.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

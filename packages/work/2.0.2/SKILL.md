---
name: work
description: Implement an assigned S.E.E. story and record verification evidence against its saved criteria.
---

# Work

Use the supplied working folder, instruction files and skill paths. Resolve workspace-layout only for missing or additional folders. Check related Knowledge for intent, then use code and tests to verify behavior. A concise story read can settle status and checked criteria. Stop discovery when the evidence covers the task. Reopen only gaps, contradictions, stale claims or implementation checks.

Read the assigned story with story_get. Confirm its scope, milestone, dependencies, criteria and any work already recorded. Read prerequisite stories and check their completion before changing the working folder. If work is blocked, record the blocking id or missing input and the evidence for it. Leave unfinished criteria open.

Read `see:/projects/{project}/stories/config`, substituting the assigned project ID. Work in the selected project folder and follow its own instructions. Make the change described by the story. Verify each criterion with the relevant test, observation or record. For every check, record what ran, where, and the result. Save partial progress when a check fails or a decision is needed.

Use story_update for implementation notes and the final summary. Group the indices supported by evidence and call `story_set_criteria_checked` once with `checked=true` and the latest conflict_token. Reuse the token returned by each successful write. On a stale write, reread the story and reconcile the indices against your evidence. Set Done only when all saved criteria are satisfied. Use `story_get(response_format="concise")` to verify the saved status is Done and every individual criterion is checked before reporting completion.

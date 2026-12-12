---
name: quality-triage
description: Group command failures, reproduce a selected failure and verify a bounded repair.
---

# Quality triage

## Diagnose a stored run
Start with execution_get and execution_activity_get for the failed task. Preserve the original command definition, working folder, revisions, runtime inputs, exit status and first causal diagnostic. Group failures with a common cause and explain the evidence for that grouping. Identify stages skipped after the first failure. Distinguish product assertions, test harness issues and environment failures.

## Find a reproduction
For one finding give the smallest existing invocation that exercises the same assertion in the same environment. Record the original command separately, then state what the focused invocation leaves untested.

## Repair one failure
Use the selected failure and its recorded command inputs. Reproduce once. Apply one scoped repair, repeat the focused check, then run the original project command with the same inputs and working folder. Stop on a repeated signature, missing prerequisite, or a different failure outside the selection. Report before and after evidence, commands, revisions and exit statuses. A green focused check completes only the focused verification.

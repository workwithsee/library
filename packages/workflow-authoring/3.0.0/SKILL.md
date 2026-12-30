---
name: workflow-authoring
description: Design, validate and save runnable S.E.E. workflow definitions.
---

# Workflow authoring

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

Preserve supplied evidence references in step handoffs. Diagnose failures with execution_failure_get and use execution_activity_get with event_id for missing context. Avoid requesting full transcripts or executions by default.

Describe the selected input, the work to run and the result a caller can inspect. Read comparable definitions with workflow_get when reusing their behavior. Verify the available MCP tool names, input shapes and output fields used by each step.

## Define the steps

Set `engine_version` to the number `2` inside the workflow content, alongside `id`, `name` and `steps`. The store assigns a separate revision to each save. Transfer unversioned or older definitions before reuse. If the definition requires a newer engine, update S.E.E. before proceeding.

Declare named runtime inputs for launch values and a working folder for steps that operate on a checkout. A command step can inherit the launch or project agent command. Reference installed prompts by ID.

- Put successors in `next_steps`. List any other step IDs that must finish in `additional_prerequisites`.
- Enable `capture_output` on a producer before reading `{{step.<id>.output}}` or applying a `run_only_if` condition with that producer's `step` ID.
- For a `foreach` over captured output, set `collection_step_id` to the producer ID and `collection_step_path` to the path of a string array.

## Handle a failed step

Put `if_a_step_fails` on the correction step. Set `failed_step` to the step being watched and `retry_from` to the first step to repeat. Keep both in the same loop iteration. Disable `continue_on_failure` on the watched step. A failed result or rejected check can trigger correction. Cancellation, authorization or configuration blocks, interrupted commands, lost workers, invalid exit evidence, exhausted budgets and unconfirmed writes require separate handling.

Set `max_corrections`, `time_limit_ms` and `time_starts_at`. Choose `initial_attempt` to count from the first attempt or `first_error` to start at the first failure. Pauses and any `retry_delay_ms` before corrections count against the limit. To substitute captured correction output, map `replace_input.correction_output` to the existing `replace_input.retry_input` reference.

## Validate and save

Call workflow_parse on the new content. Resolve parse errors and missing referenced prompts or commands. Save it with workflow_save and fetch it with workflow_get. Report the saved id, launch inputs and remaining prerequisites. Launching the definition is a separate action when requested.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

---
name: workflow-authoring
description: Design, validate and save runnable S.E.E. workflow definitions.
---

# Workflow authoring

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

Preserve supplied evidence references in task handoffs. Diagnose failures with execution_failure_get and use execution_activity_get with event_id for missing context. Avoid requesting full transcripts or executions by default.

Describe the selected input, the work to run and the result a caller can inspect. Read comparable definitions with workflow_get when reusing their behavior. Verify the available MCP tool names, input shapes and output fields used by each task.

Use named runtime inputs for values supplied at launch. Declare the working folder requirement for tasks that operate on a checkout. A command task can inherit the launch or project agent command. Reference an installed prompt by id when it supplies the task instructions. Use wait_for or next_tasks to encode dependencies and capture a producer's output when another task reads it. A foreach over a task output needs an array of strings at its collection_task_path.

Call workflow_parse on the new content. Resolve parse errors and missing referenced prompts or commands. Save it with workflow_save and fetch it with workflow_get. Report the saved id, launch inputs and remaining prerequisites. Launching the definition is a separate action when requested.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

---
name: planning
description: Author stories, milestones, acceptance criteria and dependencies in S.E.E. Planning.
---

# Planning

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

Include affected Help, Knowledge and acceptance evidence in the scope of observable changes. Distinguish proposals from implemented behavior.

Use the selected project's story and milestone MCP tools. Read related records and the requested outcome before adding work. For technical requirements, check the affected behavior and the commands available in the target folder. Record any unresolved product choice as an open question.

Give each story a deliverable that can be checked independently. Write criteria in terms of observable results. Include a plan when the implementation is understood and name the evidence that would satisfy each criterion. Use story_create for the id, story_add_criterion for the checks and story_set_dependencies for prerequisites. Confirm the direction of each edge and check for cycles.

Give a milestone an outcome that can be assessed across its members. Link existing stories by id with milestone_add_members. Use milestone_add_criterion for milestone-level evidence. Choose a supported criterion kind that expresses the check. Derived criteria are evaluated by S.E.E. and manual criteria require recorded evidence.

Use the latest conflict_token on updates. If it is stale, reread the record and reconcile the intended change. Read the saved record back and report its id, criteria and links.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

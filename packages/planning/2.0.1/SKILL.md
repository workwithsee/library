---
name: planning
description: Author stories, milestones, acceptance criteria and dependencies in S.E.E. Planning.
---

# Planning

Use the supplied folders and instructions. Check current decisions and specifications for intent and concise story or milestone reads for completed work. Follow relevant Knowledge references. Use source and tests for implementation checks. Once scope and evidence are established, search further only for unresolved, conflicting or outdated facts.

Use the selected project's story and milestone MCP tools. Read related records and the requested outcome before adding work. For technical requirements, check the affected behavior and the commands available in the target folder. Record any unresolved product choice as an open question.

Give each story a deliverable that can be checked independently. Write criteria in terms of observable results. Include a plan when the implementation is understood and name the evidence that would satisfy each criterion. Use story_create for the id, story_add_criterion for the checks and story_set_dependencies for prerequisites. Confirm the direction of each edge and check for cycles.

Give a milestone an outcome that can be assessed across its members. Link existing stories by id with milestone_add_members. Use milestone_add_criterion for milestone-level evidence. Choose a supported criterion kind that expresses the check. Derived criteria are evaluated by S.E.E. and manual criteria require recorded evidence.

Use the latest conflict_token on updates. If it is stale, reread the record and reconcile the intended change. Read the saved record back and report its id, criteria and links.

---
name: agent-readiness
description: Check the selected agent, working folder and project grant.
---

# Agent readiness

## Inspect the configuration
Resolve the selected folder in the project's workspace-layout resource. Read command_readiness_get for the proposed command or the project default. Record the command source, executable, working directory policy and every audit finding. Record the actual path the launch will use. Read folder_agent_context_get for the folder, listing the instruction file state and which skills are local or shared. A configuration inspection does not establish that an agent has authenticated.

## Test a connection
From the launched agent, report the actual working directory, read the workspace-layout resource for the requested project and resolve that directory to its registered folder ID. Call folder_skill_list on that ID. Return the project ID, folder ID, working directory, and skill IDs from the response. Zero skills is a successful read. If a read fails, give the failing operation and exact error. Never substitute a filesystem read for an MCP read.

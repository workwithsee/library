---
name: workflow
description: Create or revise S.E.E. workflow definitions or Library workflow packages. Use for workflow task graphs, runtime inputs, command selection, user input steps, and template references.
---

# S.E.E. workflow authoring

Use this skill for the workflow graph and its execution contract. Read applicable repository `AGENTS.md` for local constraints. Keep repository-wide rules there, reusable task procedure in a skill, and run-specific instructions in the workflow task or its named prompt. Include only what a task needs to execute.

## Choose the target

- For an installed project workflow, use the `see` MCP server with the project id from the S.E.E. section of `AGENTS.md` or `see:/projects`. Inspect nearby definitions with `workflow_list` and `workflow_get`, and write with `workflow_save`. Direct edits to the stored workflow JSON are unsupported. Read the saved definition back.
- For a Library package, edit the package payload and catalog metadata in the Library repository, publish the change as a new package version, and update bundles that embed the payload. An installed project definition does not change merely because a Library package changed.
- If the workflow needs a command, use a command definition installed for the project and suited to the requested technology and CLI. Do not assume `cursor-agent` fits every task. Declare the command package dependency in Library metadata where needed.

## Shape the graph

- Give each task one clear effect and explicit input. Use `command` for an installed agent command, `cli_command` for a deterministic command, `s_e_e_action` for one MCP tool, and `user_input` where the run must pause for an operator answer. Use `foreach` or `repair_loop` only when the repeated behavior needs those engine handlers.
- Declare each run-start value in `content.runtime_inputs`. A task may use `{{runtime.KEY}}`; keys contain no dots.
- Save a fixed project checkout with `content.working_folder` set to `{"kind":"registered","id":"FOLDER_UUID"}`. A shared workflow uses `{"kind":"required"}` for a target-project binding or `{"kind":"runtime","key":"folder_key"}` for a declared string input that supplies a registered folder ID at launch. Use `{{project.working_folder_path}}` to render the resolved directory in task text.
- A later task may use `{{userinput.TASK_ID.value}}` only after that `user_input` task. Use `capture_output: true` on a producer whose `{{task.TASK_ID.output...}}` fields are read later.
- When an inspection task generates questions, make it return named fields in a JSON object, capture its output, and bind `user_input.prompt` to the question field. Capture the `user_input` output too so the expanded prompt is visible in the pending input request. The following task reads the answer through `{{userinput.TASK_ID.value}}`.
- Set `run_when` and dependencies so a consumer cannot run before its producer. Keep the graph's branch and loop shape within the engine schema.

## Validate and deliver

- Validate the workflow payload with `workflow_parse` and against the published workflow schema at `https://workwithsee.github.io/library/schema/workflow.schema.json`. Check every referenced prompt id, command id, runtime key, task id, folder ID, and MCP tool against what the project actually provides.
- Use `workflow_parse` when authoring an installed definition. When editing, call `workflow_get` with `definition_scope: project` and `workflow_id`, then edit `item.definition`. Call `workflow_save` with the same scope, the full definition as `workflow`, and the latest `conflict_token`. Omit the token when creating a workflow. Read it back with the same scope. A Library package must have a matching install path and dependency list in the catalog.
- Run the workflow only when the user requests execution or an actual run is needed to verify a specific behavior. A parse or schema check does not prove that external commands and integrations work; report that limit plainly.
- Report the workflow id, target project or package, command dependencies, required run inputs, and any unverified external behavior.

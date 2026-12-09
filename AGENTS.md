# S.E.E. Library

Read [project storage AGENTS.md](../project/AGENTS.md) for shared rules, including workflow-owned verification. For Rust test structure, follow [the application AGENTS.md](../app/AGENTS.md).

- Keep `packages/` and `catalog.json` in sync. Packaged authoring skills follow the stored procedures and store-assigned IDs.
- For contract changes, sync the JSON schemas in `public/schema/` and overlapping S.E.E. Help. Record an explicit follow-up for any deferred update.
- Choose the Library checks required by the change: catalog tests from the canonical application workspace, catalog validation, Pages staging, and the HTTP smoke check. Record the commands and outcomes. The workflow owns the final full-quality stage; do not add a shell verification dispatcher.

<!-- s-e-e:begin -->
## S.E.E. project

Use the `see` MCP server for `S-E-E` with `project: "s-e-e"` on every tool call. Prefer named tools. Access records only through MCP and report a blocker if it is unavailable. Never edit `../project/.s_e_e/` directly.
For writes that require a `conflict_token`, use the latest token and re-read on conflict before retrying. Read back saved changes. Keep repository rules outside this generated section.

- **Stories.** Plan one testable change per story and record evidence for each acceptance criterion before marking it complete using a status from `see:/projects/s-e-e/stories/config`.
- **Milestones.** Group stories that deliver one outcome and verify the member stories and milestone criteria before closing it.
- **Docs.** When asked to document reusable project guidance, create or update a knowledge doc.
- **Decisions.** When asked to record a choice, save what was chosen and why in a decision.
- **Workflows.** To automate a sequence of tasks, validate its workflow with `workflow_parse` before saving and start a run only when execution is requested.
- **Commands.** Before binding a stored command to a workflow step, check its inputs and working directory.
- **Executions.** To check a workflow run, pass its execution ID to `execution_get` and report the stored result.
- **Objectives.** To assess progress toward a project outcome, read the objective and its evaluation.
- **Planning cases.** Before creating work for an objective and outcome, check the planning case for existing work.
- **Research.** When asked to preserve an investigation, save the findings, sources, and open questions in a research record.
- **Prompts.** When a task names a stored prompt, load its current text with `prompt_get`.
- **Library.** Before reusing a Library item, inspect the definition installed in this project.
- **Workspace.** To locate a repository, resolve its folder through `see:/projects/s-e-e/workspace-layout` and read its `AGENTS.md`.
- **Skills.** Follow the installed skill for the task, using `stories` to plan stories and milestones, `work` to implement a story, `doc` to write knowledge records, and `workflow` to author workflows.
  - `../project/.agents/skills/doc/SKILL.md`
  - `../project/.agents/skills/gui/SKILL.md`
  - `../project/.agents/skills/stories/SKILL.md`
  - `../project/.agents/skills/work/SKILL.md`
  - `../project/.agents/skills/workflow/SKILL.md`
  - Resolve `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/work/SKILL.md` for the registered work skill.
<!-- s-e-e:end -->

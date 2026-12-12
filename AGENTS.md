# S.E.E. Library

Read [project storage AGENTS.md](../project/AGENTS.md) for shared rules, including workflow-owned verification. For Rust test structure, follow [the application AGENTS.md](../app/AGENTS.md).

- Keep `packages/` and `catalog.json` in sync. Packaged authoring skills follow the stored procedures and store-assigned IDs.
- For contract changes, sync the JSON schemas in `public/schema/` and overlapping S.E.E. Help. Record an explicit follow-up for any deferred update.
- Choose the Library checks required by the change: catalog tests from the canonical application workspace, catalog validation, Pages staging, and the HTTP smoke check. Record the commands and outcomes. The workflow owns the final full-quality stage; do not add a shell verification dispatcher.

<!-- s-e-e:begin -->
## S.E.E. project

For S.E.E. project records, use the `see` MCP server and pass `project: "s-e-e"` on every `see` tool call. Prefer named tools. If MCP is unavailable, report a blocker. Never edit `../project/.s_e_e/` directly.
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
- **Workspace.** Resolve registered folder IDs through `see:/projects/s-e-e/workspace-layout`. Read the target repository's `AGENTS.md`.
- **Skills.** In this folder, follow the skill for your task.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/doc/SKILL.md` - Create or revise S.E.E. knowledge records. Use for stored docs and decisions.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/gui/SKILL.md` - Change S.E.E. Dioxus UI or its design-system specimens.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/knowledge/SKILL.md` - Capture drafts, write project documents and record decisions in S.E.E. Knowledge.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/planning/SKILL.md` - Author stories, milestones, acceptance criteria and dependencies in S.E.E. Planning.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/research/SKILL.md` - Create source-backed research documents, pages and sections in S.E.E. Research.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/stories/SKILL.md` - Create or revise S.E.E. stories and milestones through the store.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/work/SKILL.md` - Implement an existing S.E.E. story and record its verified acceptance criteria.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/workflow/SKILL.md` - Create or revise stored S.E.E. workflows and their task bindings.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/workflow-authoring/SKILL.md` - Design, validate and save runnable S.E.E. workflow definitions.
<!-- s-e-e:end -->

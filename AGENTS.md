# S.E.E. Library

Read [project storage AGENTS.md](../project/AGENTS.md) for shared rules, including workflow-owned verification. For Rust test structure, follow [the application AGENTS.md](../app/AGENTS.md).

- Keep `packages/` and `catalog.json` in sync. Packaged authoring skills follow the stored procedures and store-assigned IDs.
- For contract changes, sync the JSON schemas in `public/schema/` and overlapping S.E.E. Help. Record an explicit follow-up for any deferred update.
- Choose the Library checks required by the change: catalog tests from the canonical application workspace, catalog validation, Pages staging, and the HTTP smoke check. Record the commands and outcomes. The workflow owns the final full-quality stage; do not add a shell verification dispatcher.

<!-- s-e-e:begin -->
## S.E.E. project

For S.E.E. project records, use the `see` MCP server and pass `project: "s-e-e"` on every `see` tool call. Prefer named tools. If MCP is unavailable, report a blocker. Never edit `../project/.s_e_e/` directly.
For writes that require a `conflict_token`, use the latest token and re-read on conflict before retrying. Read back saved changes. Keep repository rules outside this generated section.

Use the supplied workspace paths and instruction files. Read the shared and working-folder instructions. Never guess a parent directory or repository layout. Request workspace-layout only for missing context or additional folders.

Use supplied references first. Read relevant entries directly with their tool arguments. Ignore unrelated matches. Search only for missing evidence with `project_search`, distinctive unquoted terms and an entity filter when known (`document`, `decision`, `help`, etc.). Quote only literal phrases. Reformulate a miss using terms from results. Personal memory is a clue only.

For product usage, retrieve current Help with `help_get`. Current Help or a current specification can establish support. Use current guides for project procedures. For agreements use accepted decisions or specifications, for rationale use decisions and Research, for completed work use saved completion and acceptance evidence. Proposals and historical examples do not establish delivered behavior.

Use current tools/list, resources/list, resources/templates/list and prompts/list. On a miss refresh the relevant list. For tool-only access use prompt_list items[].id for prompt_get prompt_id. Use the qualified {project}.{mcp_name} for prompts/get. For abbreviated tools or rejected arguments read the full schema via resources/read at see:/tools/{name} or use the returned schema hint for tool-only calls. Correct the fields before retrying. Allow at most three corrections per operation across continuations. Stop on denial or cancellation. Verify uncertain writes before retrying. Report unavailable evidence only after applicable corrections or a genuine blocker. Preserve the original error.

Stop as soon as every part has evidence. Do not search files for Help or routinely check code for product questions. Inspect source and tests for implementation questions, required independent verification or a specific unresolved gap, contradiction or stale claim. For conformance check the agreement first, then verify the implementation. Preserve required change verification. Prefer concise reads and specific sections. Read more only to fill evidence gaps.

When behavior changes, assess Help and Knowledge, update affected guidance within scope and record implementation and test paths. Maintain one authoritative account per purpose. Distinguish proposed, delivered and superseded behavior, link replacements and preserve historical evidence.

- **Stories.** Plan one testable change per story and record evidence for each acceptance criterion before marking it complete using a status from `see:/projects/s-e-e/stories/config`.
- **Milestones.** Group stories that deliver one outcome and verify the member stories and milestone criteria before closing it.
- **Docs.** When asked to document reusable project guidance, create or update a knowledge doc.
- **Decisions.** When asked to record a choice, save what was chosen and why in a decision.
- **Workflows.** To automate a sequence of tasks, validate its workflow with `workflow_parse` before saving and start a run only when execution is requested.
- **Commands.** Before binding a stored command to a workflow step, check its inputs and working directory.
- **Executions.** Locate the run with `execution_list` if needed. For failures use `execution_failure_get`. Stop when the recorded failure and event settle the cause. Use `execution_activity_get` with the returned event ID for gaps or concise `execution_get` for state.
- **Objectives.** To assess progress toward a project outcome, read the objective and its evaluation.
- **Planning cases.** Before creating work for an objective and outcome, check the planning case for existing work.
- **Research.** When asked to preserve an investigation, save the findings, sources, and open questions in a research record.
- **Prompts.** When a task names a stored prompt, load its current text with `prompt_get`.
- **Library.** Before reusing a Library item, inspect the definition installed in this project.
- **Workspace.** Resolve additional folder IDs through `see:/projects/s-e-e/workspace-layout`.
- **Skills.** In this folder, follow the skill for your task.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/cross-repository-review/SKILL.md` - Follow a changed contract through registered repository folders at identified revisions.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/doc/SKILL.md` - Create or revise S.E.E. knowledge records. Use for stored docs and decisions.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/evidence-review/SKILL.md` - Evaluate claims against cited sources and prepare a decision from selected findings.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/gui/SKILL.md` - Change S.E.E. Dioxus UI or its design-system specimens.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/knowledge/SKILL.md` - Capture drafts, write project documents and record decisions in S.E.E. Knowledge.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/knowledge-maintenance/SKILL.md` - Locate stale references and reconcile selected project knowledge with source changes.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/planning/SKILL.md` - Author stories, milestones, acceptance criteria and dependencies in S.E.E. Planning.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/research/SKILL.md` - Create source-backed research documents, pages and sections in S.E.E. Research.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/see-run-milestone/SKILL.md` - Complete S.E.E. milestone stories with focused checks only. Full repository quality is deferred.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/stories/SKILL.md` - Create or revise S.E.E. stories and milestones through the store.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/work/SKILL.md` - Implement an existing S.E.E. story and record its verified acceptance criteria.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/workflow/SKILL.md` - Create or revise stored S.E.E. workflows and their task bindings.
  - `<folder:b8c1a05a-a5c5-4142-8a25-3c6bf4e2e5ff>/.agents/skills/workflow-authoring/SKILL.md` - Design, validate and save runnable S.E.E. workflow definitions.
<!-- s-e-e:end -->

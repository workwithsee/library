# S.E.E. Library

Read [project storage AGENTS.md](../project/AGENTS.md) for shared rules, including workflow-owned verification. For Rust test structure, follow [the application AGENTS.md](../app/AGENTS.md).

- Keep `packages/` and `catalog.json` in sync. Packaged authoring skills follow the stored procedures and store-assigned IDs.
- For contract changes, sync the JSON schemas in `public/schema/` and overlapping S.E.E. Help. Record an explicit follow-up for any deferred update.
- Choose the Library checks required by the change: catalog tests from the canonical application workspace, catalog validation, Pages staging, and the HTTP smoke check. Record the commands and outcomes. The workflow owns the final full-quality stage; do not add a shell verification dispatcher.

<!-- s-e-e:begin -->
## S.E.E. project

S.E.E. maintains this section and rewrites it when S.E.E. starts or the project changes. Keep repository rules outside it.

This repository belongs to the S.E.E. project `S-E-E` (project id `s-e-e`). Its stories, milestones, knowledge docs, decisions, and workflows live in the S.E.E. store.

- Use the `see` MCP server configured for this repository. Pass `project` `s-e-e` on every tool call.
- Read and change S.E.E. records only through `see` tools: `item_fetch` and `item_call`, or named tools such as `story_get`, `story_update`, `story_check_criterion`, `story_set_status`, and `knowledge_doc_get`. Never edit files under `../project/.s_e_e/` directly.
- Pass the `conflict_token` from your latest read on every write. After a conflict, read again and retry.
- Read valid story statuses from the `see:/projects/s-e-e/stories/config` resource instead of guessing them.
- If the `see` server is unavailable, stop and report it. Do not fall back to editing store files.
- S.E.E. task skills are installed under `../project/.agents/skills/`: `work` implements a story, `stories` writes stories and milestones, `doc` writes knowledge docs and decisions, and `workflow` writes S.E.E. workflows. Read the matching `SKILL.md` before that kind of task.
- Registered source locator for the work skill: `<folder:a11d1837-82cc-4046-b3ad-3f049ec215a5>/.agents/skills/work/SKILL.md`. Resolve the folder ID in the project workspace layout.
<!-- s-e-e:end -->

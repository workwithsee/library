# S.E.E. Official Library

The Official Library offers **Complete S.E.E. Starter** and ten independently installable Stacks. A package used by several Stacks has one ID and install destination. You can also install individual packages.

| Stack | What you can do |
| --- | --- |
| Project & Agent Setup | Inspect command readiness and folder instructions, or test a live agent connection. |
| Research & Decisions | Frame a question, review claims against cited sources and prepare a decision. |
| Story & Milestone Planning | Propose stories from a source, review a saved plan and apply selected repairs. |
| Story & Milestone Execution | Work a story or milestone and review outstanding completion evidence. |
| Cross-Repository Change Review | Inspect working changes and trace producer changes into selected consumers. |
| Quality Triage & Repair | Run a project check, diagnose a stored failure and verify a selected repair. |
| Workflow Authoring & Debugging | Author and check a definition, inspect failed tasks and assess a retry. |
| Knowledge Maintenance | Find missing references, review change impact and update selected records. |
| Project Briefings & Handoffs | Prepare a time-bounded milestone update, blocker report or handoff. |
| Release & Upgrade Verification | Check a candidate, verify the published artifact or exercise an isolated upgrade. |

**Complete S.E.E. Starter** includes the following packages.

- Five skills cover Planning, Knowledge, Research, Work and Workflow authoring.
- Seven MCP prompts create stories, milestones, drafts, project docs, decisions, research documents and workflows.
- **Work a story** and **Work milestone stories** share the **Work the assigned story** prompt. Both use the chosen working folder and agent command. They use `jq` to check prerequisites and saved story completion. The milestone workflow selects unfinished members and reads back milestone progress.
- Codex, Claude Code and Cursor Agent are available as separate command definitions. Installing the Stack leaves the default command choice to the project.

- [Catalog manifest](https://workwithsee.github.io/library/catalog.json) uses `see.library/v2`.
- Packages are published at `https://workwithsee.github.io/library/packages/{slug}/{version}/{file}`.
- Open **Help** in S.E.E. for authoring guides and product reference.

Project Library API clients can send a registered project folder UUID in
`target`. Package responses include `installedFolderId` when S.E.E. can resolve
the installation folder. Use that ID for updates, reinstalls, and removal.
Package manifests continue to use portable, relative file destinations.

## Running Stack workflows

The current workflow packages require **S.E.E. engine v2**. The [workflow content](public/schema/workflow.schema.json) declares `"engine_version": 2` beside `steps`. This number is independent of the package version and the [saved revision](public/schema/workflow-definition.schema.json). Transfer older or unversioned definitions to a new revision before running them. A definition that requires a newer engine needs a S.E.E. update.

In [Work a story](packages/work-a-story/3.0.0/definition.json), `next_steps` connects the normal sequence. If `verify_story` rejects completion, `correct_story` handles the failure and retries from `saved_story` to read the corrected record. The workflow allows one correction within two hours of the initial attempt.

Agent workflows use the selected prompt-capable command in a registered working folder. **Run project check** uses a prompt-free command. Its packaged default runs `mise run quality`. Select your project's quality command at launch for another toolchain. The Git commands require Git, and **Artifact digest** requires OpenSSL. Publication and upgrade inputs identify the project's verification procedure and the fixture to exercise.

The specialized Stacks use four project-scoped MCP reads. `command_readiness_get` audits a command for a registered folder. `folder_agent_context_get` lists folder instructions and skill sources. `execution_activity_get` pages through a run or task transcript. `project_activity_list` returns retained log events in a reporting window, with coverage and a continuation offset. These tools ship with the application.

The starter command packages use `codex`, `claude`, and `agent`. Install the CLI on
the machine running S.E.E. and put its directory on the server process's PATH.
In **Application Settings**, under **Command execution**, add its exact executable
name to **Allowed binaries** if it is missing.

These commands use the CLI's configured model and permissions. Set up S.E.E.
MCP in the CLI before running workflows that ask the agent to use store tools.
To override the model for a run, pass `["--model", "<model>"]` in `extra_args`. When updating an
existing command, move any `model` or `cursor_model` overrides to that field.

## Repository layout

- `catalog.json` contains the package entries and their install maps.
- `packages/` holds versioned payloads and package metadata.
- `public/schema/` holds the JSON schemas used by published packages and schema references.
- `../app/library_catalog_tool/` validates and generates the catalog, harvests project
  payloads, and checks the Pages artifact in the application Cargo workspace.
- `scripts/stacks.json` and `scripts/bundles.json` hold marketplace and bundle data.

## Local development

Use the pinned Rust and Nextest tools from the sibling `../app` checkout.
Library commands reuse its shared test profile build and pass this repository as
the content root.

```sh
mise run validate          # Read-only catalog and payload validation
mise run catalog           # Regenerate catalog.json
mise run harvest           # Refresh packages opted into project import
mise run discover-bundles  # Print bundle IDs and member edges
mise run build             # Validate and stage the Pages artifact
mise run site-smoke-pages  # Check staged catalog and package URLs
```

To add a package, place its versioned payload and `s_e_e_package.json` in `packages/`, add its file map to `catalog.json`, then run `mise run catalog`. Stack membership lives in `scripts/stacks.json`.

The Starter payloads are maintained here. For a project-maintained package, set `harvestFromProject` to `true` in its package metadata. Harvest copies the project's declared install paths into that package's existing file map.

### Optional upgrade offers

A Stack in `scripts/stacks.json` may declare `upgrades`. Each offer names its publisher, price, additions, update terms, and HTTPS publisher page. Use `sharedPackageIds` for packages the user may already have. Review the fields in [the catalog schema](public/schema/catalog.schema.json).

An organization-specific catalog can set `includedStackId` when its publisher already grants access to that Stack. The target must be a different Stack supplied by the same source. Deliver protected catalogs and payloads through the publisher's access controls. The comparison links to the included Stack or to the publisher's offer page. A package update never triggers a purchase.

## GitHub Pages

The Pages workflow publishes `LICENSE`, `catalog.json`, `packages/`, and machine-readable
schemas from `target/pages-artifact`.

## License

Proprietary. Copyright (c) 2026 Garunski LLC. All rights reserved. See [LICENSE](LICENSE).

Catalog entries use `LicenseRef-SEE-Proprietary` to identify these terms.
Use, modification, or redistribution requires prior written authorization.

Users are responsible for reviewing AI output and for commands, automation,
permissions, security, backups, data sharing, and provider charges. See [LICENSE](LICENSE)
for the user-responsibility, warranty, and liability terms covering Garunski LLC
and its owners, staff, contributors, and agents, subject to applicable law.

The contractual terms require express acceptance in a separate written or
electronic agreement identifying the applicable license version. Publication
of this notice alone does not establish a user's agreement to those terms.

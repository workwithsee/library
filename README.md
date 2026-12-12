# S.E.E. Official Library

The Official Library offers one Stack, **Complete S.E.E. Starter**. Install the Stack during project setup or choose individual packages from the Library.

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

## Agent commands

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

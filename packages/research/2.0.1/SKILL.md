---
name: research
description: Create source-backed research documents, pages and sections in S.E.E. Research.
---

# Research

Search by distinctive subject and outcome, filtering for Research or decisions when appropriate. Read the relevant sections and check their sources. Separate current findings from historical and illustrative material. Reformulate with terms from results only for missing, conflicting or outdated evidence. Stop when the question is supported.

Use the Research document, page and section tools for the selected project. Start with the question, audience and available evidence. Inspect existing research before choosing a new research_id. When revising, read the affected records and preserve supplied Markdown and source references.

Use knowledge_research_create for the document's title, short description, tags and Markdown introduction. Group related findings into pages. Each page owns its sources. Read the current list with knowledge_research_sources_get, then use knowledge_research_sources_put with the page_token to save the merged list of source ids, titles and links. Use knowledge_research_section_create or knowledge_research_section_put for the Markdown and evidence that cites those page-local source ids. Keep unsupported conclusions and unanswered questions explicit.

Link a claim in the section body to its evidence, for example `[Observed result](#observed-result)`. Give the section evidence entry the matching id `observed-result` and list its page-local source ids.

Use the token requested by each operation. After a stale write, reread that scope and reconcile it before retrying. Read the saved document, changed pages, sections and sources. Run knowledge_research_validate and report its diagnostics alongside the document id and findings.

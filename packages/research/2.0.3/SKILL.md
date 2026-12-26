---
name: research
description: Create source-backed research documents, pages and sections in S.E.E. Research.
---

# Research

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

Cite the relevant section and its sources. Use source availability from knowledge_research_section_get. Preserve a recorded finding and flag unavailable primary evidence. Link related decisions and current guidance.

Use the Research document, page and section tools for the selected project. Start with the question, audience and available evidence. Inspect existing research before choosing a new research_id. When revising, read the affected records and preserve supplied Markdown and source references.

Use knowledge_research_create for the document's title, short description, tags and Markdown introduction. Group related findings into pages. Each page owns its sources. Read the current list with knowledge_research_sources_get, then use knowledge_research_sources_put with the page_token to save the merged list of source ids, titles and links. Use knowledge_research_section_create or knowledge_research_section_put for the Markdown and evidence that cites those page-local source ids. Keep unsupported conclusions and unanswered questions explicit.

Link a claim in the section body to its evidence, for example `[Observed result](#observed-result)`. Give the section evidence entry the matching id `observed-result` and list its page-local source ids.

Use the token requested by each operation. After a stale write, reread that scope and reconcile it before retrying. Read the saved document, changed pages, sections and sources. Run knowledge_research_validate and report its diagnostics alongside the document id and findings.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

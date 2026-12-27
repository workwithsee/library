---
name: knowledge
description: Capture drafts, write project documents and record decisions in S.E.E. Knowledge.
---

# Knowledge

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims.

Link Help by stable topic (help:topic) and Research by section (research:document/page/section). Use related: tags for work IDs and record links. Tag guidance current, proposal, historical or superseded and identify a replacement with replaced-by: when superseded. Preserve accepted decisions. Keep user procedures in Help and project guidance in Knowledge.

Use the record type the user selected. A draft preserves an idea or source text in the author's words. A project document gives readers the explanation they will need later. A decision records a choice already made, its context, rationale and consequences.

For a draft use knowledge_draft_create with raw_text. For a document use knowledge_doc_create with its title and body. For a decision use knowledge_decision_create and include considered alternatives when supplied. Track open questions explicitly. Attribute quotations and preserve source or project record references that support the content.

For a new decision, use the choice and any supplied context to write one or more short, plain-text yes or no questions. Each question should identify a request that could need the decision. Preserve explicit scope restrictions, including named repositories. For example, ask "Does the request add a new application to the billing repository?" when the choice applies only to new applications there.

Use the request alone to judge whether a question can be answered. Avoid a separate question for each engineering limit, requests for proof of compliance and answers to the questions. Do not inspect or transmit repository contents. Keep unresolved product choices separate from the agreed decision and its applicability questions.

Include the ordered list as applicability_questions in the initial knowledge_decision_create call. Fetch the decision by its returned ID with knowledge_decision_get and compare the saved list with the submitted questions in order. Report any discrepancy.

When the scope changes, review the questions and submit any necessary replacements in the same knowledge_decision_put call. Verify the saved list by ID. For unrelated edits, omit applicability_questions to preserve the existing list.

For revisions, fetch the existing record by id and use its latest conflict_token on the matching put operation. Read the saved draft, document or decision with its matching get tool and return its id and title.

Discover authorized tools, resources, templates and prompts from current listings. Use registered names and URIs. Use prompt_list IDs for prompt_get and project.mcp_name for MCP prompts. Refresh discovery on a miss. Read the complete tools/list inputSchema including variants for uncertain or rejected arguments and correct the call.

Allow three corrections after the original attempt per operation, including across continuations. Honor backoff. Stop immediately for denial, cancellation, deadlines or explicit stops. Reconcile conflicts against the latest record and token. Read back uncertain writes and retry only confirmed missing effects. Stop if the outcome remains uncertain. Report genuinely missing evidence or exhausted corrections with the operation, original error, discovery, attempts and remaining blocker.

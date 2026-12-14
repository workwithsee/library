---
name: knowledge
description: Capture drafts, write project documents and record decisions in S.E.E. Knowledge.
---

# Knowledge

Use relevant supplied reads first and search only for gaps. Current Help via help_get covers product usage. Accepted decisions and specifications establish intent, Research explains rationale and concise work records show acceptance evidence. Stop when supported. Inspect source and tests for implementation, independent verification or unresolved claims. Never retry unavailable evidence.

Link Help by stable topic (help:topic) and Research by section (research:document/page/section). Use related: tags for work IDs and record links. Tag guidance current, proposal, historical or superseded and identify a replacement with replaced-by: when superseded. Preserve accepted decisions. Keep user procedures in Help and project guidance in Knowledge.

Use the record type the user selected. A draft preserves an idea or source text in the author's words. A project document gives readers the explanation they will need later. A decision records a choice already made, its context, rationale and consequences.

For a draft use knowledge_draft_create with raw_text. For a document use knowledge_doc_create with its title and body. For a decision use knowledge_decision_create and include considered alternatives when supplied. Track open questions explicitly. Attribute quotations and preserve source or project record references that support the content.

For revisions, fetch the existing record by id and use its latest conflict_token on the matching put operation. Read the saved draft, document or decision with its matching get tool and return its id and title.

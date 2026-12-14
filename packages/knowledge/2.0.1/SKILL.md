---
name: knowledge
description: Capture drafts, write project documents and record decisions in S.E.E. Knowledge.
---

# Knowledge

Before writing, search for the subject and intended outcome. Use specifications and decisions for agreements, decisions and Research for rationale, and current guides for procedures. Verify the authoritative record and its lifecycle. Stop once the requested facts are supported. Use discovered terminology to resolve gaps. Mark outdated or illustrative material clearly, add useful tags and link recurring procedures from the index.

Use the record type the user selected. A draft preserves an idea or source text in the author's words. A project document gives readers the explanation they will need later. A decision records a choice already made, its context, rationale and consequences.

For a draft use knowledge_draft_create with raw_text. For a document use knowledge_doc_create with its title and body. For a decision use knowledge_decision_create and include considered alternatives when supplied. Track open questions explicitly. Attribute quotations and preserve source or project record references that support the content.

For revisions, fetch the existing record by id and use its latest conflict_token on the matching put operation. Read the saved draft, document or decision with its matching get tool and return its id and title.

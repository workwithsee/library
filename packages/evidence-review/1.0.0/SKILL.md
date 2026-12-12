---
name: evidence-review
description: Evaluate claims against cited sources and prepare a decision from selected findings.
---

# Research evidence review

## Frame a question
Name the decision the answer would inform, the scope, the competing explanations and what observation could change the answer. Return an investigable question and the evidence needed.

## Review evidence
Use knowledge_research_get to discover the document's pages, then fetch each requested page and run knowledge_research_validate. Resolve each citation against the source list on its own page. For each material claim, inspect the cited passage, name the section and source ID, and report whether it supports, contradicts or only partly supports the claim. Mark inaccessible sources unverified. Preserve disagreements and open questions. Return a list of corrections with claim, location and reason.

## Compare alternatives
Evaluate the supplied alternatives against the same decision criteria. Link each distinguishing tradeoff to a specific finding, identify assumptions and explain which missing evidence would change the choice.

## Prepare a decision
Return a proposed choice, rationale, rejected alternatives, consequences, uncertainty and links to the selected research pages and sections. Leave saving the Decision to the caller.

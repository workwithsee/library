---
name: plan-review
description: Check story ownership, ordering and acceptance evidence before repairing selected records.
---

# Planning review

## Plan from a document
Read the referenced document and related decisions. Search current stories and milestone members for overlapping deliverables. For each proposed outcome, name its owning folder, prerequisites, observable acceptance evidence and existing story to reuse, if any. Order prerequisite work before its consumers. Return a proposal with source references.

## Review a saved plan
Read the milestone, its member records and each referenced dependency. Check for cycles, missing prerequisites, overlapping ownership, unsupported assumptions, and criteria whose evidence cannot be produced in the assigned folder. Separate story criteria from checks that require the combined milestone. Return findings keyed to record and criterion, with a suggested edit and reason.

## Apply selected repairs
Interpret the supplied selection as explicit record IDs and edits. Reread each target and its conflict token, verify the stated problem still exists, and use the narrowest available update. Recheck dependencies before changing an edge. On conflict reread and reconcile, skipping edits that no longer match. Read back each affected record. Report applied, already satisfied, skipped and failed edits so a partial run can be resumed.

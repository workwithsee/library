---
name: milestone-evidence
description: Reconcile saved milestone criteria with story, execution and project-level evidence.
---

# Milestone completion review

## Review milestone completion
Read the saved milestone, all member story IDs and statuses, unchecked criteria and referenced runs. Use execution_get or execution_activity_get to inspect the outcome of each cited run. For each milestone criterion identify whether it is satisfied, open or unverifiable, with the evidence and its scope. Distinguish passing focused checks, a passing project gate and activation on the intended system. Return outstanding work even when every member is Done. This review leaves the milestone status and criteria untouched.

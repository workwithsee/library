---
name: project-briefing
description: Prepare a time-bounded milestone update, blocker report or handoff with traceable evidence.
---

# Project briefing

## Prepare a briefing
For Git history, pin HEAD and pass the requested time bounds, pinned commit and page offset to the git-history command as separate history_args. Advance --skip by the number of returned commits until the window is exhausted. Use project_activity_list.next_offset to continue the project event query with its original cutoff.

Resolve the project, requested scope and reporting window with explicit timezone and cutoff. Gather saved story and milestone status, related Decisions and execution outcomes. Use project_activity_list to page through retained changes and use Git history to identify commits in the window for selected repositories. Distinguish historical events with timestamps from current snapshots. Report incomplete historical coverage. For a milestone update, summarize outcomes and remaining criteria. For blockers, identify affected work, last attempt and missing dependency. For a handoff, give the last verified revision or run and the exact place to resume. Cite record IDs, execution IDs and commit IDs alongside claims. Return the briefing as the run output. If the caller separately requests persistence, reuse the existing Doc for that scope and cutoff.

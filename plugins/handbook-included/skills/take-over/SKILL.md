---
name: take-over
description: Catch someone up on a project or workstream in Handbook Included, or brief them to take over a colleague's work, from the team's journal entries. Use when the person says take over, pick up from, cover for, catch me up on a project, where does this stand, or what happened with an investigation.
---

# Take over or catch up on a project

The briefing is built on demand from the workstream journals and is never
saved as a page.

1. **Find the work.** Use `list_workstreams(space_id)` for the project, or
   `search_pages` if they name a topic. For "take over from M", pick the
   workstreams M owns.
2. **Read it.** Call `get_entries(page_id)` for each workstream (add
   `since=<date>` for "since Monday"). Superseded entries are left out by
   default: say how many were left out, and read them with
   `include_superseded=true` only when tracing how things changed.
3. **Brief, in this order:**
   - what the workstream is for and who has worked on it
   - where it stands now: current findings and decisions, each with its link
   - open questions, and who they are asked of
   - suggested next steps, drawn from the latest entries (say they are
     suggestions)
4. **Trace on request.** For "how did we get here", follow `supersedes`,
   `superseded_by`, `answers` and `linked_from` in time order, and use
   `backlinks` on a page or entry to find related work elsewhere.
5. **Hand over only on a yes.** Offer to make them the owner with
   `set_workstream(page_id, owner_email)`, and do it only if they agree.

Only what the person can open is shown to them: don't guess at entries or
pages that aren't returned.

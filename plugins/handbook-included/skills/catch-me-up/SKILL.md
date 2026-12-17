---
name: catch-me-up
description: Summarise what changed in the Handbook Included handbook since the person's last visit, followed pages first. Use when they ask what's new, what changed, to catch up, or at the start of a working session if they like that.
---

# Catch me up

1. Call `whats_new` (pass `following_only: true` if the person asks only about
   what they follow).
2. If `count` is 0, say "Nothing changed in the handbook since your last
   visit." and stop.
3. Otherwise write a short summary:
   - Followed pages first, then the rest grouped by space.
   - One line per page: title, who changed it, when (relative, like
     "yesterday"), and what changed in one sentence. Get that sentence from
     `page_changes` (it returns a diff, or the whole text for a new page). Read
     the diff; don't describe its format.
   - For more than about ten pages, detail the followed ones and the five most
     recent, then say how many more changed and offer the rest.
4. If a change matters to the work in front of you (for example a deploy step
   or an API rule changed), say so plainly.
5. Ask whether to mark everything as read. Call `mark_all_read` only when the
   person says yes.

Offer `follow` when the person cares about a page or space ("follow the
Deploys space?"), and only call it when they agree.

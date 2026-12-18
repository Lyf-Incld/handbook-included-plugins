---
name: share-or-promote
description: Share a Handbook Included brain with a colleague, or promote a note from a brain into the team handbook. Use when the person says share my notes, give someone access to my brain, publish this note, or move this into the handbook.
---

# Share a brain or promote a note

These two do different things. Check which one the person means.

- **Share**: a colleague can read (or edit) the whole brain. The notes stay
  notes; they don't become handbook content.
- **Promote**: one note becomes a handbook page that everyone with access to
  that space can read, with the history and audit trail of a handbook page.

## Share a brain

1. `list_brains` to find the `brain_id` (the person must own it or have write
   access).
2. Confirm who and what: "Share your brain '<name>' with <email>, read only?"
   Everything in that brain becomes visible to them, so wait for a yes.
3. `share_brain(brain_id, email, access="read")`, or `"write"` if asked.

## Promote a note to the handbook

1. Find the note: `search_pages(query, include_brains=true)` or the page the
   person names, then `read_page`.
2. Search the handbook (without brains) for an existing page on the topic. If
   one exists, offer to merge the note into it with `update_page` instead.
3. Tidy the note for a team audience: remove personal asides, "I"/"my", half
   finished thoughts, secrets and anything about other people that isn't
   meant to be shared, and match the workspace's writing conventions. Show the person the cleaned
   text or a summary of the edits if you changed more than wording.
4. Choose the space and parent (`list_spaces`, `list_pages`), and confirm:
   "Promote '<title>' to <space> / <parent>?"
5. `promote_to_handbook(page_id, space_id, parent_id)`. If you tidied the
   text, save it to the note with `update_page` first so the promoted page
   carries the cleaned version.
6. Reply with the new handbook page's title and link.

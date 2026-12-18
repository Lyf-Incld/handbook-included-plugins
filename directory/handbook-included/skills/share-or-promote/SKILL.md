---
name: share-or-promote
description: Share a Handbook Included brain with a colleague, or promote a note from a brain into the team handbook. Use when the person says share my notes, give someone access to my brain, publish this note, or move this into the handbook.
---

# Share a brain, move a note or promote it

These do different things. Check which one the person means.

- **Share**: a colleague can read (or edit) the whole brain. The notes stay
  notes; they don't become handbook content.
- **Move to a team brain**: one note (with its subpages) leaves the person's
  own brain for a team brain, where everyone the team brain is shared with
  can read it. It stays a note.
- **Promote**: one note becomes a handbook page that everyone with access to
  that space can read, with the history and audit trail of a handbook page.

## Share a brain

1. `list_brains` to find the `brain_id` (the person must own it or have write
   access).
2. Confirm who and what: "Share your brain '<name>' with <email>, read only?"
   Everything in that brain becomes visible to them, so wait for a yes.
3. `share_brain(brain_id, email, access="read")`, or `"write"` if asked.

## Move a note to a team brain

1. Find the note (`search_pages(query, include_brains=true)` or the page the
   person names) and `read_page` it for its version.
2. `list_brains` and pick the team brain; the person needs `write` access.
   If there is none, offer to share their brain instead.
3. Confirm: "Move '<title>' and its subpages to <team brain>? Everyone it is
   shared with can then read them." Wait for a yes.
4. `move_page(page_id, space_id=<team brain id>, base_version)`. Reply with
   the note's title and where it went.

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

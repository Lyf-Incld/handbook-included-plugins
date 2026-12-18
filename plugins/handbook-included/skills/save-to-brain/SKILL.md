---
name: save-to-brain
description: Save a note, learning, snippet, decision or summary of this session to the person's Handbook Included brain (their private second brain, kept apart from the team handbook). Use when they say remember this, save this, note this down, add to my brain, or keep this for later.
---

# Save to my brain

A brain is a private notes space in Handbook Included: personal by default, or a
team brain the person shares with others. It is kept apart from the handbook,
so saving there never publishes anything to the team.

1. Decide what to save. Write it so it makes sense in six months without
   this conversation: a clear title, a one-line summary, then the details
   (the problem, what worked, the exact commands or code, links to the repo,
   issue or handbook pages). Leave out secrets and tokens.
2. Pick the brain. Call `list_brains`. If the person has only their own brain,
   or the note is clearly personal, use it: `save_to_brain(title, markdown)`
   without `brain_id`. If they can write to a team brain and the note is about
   that team's work, ask once: "Your brain, or <team brain>?" Then pass that
   `brain_id`. If they name a brain, use it without asking.
3. Avoid duplicates: if they are adding to a topic they saved before, search
   with `search_pages(query, include_brains=true)`, then `read_page` and
   `update_page` that note (with its `base_version`) instead of saving a new
   one.
4. Confirm in one line with the note's title and where it went ("Saved to your
   brain: ..."). Don't paste the whole note back.

Nothing in a brain is visible to the team until the person shares the brain or
promotes the note (see `share-or-promote`).

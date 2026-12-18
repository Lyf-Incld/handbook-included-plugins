---
name: write-page
description: Create or update a page in the Handbook Included handbook safely, for example documenting code, a runbook, an ADR, a how-to or meeting decisions. Use whenever the person asks to write, document, add, fix or update something in the handbook.
---

# Write or update a handbook page

Everything you write is saved as the person who connected you, with a version
and an audit entry. Write as carefully as a colleague would.

## Before writing

1. Check the workspace's writing conventions with `get_guidelines` (tone,
   templates, where pages go) and match them. If `agents_may_write` is false, an Admin has set agents
   to read-only: don't try to write; draft the text in the chat instead so the
   person can paste it.
2. Search with `search_pages` for an existing page on the topic. Prefer
   updating a good existing page to creating a near duplicate. If two pages
   overlap, say so and ask which one to keep.
3. Choose the place: `list_spaces`, then `list_pages(space_id)` to find a
   sensible parent. If nothing fits, suggest a location and ask before
   creating a space with `create_space` (visibility is required: "workspace",
   "restricted" or "public"; never pick "public" unless asked).

## Creating

- `create_page(space_id, title, markdown, parent_id)`. Use Markdown: headings,
  lists, GitHub tables, fenced code blocks with a language, links.
- Don't repeat the title as a first `# Heading`.
- Images: create the page first, then `upload_image(page_id, data_base64,
  alt)` and put the returned Markdown into the page with `update_page`.
- Link to other handbook pages rather than copying their content.

## Updating

1. `read_page(page_id)` and note its `version`.
2. Change only what you were asked to change. Keep the author's structure and
   wording elsewhere.
3. `update_page(page_id, base_version=<that version>, markdown=..., message=
   "<one line saying what changed and why>")`. Set `minor: true` only for
   typo or formatting fixes, so readers aren't told the page changed.
4. On a version conflict, someone edited the page meanwhile: read it again,
   reapply your change on the new text, and retry with the new version. Never
   overwrite their edit. An error saying "read-only" means agents can't write
   in this workspace: stop and hand the person the text instead.

## Documenting code from this repository

- Write for a teammate who hasn't read the code: what it is for, how to run
  it, how to change it safely, and where it lives (repo path, not line
  numbers that will drift).
- Copy commands exactly. Never put secrets, tokens, internal hostnames that
  aren't already documented, or customer data into a page.

## After

Tell the person the page title and link (`https://hbk.lyfincld.com/app/pages/<page_id>`), and what you changed in one line.
To undo a mistake, `archive_page` (reversible with `restore_page`); agents
cannot delete pages.

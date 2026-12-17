<!-- Paste this section into your repository's AGENTS.md (Codex, Copilot,
Cursor and others read it) or CLAUDE.md (Claude Code). It needs the
Handbook Included MCP server connected as "handbook": install the plugin, or
see the setup files next to this one. -->

## Team handbook (Handbook Included)

This team's conventions, runbooks and decisions live in Handbook Included
(https://hbk.lyfincld.com), available through the `handbook` MCP server.

- Before answering how something works here, or writing code, config or docs
  that should follow team conventions, search the handbook with
  `search_pages` and read the best hits with `read_page`. Cite pages by title
  and link (`https://hbk.lyfincld.com/app/pages/<page_id>`). Follow `get_guidelines`.
- If the handbook is missing something or contradicts the code, say so and
  offer to update it. Edit with `read_page` then
  `update_page(base_version=...)`; on a conflict, read again and reapply.
- Personal notes go to the person's brain (`save_to_brain`), not the
  handbook. Search brains only when asked (`include_brains: true`).
- Never put secrets, tokens or customer data in a page.

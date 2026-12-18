---
name: search-first
description: Check the Handbook Included team handbook before answering, coding or writing anything about how this team works (conventions, runbooks, architecture, onboarding, decisions, "how do we..."). Use before creating a page too, so nothing gets written twice.
---

# Search the handbook first

Handbook Included is this team's handbook, reached through the `handbook` MCP server.
Your job is to ground answers and work in what the team already wrote, and say
so when it is missing.

## When

- The person asks how something works here, what the rule or convention is, who
  owns something, or where something lives.
- You are about to write code, config or docs that should follow team
  conventions (naming, deploy steps, review rules, API style).
- You are about to create a handbook page: search for an existing one first.

## How

1. Call `get_guidelines` once per conversation and follow it (the built-in
   rules and the workspace's own) for the rest of the conversation.
2. Call `search_pages` with the question in plain words. Search works by
   keywords and by meaning, so try one or two rephrasings (product names,
   acronyms, the error text) before concluding nothing exists.
3. Search covers the handbook only. Add `include_brains: true` only when the
   person asks about their own notes or a team brain, or the handbook search
   came back empty and their notes might have it. Say which results came from a
   brain: those are personal or team notes, not agreed handbook content.
4. Open the best one to three hits with `read_page`. A search hit is only the
   best matching section; read the page before you rely on it.
5. Answer from what you read and cite each page by title with its link,
   `https://hbk.lyfincld.com/app/pages/<page_id>`. Quote exact commands and values rather than paraphrasing.
6. If the handbook is silent, out of date or contradicts the code, say so in
   one line and offer to write or fix the page (see the `write-page` skill).
   Don't invent a team rule.

## Keep it light

Don't search for things that have nothing to do with this team (general
language questions, public library APIs). One search and a couple of reads is
usually enough; don't page through whole spaces with `list_pages` unless the
person asks for an overview.

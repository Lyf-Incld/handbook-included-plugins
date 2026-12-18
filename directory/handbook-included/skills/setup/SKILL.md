---
name: setup
description: Set up and explain the Handbook Included plugin. Use when the person asks how to use Handbook Included, what this plugin does, to set it up or connect it, or when a Handbook Included tool fails because it isn't connected.
---

# Set up Handbook Included and show how to use it

## 1. Check the connection

Call `get_guidelines`. If it works, say it's connected (and read the rules).
If the tools are missing or sign-in fails, explain for this client:

- **Claude (claude.ai, desktop app, Cowork):** open Customize > Plugins, open
  Handbook Included, go to its **Connectors** tab and connect `handbook`. If
  the plugin isn't added yet: Customize > Plugins > **Discover** (once it's in
  the Claude directory), or **Add > Add marketplace** with
  `Lyf-Incld/handbook-included-plugins`.
- **Claude Code:** run `/mcp`, pick `handbook`, and sign in in the browser.
- **Codex:** run `codex mcp login handbook`.
- **VS Code (Copilot):** start any Handbook Included tool; VS Code opens the browser
  to sign in.
- **Anything else:** add the remote MCP server `https://hbk.lyfincld.com/mcp` and sign in.

On the sign-in page they pick the workspace. If `agents_may_write` is false,
an Admin has made agents read-only: say so.

## 2. Explain what it does, with one example each

Keep it to these lines:

- **Search first:** "How do we deploy the API?" checks the handbook and cites pages.
- **Catch me up:** "What changed this week?"
- **Write a page:** "Document this module in the Engineering space."
- **Save to my brain:** "Remember this fix." (private notes)
- **Share or promote:** "Move my note on retries into the handbook."
- **Import a site:** "Import our Google Site."
- **Dev records:** "Where was I?" / "Hand off." Keeps a handoff for each branch
  and offers to save decisions.
- **Add to project:** "Log this finding on the migration workstream." (shared
  team memory: findings, decisions, questions, notes)
- **Take over:** "Catch me up on Acme rollout" / "Take over M's work."

## 3. Turn on handoffs for this repo

Say what is already on for this client:

- **Claude Code, installed from GitHub:** the plugin's start-of-session hook
  already reminds you to read the branch's handoff. Nothing to do.
- **Claude Code, installed from the Claude directory:** directory plugins carry
  no hooks, so treat it like the other clients below.
- **Other clients** (Codex, Copilot, Cursor): nothing runs on its own, so the
  reliable trigger is a short rule in the repo.

Then offer to add this to the repository's `AGENTS.md` (or `CLAUDE.md` for
Claude Code users), creating the file if needed. Show the exact text, and write
it only after the person says yes, since it changes the repo for the whole team:

```
## Handoffs (Handbook Included)
At the start of a coding session, call get_handoff for this repo and branch.
When you finish substantial work, call save_record with kind "handoff".
```

## 4. Optional

Offer to `follow` the spaces they care about, so `catch-me-up` shows those first.

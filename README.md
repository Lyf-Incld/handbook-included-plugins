# Handbook Included for coding agents

[Handbook Included](https://www.lyfincld.com/handbook-included) · [Open the app](https://hbk.lyfincld.com)

Use your Handbook Included handbook and second brain from Claude Code, Codex,
VS Code (GitHub Copilot) and other agents. The plugin connects the
Handbook Included MCP server (https://hbk.lyfincld.com/mcp) and adds skills:

| Skill | What it does |
| --- | --- |
| `search-first` | Checks the handbook before answering or writing code that should follow team conventions, and cites the pages it used |
| `catch-me-up` | Summarises what changed since your last visit, followed pages first |
| `write-page` | Creates or updates a page safely: searches for duplicates, follows your workspace guidelines, never overwrites someone else's edit |
| `save-to-brain` | Saves a note, snippet or decision to your private brain |
| `share-or-promote` | Shares a brain with a colleague, or promotes a note into the handbook |
| `import-a-site` | Moves a whole site (Google Sites, Confluence, Notion, a docs folder) in with the bulk importer: build the ZIP, dry run, import |
| `dev-records` | Coding sessions: reads the last handoff for your repo and branch at the start, writes one after substantial work, and offers a decision record (ADR) when you pick between options. Saved to your private Dev log |
| `add-to-project` | Adds a finding, decision, question or note to a project workstream's journal (shared team memory), linked to what it updates or answers |
| `take-over` | Catches you up on a project or briefs you to take over someone's work, from the journal entries, with links |
| `setup` | How to use this plugin: checks the connection, lists what each skill does, and (only if you say yes) adds handoff lines to your repo's `AGENTS.md` or `CLAUDE.md` |

## Getting started

1. Install the plugin for your agent (below) and sign in once.
2. Ask your agent "set up Handbook Included" or run the `setup` skill. It checks
   the connection and shows what you can ask for.
3. Work as usual. In a git repo, the agent picks up the last handoff for your
   branch and leaves a new one when it finishes something substantial. In
   Claude Code a start-of-session hook reminds it; in other agents, `setup`
   can add two lines to `AGENTS.md` that do the same.

Your Dev log is private: not even workspace Owners or Admins can open it. When
something is worth sharing, the agent offers to summarise it into a team brain.

You sign in once in the browser. The agent then acts as you and sees only what
you can see; every change is versioned and shows in the audit log as made by
an agent on your behalf. Disconnect it any time in Handbook Included under
Settings, Agents.

## Claude Code

```
/plugin marketplace add Lyf-Incld/handbook-included-plugins
/plugin install handbook-included@handbook-included
```

Run `/mcp`, pick `handbook` and sign in. Skills show as
`/handbook-included:catch-me-up` and so on, and Claude also uses them on its own.
The plugin includes a SessionStart hook that reminds Claude to read your
handoff in a git repo; it prints nothing elsewhere.

Without the plugin (MCP only):
`claude mcp add --transport http handbook https://hbk.lyfincld.com/mcp`

## Codex

```
codex plugin marketplace add Lyf-Incld/handbook-included-plugins
```

Then install `handbook-included` from the plugin list and sign in when asked
(or run `codex mcp login handbook`).

Without the plugin (MCP only): add [setup/codex-config.toml](setup/codex-config.toml)
to `~/.codex/config.toml`, run `codex mcp login handbook`, and paste
[setup/AGENTS.md](setup/AGENTS.md) into your repository's `AGENTS.md`.

## VS Code (GitHub Copilot agent mode)

Add the marketplace in settings:

```json
"chat.plugins.marketplaces": ["Lyf-Incld/handbook-included-plugins"]
```

then run `/plugin install handbook-included@handbook-included` in Copilot chat.
VS Code opens the browser to sign in the first time a tool runs.

Without the plugin (MCP only): copy [setup/vscode-mcp.json](setup/vscode-mcp.json)
to `.vscode/mcp.json` in your project (or your user `mcp.json`), and paste
[setup/AGENTS.md](setup/AGENTS.md) into `AGENTS.md` or
`.github/copilot-instructions.md`.

## Other agents

Any client that supports remote MCP with OAuth can connect to
`https://hbk.lyfincld.com/mcp` (Streamable HTTP; it registers itself, no client id needed).
The plugin follows the [Agent Plugins 1.0](https://agent-plugins.org)
layout, so clients that support it (Cursor, Kiro and others) can install it
from this repository too.

## Permissions

On the sign-in page you approve the connection and pick the workspace (one
connection reaches one workspace). The agent can read what you can read and,
with write access, edit what you can edit. For a read-only connection, set
`scopes = ["read"]` in the Codex config, or connect with a client that asks
only for `read`. Owners and Admins can switch agent access off for the whole
workspace, and see and disconnect every connection.

[Privacy policy](https://www.lyfincld.com/handbook-included/privacy) · [Terms of service](https://www.lyfincld.com/handbook-included/terms)

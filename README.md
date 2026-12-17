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

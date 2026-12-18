#!/bin/sh
# Start-of-session reminder for the dev-records skill (Claude Code).
# Prints context for the agent; prints nothing outside a git repository.
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
branch=$(git branch --show-current 2>/dev/null)
[ -n "$branch" ] || branch=$(git rev-parse --short HEAD 2>/dev/null) || exit 0
remote=$(git remote get-url origin 2>/dev/null | sed -e 's#\.git$##' -e 's#^.*[:/]\([^/:]*/[^/]*\)$#\1#')
[ -n "$remote" ] || remote=$(basename "$(git rev-parse --show-toplevel)")
app='Handbook Included'
echo "$app dev records: repo $remote, branch $branch. Before working on code, call get_handoff for this repo and branch and summarise it briefly if there is one. When you finish substantial work, write the handoff with save_record (kind handoff). Use the dev-records skill."

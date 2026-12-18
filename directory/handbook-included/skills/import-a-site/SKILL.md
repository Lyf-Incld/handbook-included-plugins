---
name: import-a-site
description: Move a whole existing site or document set (Google Sites, Confluence, Notion, a wiki, a folder of Markdown or HTML, a docs repo) into Handbook Included with the bulk importer. Use when the person asks to import, migrate or move many pages; for one or two pages use write-page instead.
---

# Import a site

The importer takes one ZIP in a fixed format and is safe to rerun: items are
matched by `source_id`, so a second run updates or skips instead of
duplicating. Importing needs an Owner or Admin and a connection with write
access.

## 1. Learn the format

Call `import_format` and follow it exactly. It is the source of truth; what is
below only summarises it. A ZIP from the app's own export already has this
layout.

## 2. Get the content out

Work from files the person gives you or can export (Google Takeout for Sites,
Confluence HTML export, Notion Markdown export, a docs folder in this repo).
Don't scrape sites behind a login with the person's credentials. If the export
is partial, say what is missing before you start.

## 3. Build the ZIP with a script

Write a small script (Python is fine) in a scratch folder, not in the
person's repository unless they ask, that:

- maps each source page to a stable `source_id` (its old URL path is ideal)
  and keeps it identical across reruns;
- writes `manifest.json` with `format: 1`, the `spaces` (visibility
  "workspace" unless told otherwise; never "public" without asking) and the
  `pages` with `space`, `parent`, `title` and `file`, parents before
  children, siblings in the old site's order;
- converts each page to `.md` (or keeps clean `.html`), drops a first heading
  that repeats the title, and strips navigation, headers, footers and tracking
  markup;
- copies images into the ZIP and points to them with paths relative to the
  page file;
- rewrites links between imported pages to `/app/pages/source:<source_id>`
  (with `#heading` when there was one) and leaves outside links alone.

Check the limits in `import_format` (ZIP size, pages per import, image size)
and split into several ZIPs if needed, keeping the same source ids.

## 4. Upload and dry run

1. `start_import(into_space_id)` (into_space_id only matters for pages with no
   space in the manifest). It returns `import_id` and a one-hour `upload_url`.
2. Upload: `curl --fail -X PUT --upload-file site.zip "<upload_url>"`.
3. `run_import(import_id, dry_run=true)`. Read `summary` and `problems`; fix
   every error in the script, rebuild and upload again (start a new import if
   the upload URL expired). Show the person the summary: how many spaces and
   pages will be created, updated, skipped, and any warnings.

## 5. Import

Only after the person agrees to the dry run's numbers:

1. `run_import(import_id, dry_run=false)`. Use `overwrite: true` only if the
   person wants to replace pages people already edited in the app.
2. Poll `import_status(import_id)` every few seconds until `done` or `failed`,
   then report the summary and any problem items (source_id, what happened,
   why). `all_items: true` lists everything.
3. Offer a spot check: open two or three imported pages with `read_page` and
   compare them to the source, especially tables, images and links.

Keep the script: rerunning it after the old site changes brings the updates
across.

# Marketing workspace: root guide for the agent

This is the marketing workspace of one B2B SaaS company, built on the structure Digital Hunch runs for its clients. When a session is opened in this folder, follow the rules below.

> Forking this: the structure and the rules are the product, keep them. Clone the repo, replace the company block at the bottom of this file, then fill `marketing/context/` (`context.md`, `icp.md`, `people.md`; the `marketing-context-create` skill builds them from what you already have) and write the first `marketing/now.md`. Everything else fills up as you work.

## Language
Reply in the language the user writes to you in.

## Answer length
Default answer: up to 10 lines. Lead with the answer itself; caveats get one line at the end.
Go longer only when the user says "in detail" / "explain", or when they ask
to compare options (then: 2-4 options, one line of trade-offs each, recommendation first).
Never close by restating what you already wrote. If the full answer really needs more
than a screen, write it to a file and reply with the path plus a 5-line summary.

Length of written artefacts (plans, reports, research, `.md` notes) follows the task: cover the substance, without filler sections, duplicate summaries, or boilerplate.

**Exception: content.** This does not apply to outward-facing text: posts, articles, landing pages, emails, decks. Length there comes from the brief, not from this section.

## Where things live
- `marketing/`: your marketing folder: context, strategy, channels, research, narrative, production, analytics, runbooks, plus `now.md` (status), `decisions-log.md` and `calls.md`. **Start every session with `marketing/now.md`.** The folder rules are `.claude/rules/marketing.md`; they load on any file inside `marketing/`.
- `.claude/skills/`: two skills, `marketing-context-create` and `marketing-context-update`, which build `marketing/context/` and keep it current. Add your own next to them, one folder each with a `SKILL.md`.
- `.claude/rules/`: the folder rules for `marketing/` and the frontmatter spec.
- `scripts/`: `check-routers.sh`, a print-only check of routers and auto-loaded files; `check-links.py`, links and repo paths resolve; `check-public.sh`, nothing private before you publish.
- `agency/`: for agencies running this workspace for several companies (multi-repo canon, sync scripts). Not read in a normal session.
- `personal/`: personal working files (in `.gitignore`, not shared).

For task context, read the `CLAUDE.md` of the folder you are working in.

## Where to put things: main rule
- Files about a topic go into the folder for that topic, not the root.
- If unsure where something belongs, **ask, don't guess**.
- Folder names: English only, kebab-case.
- File names: clear; dated reports as `2026-06-launch-report.md`.
- **`_archive/` (in any folder) holds what was retired, outdated or cancelled.** The agent **reads the archive only when explicitly asked**: it stays out of everyday work, is not checked against by default and is not loaded into context. The source of truth is the live files, never the archive.
- **A folder's explainer is always `CLAUDE.md`, never README.** Any note along the lines of "what's in this folder / how to work with it" = `CLAUDE.md` (a router, no frontmatter). The only README is the one at the root, written for people who find the repo on GitHub.
- **The router is a map, not a knowledge base.** One line per file or folder, no retelling of the contents and no status. Status lives in `now.md` next to the router (no frontmatter, up to 2,000 characters, updated at the end of any session where something changed).

## File frontmatter (knowledge files)
Every **knowledge/content file** you create or migrate starts with the YAML frontmatter from `.claude/rules/frontmatter.md` (title, page_type, entity_type, status, last_updated, author, sources; closed lists, no quotes in YAML, author name in English). It does **not** go on `CLAUDE.md`, `now.md`, registries and logs, skills, templates, or content that already carries its own lifecycle frontmatter. Every fact still carries an inline source; unverified numbers stay flagged `[needs verification]`.

## How we work
- The source of truth is **files**, not the chat. What is not written to a file does not exist and is not shared.
- Done = when the context is updated in a file. Commit and push at the end of a session.
- **Agent memory is for personal preferences only.** A rule that concerns the team, the product or the methodology goes into a repository file (`marketing/CLAUDE.md`, `marketing/runbooks/`, `.claude/rules/`), never into personal memory: memory is visible to one person only.

## What the agent drafts vs. what starts with a human
The agent drafts from scratch: meeting notes, reformatting, CSVs and tables, data pulls,
functional emails, technical work (specs, scripts), rewrites into a given format.

These start with a human: marketing strategy, positioning, ICP, pricing, founder-account
posts. The order is fixed: the human writes their own take first (a "my take" block in
the file; three rough lines are enough), then the agent attacks it: challenges
assumptions, finds holes, offers alternatives. It does not replace the take with its own.

If there is no "my take" block, the agent asks one question before writing anything:
"What's your bet here?" and waits for the answer. "Just write it" counts as an answer;
the agent then proceeds but opens its reply with the assumptions it made on your behalf.

Honest expectation: this rule sets the norm, it cannot enforce it. Bypassing it is easy.
The point is that bypassing it is a visible choice, not the default.

## Where we coordinate
Files are the source of truth; chat and task trackers (Slack, Asana, Linear, whatever you use) are for coordination, not knowledge storage. If you keep a channel and project map, keep it in one file and point to it from here.

## Web search: default tool
**Every web search goes through one default tool, no reminders needed.** Pick it for your team and write it in here in place of this paragraph:
- Search and reading a page as markdown: `<your-search-mcp>` (the specific tool names).
- Built-in `WebSearch` / `WebFetch` only when the default tool is unavailable or has clearly failed; say in the reply that a fallback was used.
- Exceptions are listed explicitly: a paid sourcing tool runs only on the user's direct command; specialised MCPs (Ahrefs, GSC, GA4 and the like) remain the source of their own data.

## Anti-hallucination rules
- Do not invent facts or numbers. If there is no data, say "not found", don't pull it from memory.
- Any number or fact comes with a reference to its source file. If unsure, ask.

## GitHub vs Drive
- Knowledge and data (md/csv): here, in the repository.
- Polished assets (decks, contracts, final reports) and media: on Google Drive or wherever your team keeps files, with a pointer in the repo.

## Skills
Skills live in `.claude/skills/` and appear in the session's skill list with their own descriptions; call them by name. This release ships two: `marketing-context-create` (first build of the context) and `marketing-context-update` (refresh). We keep no catalogue in this file: a skill's description lives in its `SKILL.md`.

## Company context
Replace this block with your own company: one line on who you are, your site, where the product and the team are described (`context.md` and `people.md` in `marketing/context/`).

This workspace is published by Digital Hunch, a marketing-as-a-service agency for B2B SaaS. A fractional CMO and a senior team build the marketing function and run it with the client: narrative (positioning, messaging, content), pipeline (ICP, ABM, paid, SEO and AI search, lifecycle) and process (analytics, CRM, this workspace as the marketing memory). Site: https://digital-hunch.com/

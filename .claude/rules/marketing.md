---
paths:
  - "marketing/**"
---

# Marketing folder: rules

`marketing/` is your company's marketing folder. This file loads automatically on any file inside it and holds the rules; `marketing/CLAUDE.md` is only the router (what lives where).

## Reading order in a session
1. `marketing/now.md`: where we are right now: stage, topics in progress, upcoming dates, open decisions. Start here.
2. `marketing/CLAUDE.md`: the router: the folder map and operating instructions (language, terminology, the main metric).
3. Then, as the task requires: `context/` (the canon about the company and the product), `strategy/system.md` (goals and how we get there), `decisions-log.md` (the "decisions in force" table, then entries), `calls.md`.

## Where files go
- **Straight to the canonical place.** A new file goes to its folder (`channels/<channel>/reports/`, `production/<topic>/`, `research/`, ...). A file out of place gets moved, and the pointers fixed, in the same pass. Ask only when no folder fits. Text inside files is not edited during a move.
- **A launch** (a release with a ship date, T0) is one folder `production/<release-slug>/`: `plan.md` (deadlines counted from T0, who does what, release day, links to the tracker and the channel files; no task statuses and no snapshots), `brief.md`, drafts of the copy for every platform. Work inside a single channel (influencers, ads, a newsletter segment) goes to `channels/<channel>/work/`; a plan wider than one launch goes to `strategy/`.
- **Knowledge files carry frontmatter** (`context/*`, `strategy/*`, `channels/*/`, `research/*`, `narrative/*`, `production/*`, `runbooks/*`); none on the router, `now.md`, the ledger and the registers. The spec is `.claude/rules/frontmatter.md`.
- **Polished assets** (decks, contracts, final reports, media) go to Google Drive or your shared drive, with a pointer in the repo.

## What the agent maintains on its own
- **`now.md`.** At the end of any session where something changed, update it: no frontmatter, up to 2,000 characters. The router is left alone.
- **The `CLAUDE.md` router.** One line per file or folder, no retelling and no status. It changes when a file appears or moves, not when a status changes.
- **`decisions-log.md`.** Newest on top, `## YYYY-MM-DD — one-line gist`, an entry = decision + source. The header holds a "decisions in force" table. When the file exceeds 100 KB, entries older than a quarter go to `_archive/decisions-log-YYYY-MM--MM.md`.
- **`calls.md`.** A register: date · type · participants · link · "where the signal went". A call whose signal has not been routed is marked `[unprocessed]` and does not stay that way longer than a week.

## `_archive/`
Retired, outdated or cancelled material. Read only on explicit request; never checked against by default. The source of truth is the live files.

## Metrics pages and reports
Learnings on weekly metrics pages (Notion, docs, a shared sheet): one or two lines per metric, only what happened, in numbers. Methodology, reporting windows, data re-pulls, caveats about data quality and source reconciliation go into the runbook, not onto the page. Extra sections only on request.

## Skills
All skills live in `.claude/skills/` and are available from any file in `marketing/`. A skill's description lives in its `SKILL.md`; the router keeps no catalogue.

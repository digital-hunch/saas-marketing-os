---
title: Client repository — structure canon, placement rules and boundaries
page_type: process
entity_type: agency
status: canonical
last_updated: 2026-11-05
author: Digital Hunch
sources:
  - .claude/rules/marketing.md
---

# Client repository — structure canon

The same tree, without `client-info/` and `shared/`, is the `marketing/` folder at the repo root.

The full canon of the client folder `CL-‹Client›/`: tree, placement rules, boundaries between folders, rendering by maturity. The short version, which loads automatically on any client file, is `.claude/rules/marketing.md`. This file is read **on demand**: when setting up a client, when moving files around, when the placement rule isn't obvious. The inventory template for onboarding is `agency/client-inventory-template.md`.

Until 2026-11-05 all of this text lived in `.claude/rules/marketing.md` and was loaded into every client session (~6k tokens). It was moved here so the rule loads short and the reference is read when needed.

## Basic placement rules
- **New client → new repository `CL-‹Client›`** (the name is English, the `CL-` prefix is mandatory). Created private; access is granted **by name** to the people working on the project. We don't create teams per client.
- When setting up a new repository: add `.gitattributes` and `.gitignore` (a copy from any neighbouring `CL-` repository; `agency/scripts/new-client.sh` does all of this), create `CLAUDE.md` (the client router) and `now.md` (the status), and add the repository to `agency/scripts/repos.env` → `CLIENT_REPOS`.
- **Client files go only into `CL-‹Client›/`**, not into the `Workspace` wrapper and not into section repositories (`marketing` and so on).
- Polished client-facing assets (decks, contracts, final reports, media) → **Google Drive**, not the repo.
- The prefix `client-‹name›` is reserved for **client showcases** (a read-only layer that the MCP on the client's side reads, filled by the n8n publisher). These are separate repositories and are not cloned into the workspace. Don't confuse them with the working repository `CL-‹Client›`.
- **`shared/` is the source of the client showcase.** `CL-‹Client›/shared/` is the only folder from which data goes to the client: the n8n publisher assembles the client version and puts it into a separate showcase repository, which the MCP reads. **Two steps, don't mix them up:** kitchen → `shared/` is a **copy made by hand** (the original stays in the kitchen and is edited there; `shared/` holds the version approved for showing); `shared/` → showcase is assembled by the **publisher**, and that is a transformation, not a copy: it rebuilds the frontmatter, strips `sources`, rewrites links. **Rule for the agent:** by default every client document goes to the kitchen (`context/`, `strategy/`, `channels/`, `research/`, `decisions-log.md`); the agent **never writes to `shared/` on its own, only on a person's explicit instruction.** **Publication conditions (all three):** the file is in `shared/` + it's in the topic register (`shared/_index.md`) + `status: canonical` (or an `as-is` mark in the register for files without frontmatter). The `client_visible` flag is not used. **Status rule:** any substantive edit to a file in `shared/` resets `status` to `unreviewed`; only the person leading the client can set it back to `canonical`.

## Canonical structure of a client repository

```
CL-‹Client›/
├── CLAUDE.md                 # router: Asana + Google Drive folder + folder map (one line per file, no status)
│                             #   + operating instructions (language, terminology, anti-hallucination, main metric)
│                             #   + an "Active DH services" line + a pointer "presale/proposals → Sales/<client>/"
├── now.md                    # "where we are now": stage, topics in progress, upcoming dates, open decisions (≤2 KB)
│
├── context/                  # the CANON about the client (folder always present, ≥2 files)
│   ├── context.md            #   Company / Product / Positioning / Constraints, as sections
│   │                         #   (a rich client splits it: company.md · product.md · positioning.md · constraints.md)
│   ├── icp.md                #   always a separate file
│   ├── people.md             #   Client-side · DH-team · Vendors/Third-party (who is who)
│   └── master-narrative.md   #   AS NEEDED: WHAT we say: positioning, audience, proofs in full,
│                             #   when the Positioning section outgrows context.md
│
├── strategy/                 # WHY we were hired + HOW we get there
│   ├── system.md             #   ## Goals (goal + key metric + dated log of shifts)
│   │                         #   ## How  (how the machine works: channels + vendors + what the client does in-house + our part)
│   ├── hypotheses.md         #   backlog: id · hypothesis · target channel · status · link to the Learning
│   └── 2026-Q3.md            #   quarterly/project plan + KPI  →  subfolder 2026-Q3/{plan,kpi}.md once it grows
│
├── channels/                 # created AS THE WORK HAPPENS (kebab-case: google-ads · seo · crm-marketing · website · listings · resellers · …)
│   └── <channel>/
│       ├── strategy.md       #   approach + channel goals + § Learnings/Blockers (short notes)
│       ├── work/             #   specs, copy, briefs, pointers to creatives (the creatives themselves → Drive)
│       └── reports/          #   all exports/data + detailed analyses/reports for the channel (dated)
│
├── analytics/                # NOT a store (raw data lives in Google Drive)
│   ├── data-sources.md       #   pointers: Looker / Woopra / GA4 / MCP + Drive folders + plan-vs-actual + a log of sent reports
│   └── analyses/             #   written analyses + working rollups (monthly/quarterly), cross-channel / funnel only
│
├── client-info/              # AS NEEDED: original materials FROM the client (snapshots, never rewritten)
│                             #   their texts, exports, briefs, transcripts of their calls, published proofs
│                             #   at the start they serve as samples of text and tone
│
├── research/                 # AS NEEDED: qualitative intelligence
│   ├── 2026-07-*.md          #   findings (discovery synthesis, market study)
│   ├── competitors/          #   competitive research (if it grows)
│   └── instruments/          #   surveys, interview guides (reusable)
│
├── narrative/                # AS NEEDED: HOW we speak: the client's voice
│                             #   tone-of-voice.md (the brand guide, one per company) · <name>-signature-phrases.md
│                             #   (a catalogue of images, one per founder) · naming and the register of short descriptions
│                             #   the master narrative does not go here: it's canon about the client, it lives in context/
│
├── production/               # the text kitchen: AS NEEDED, when we actually write texts for the client
│   └── <topic>/              #   one topic = one folder (English kebab-case, topics, not dates)
│                             #   one task = a batch of texts for several platforms at once, so we DON'T split by channel
│                             #   flat inside, prefix in the name: brief.md · research-*.md · draft-*.md · final-*.md
│                             #   a launch = production/<release-slug>/ + plan.md (see "Launch" in the placement rules)
│
├── runbooks/                 # only for MATURE accounts: client SOPs (how we do it here)
│   ├── weekly-report.md · attribution-methodology.md · automations.md
│
├── shared/                   # the client showcase: COPIES of documents we give the client through the MCP
│   ├── _index.md             #   the topic register (topic → canonical file → mode); without it a file is not published
│   └── <doc>.md              #   a copy, not a move: the original stays in the kitchen and is edited there
│                             #   the agent never writes here on its own, only on a person's explicit instruction
│
├── decisions-log.md          # one file, the append-only master ledger of decisions
├── calls.md                  # one file, the call register (date · type · participants · Fireflies link · "where the signal went")
└── _archive/                 # retired / cancelled / duplicates / very old
```

## Placement rules

- **The agent maintains the canon, not the person.** A new file goes **straight to its canonical place**: if the canon names the place (`crm-marketing` is in the channel list, a channel report goes to its `reports/`), we don't ask and don't drop it in the client folder root. Come across a file out of place → **move it and fix the pointers in the same pass**; no separate permission is needed. The person was solving a task; the agent is responsible for the layout. We ask only when the canon names no place. The rule about moving is about structure and paths; **the text inside the files is not edited**.
- **Grow-into.** Create only what there is content for. Don't breed empty skeleton folders. The canonical form is one for everyone; the physical result scales with the client's maturity.
- **The folder meta-rule.** Create a folder when ≥2 files are expected; otherwise a single file (e.g. `calls.md`, `decisions-log.md`, `people.md`).
- **A section while it's thin.** A topic lives as a section in a shared file and **splits off into its own file when it grows**: `context.md` → gets split; `## Goals` in `system.md` → `goals.md`; "services" in `CLAUDE.md` → `services.md` (only if the scope is actively drifting). ICP is the exception, always a separate file.
- **`production/` is the text kitchen.** Sat down to write a text (a post, a thread, an article, a landing page, an email, a speech, a video script) → everything goes to `production/<topic>/`: the research gathered for that text and the drafts. One topic = one folder, split by topic, not by date (`speed-benchmark/`, not `2026-09/`); a topic is the subject of the conversation, not the format (`annual-report/`, not `blog-post-3/`).
  **Why a separate folder rather than `channels/`:** production happens **in batches: one task yields texts for several platforms at once** (a thread on X + a LinkedIn post + a blog post + an email). Spreading that batch across channels means tearing one piece of work into four folders and losing the shared research and the shared message. So **production is not split by channel**: the number of platforms in one task is the key criterion by which `production/` is set apart. Flat inside, prefix in the file name (`-v2` only for a fundamentally different attempt; git keeps the iterations):
  `brief.md` — why the text, for whom, where it goes, what should happen · `research-<what>.md` — research gathered for this text · `draft-<slug>.md` — the draft, edited in place, git keeps the history · `final-<slug>.md` — the final, if it lives in the repo. A finished topic goes to `_archive/` whole, as a folder, not pulled apart file by file. Created only for clients where we write texts.
- **A launch is one folder `production/<release-slug>/`.** A launch is a product or feature release with a ship date (T0) that texts, social, newsletter, ads and influencers converge on. The slug names what ships (`release-sdk-2-0/`, `acme-1-0-launch/`), not the date. Besides the usual `brief.md` · `research-*` · `draft-*` · `final-*`, the folder holds `plan.md`.
  `plan.md` is the launch plan: T0 and deadlines counted from it, who does what, the release-day schedule, links to the project in the client's tracker and to the launch's channel files. Task statuses live in the tracker (Linear, Asana), we don't duplicate them in `plan.md`; we don't make snapshots of the plan as separate files, git keeps the history. `brief.md` is what we're launching, for whom, the main message, the facts; if the client runs the brief in their own tracker, a snapshot goes to `client-info/` and `plan.md` links to it. Texts that go to several platforms at once (blog, email, company and team posts) live in the launch folder.
  **What's not in the launch folder.** Work that stays inside a single channel (influencer shortlists and briefs, keywords, budget and ad copy, a newsletter segment) goes to `channels/<channel>/work/`, with the launch name in the file name; `plan.md` links to it. A document wider than one launch (a release calendar, the month's content plan where the release is only one layer) goes to `strategy/`. After the release, the cross-channel analysis goes to `analytics/analyses/`, per-channel conclusions go to § Learnings in that channel's `strategy.md`, and the launch folder goes whole to `_archive/production/`. The order of launch work in the client's tracker is in `methods/product-launch-linear.md`.
- **`client-info/` holds the client's originals.** Everything that came from the client as is: their texts and pages, product exports and logs, briefs, transcripts of their own calls, published materials. Snapshots are **never rewritten or edited**; outdated → `_archive/`, never edited over. At the start of a project it's also the corpus of text and tone samples we start writing from.
- **Naming.** Folders are English kebab-case. Dated files are `YYYY-MM-*` / `YYYY-Qn`. The "current" document = the most recent by date (no `current.md` for document versions). Logs and registers are single files.
- **Status lives in `now.md`, not in the router.** The `CLAUDE.md` router is a map: one line per file or folder, no retelling of the contents and no "in progress now", so it doesn't change with every status change. `now.md` (no frontmatter, ≤2,000 characters) is updated at the end of every session where something changed: the stage, 5–7 topics in progress with a date and the next step, upcoming dates, open decisions with a link to the ledger entry. The router points to it in its first line.
- **The ledger rotates.** `decisions-log.md`: newest entries on top, heading `## YYYY-MM-DD — one-line gist`, an entry = decision + source (the reasoning stays in the working files). The header holds a "standing decisions" table (10–15 lines). When the live file passes ~100 KB, entries older than a quarter go to `_archive/decisions-log-YYYY-MM--MM.md`.
- **Deliverables → Drive, knowledge → repo.** Polished client-facing deliverables (the formatted deck or doc we send the client) go to Drive. Working analyses and reports (methodology, data, insights, next steps) go to the repo: per-channel (exports/data + analyses) → `channels/<channel>/reports/`, cross-channel / funnel → `analytics/analyses/`.
- **Frontmatter** (see the root `CLAUDE.md`): **yes** on knowledge files (`context/*`, `strategy/system.md` + plans, `channels/*/` (strategy + analyses), `analyses/*`, `research/*`, `narrative/*`, `client-info/*`, `runbooks/*`, `production/*`: drafts get `page_type: notes` + `status: draft`, research gets `notes`/`insight` + `unreviewed`). **No** on the router, the status and the registers/logs (`CLAUDE.md`, `now.md`, `decisions-log.md`, `calls.md`, `data-sources.md`, `hypotheses.md`, `shared/_index.md`). On the documents in `shared/` themselves: **yes**, the publisher looks at `status`.

## Boundaries (so there are no duplicates)

- **`context/` vs `narrative/`**: what we say (positioning, master narrative) vs how we say it (voice, register, speech catalogues, naming).
- **`context/` vs `research/`**: canon (settled) vs evidence (raw material, intelligence). Research **feeds** context: interviews → synthesis → `icp.md`.
- **`strategy/system.md` vs `channels/`**: the whole (how the channels connect into a machine + our part) vs the part (depth inside one channel).
- **`context/people.md` vs `strategy/system.md`**: **who** (names, roles, contacts) vs **how they're woven in** (which function is in-house / vendor / DH).
- **Analyses have three levels.** `§ Learnings/Blockers` (short running notes per channel) · `channels/<channel>/reports/` (exports/data + full analyses of one channel) · `analytics/analyses/` (cross-channel / the whole funnel).
- **`decisions-log.md` vs `now.md` vs `strategy/`**: the history of "how we got here" (append-only) vs today's status (short, overwritten) vs the living strategy documents. Goal shifts: the canon is in the ledger; `## Goals` holds a curated digest.
- **`production/` vs `research/` vs `channels/<channel>/`**: research and drafts for **a specific text** (as a batch, for every platform it goes to) vs **reference** research that outlives that text (phrase libraries, competitive maps, JTBD) vs the **channel strategy** and whatever lives only inside one channel (approach, goals, specs and copy tied to the platform, exports and analyses). The cut is simple: **several platforms in one task → `production/`; one channel and only that → `channels/`.** Material useful for the next text → it goes to `research/`, with a link from the topic. From `production/` into the canon (`context/`, `strategy/`) moves **the decision, not the file**. A final stays in the repo only for texts that have no home outside; polished client-facing deliverables go to Drive, and out to the client only through `shared/`.
- **`client-info/` vs `research/` vs `context/`**: their material as is (a snapshot) vs our intelligence on top of the market vs our conclusion that became canon. The movement is one-way: `client-info/` and `research/` **feed** `context/`; nothing is rewritten back.
- **`calls.md` vs `research/`**: the call register + links (a list) vs synthesis on top of them ("patterns across N calls").
- **`shared/` vs the kitchen**: the showcase (what the client sees through the MCP) vs everything else (how we got there). Not a mirror of the kitchen: only what a person has deliberately decided to show gets into `shared/`, and only as a copy. Updated the kitchen → the copy in `shared/` doesn't update itself: an edit there resets `status` to `unreviewed`; only the person leading the client can set it back to `canonical`. Rates, cost of delivery, other clients and internal discussions never end up there.
- **DH fees and rates are NOT here** → BackOffice/Finance. Contract and scope → BackOffice/Legal (as a pointer). Presale and proposals → `Sales/<client>/` (as a pointer).

## Rendering by maturity
- **Rich client:** the full tree, `context/` split, `strategy/2026-Q3/` as a subfolder.
- **Light client:** the spine is `CLAUDE.md` + `context/{context.md, icp.md, people.md}` + `strategy/system.md` + `calls.md` + `decisions-log.md`. The rest as needed.

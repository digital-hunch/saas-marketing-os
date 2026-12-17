# saas-marketing-os

A marketing workspace for one B2B SaaS company, run with Claude Code: the folder your marketing lives in, and the rules that keep it readable for an agent. Two skills ship with it: one builds your marketing context from what you already have, the other keeps it current.

Published by [Digital Hunch](https://digital-hunch.com/), a marketing-as-a-service agency for B2B SaaS. Everything here is what we run on client projects, with client data taken out.

**Status: 0.1.0.** The workspace structure and the two context skills are here. More skills are added with each release.

## Quick start

**The whole workspace** (recommended: the skills read and write the folder layout):

1. Click **Use this template** (or clone the repo) and open it in Claude Code. The root `CLAUDE.md` loads automatically.
2. Replace the company block at the bottom of `CLAUDE.md`.
3. Fill `marketing/context/` by hand, or say "create the marketing context from this intake" and let `marketing-context-create` build it.
4. Write the first `marketing/now.md`. The agent reads it first in every session.

**Only the skills**, into a repo you already have:

```
/plugin marketplace add digital-hunch/saas-marketing-os
/plugin install saas-marketing-skills@saas-marketing-os
```

Both skills write into the `marketing/` layout, so create that folder in your repo first, or clone the workspace.

Requirements: Claude Code, Python 3 for the check scripts. No other dependencies.

## What is inside

```
saas-marketing-os/
├── CLAUDE.md                # root guide the agent loads first: rules, where things live
├── marketing/               # your marketing folder, the only place that holds your data
│   ├── now.md               # status: read first in every session
│   ├── context/             # company, product, positioning, ICP, people, copy rules
│   ├── strategy/            # goals, hypotheses, quarterly plans
│   ├── channels/<channel>/  # one folder per channel you run: strategy, work, reports
│   ├── research/ narrative/ production/ analytics/ runbooks/
│   ├── decisions-log.md     # append-only ledger
│   ├── calls.md             # call registry
│   └── _archive/            # retired material, read only on request
├── .claude/
│   ├── skills/              # marketing-context-create, marketing-context-update
│   └── rules/               # marketing.md loads on any file inside marketing/; frontmatter.md is the file-header spec
├── .claude-plugin/          # plugin manifest: install the skills without the workspace
├── agency/                  # running this for several companies: canon, sync scripts
└── scripts/                 # check-routers.sh, check-links.py, check-public.sh
```

## Frontmatter

Every knowledge file in `marketing/` starts with the same YAML header. It is what lets an agent, or a new teammate, decide in two seconds what a file is, how far to trust it and how old it is, without reading the body.

```yaml
---
title: ICP card, finance ops lead
page_type: icp
entity_type: company
status: reviewed
last_updated: 2026-11-05
author: Jane Doe
sources:
  - marketing/calls.md
---
```

| Field | What it answers |
|---|---|
| `title` | what the file is |
| `page_type` | what kind of document: `case`, `icp`, `process`, `insight`, `reference`, `profile`, `plan`, `report`, `notes`, `template` |
| `entity_type`, `entity` | who it is about: your company, a competitor, a prospect, a partner |
| `status` | how far to trust it: `draft`, `unreviewed`, `reviewed`, `canonical`, `archived` |
| `confidence` | optional: `high`, `medium`, `low` |
| `last_updated` | how fresh it is |
| `author` | who to ask |
| `sources` | where the facts came from |

`page_type` and `entity_type` are closed lists, so files can be filtered and checked by a script. `status` is the field that matters most: an agent treats a `canonical` file as the source of truth and a `draft` as something to verify. The header does not go on routers (`CLAUDE.md`), `now.md`, logs, registries or skills.

Full spec and the YAML rules: [.claude/rules/frontmatter.md](.claude/rules/frontmatter.md). Both skills write this header on every file they create.

## Skills

Two skills in `.claude/skills/`. Each is a folder with a `SKILL.md`; the description there is what makes it trigger.

| Skill | What it does |
|---|---|
| `marketing-context-create` | Builds the canonical context from product docs, the site, call transcripts, interviews and analytics: `context/context.md`, `icp.md`, `people.md`, the `marketing/CLAUDE.md` router and a draft of `strategy/system.md`. Run once, on an empty `marketing/` folder. |
| `marketing-context-update` | Updates those files in place: a quarterly refresh, or when marketing enters a new phase. Works on the living parts (goals, active channels, ICP shifts, recent learnings) and leaves the stable ones alone unless asked. |

This section will grow: more skills are added with each release.

## Connectors

Connect your tools as MCP servers before you start: a session that can open the transcript, the CRM and the analytics itself skips the copy-paste step and moves several times faster. Everything still works without them, with the fallback in the last column. One server per row is enough.

| What | What we use | Alternatives | What it is used for here | Without it |
|---|---|---|---|---|
| Web search and page fetch | Keenable | Exa, Tavily, Perplexity | every research step: competitors, category, benchmarks, formats; set the default in `CLAUDE.md` | built-in search, slower and thinner |
| Call recordings and transcripts | Fireflies | Granola, Wispr Flow, Claude's own meeting notes | transcripts of discovery, sales and stakeholder calls, the main input for the context | paste the transcript |
| Product and web analytics | GA4, Google Search Console | Amplitude, PostHog | traffic, key events, queries and pages when building the context and reading results | export the report |
| ESP and CRM | Customer.io, HubSpot | Intercom, Attio, Close | lifecycle programs, segments, deliveries, deal context; connect read-only first | paste the campaign or CRM export |
| Task tracker | Linear | Asana, ClickUp, Jira, monday.com | launch and campaign projects, what shipped and when | the plan stays in the markdown files |
| Team chat | Slack | any chat with an MCP server | decisions and threads that never made it into a file, call links | paste the thread |
| Docs and files | Google Drive, Docs, Sheets | Notion, Box | briefs, decks, interview notes, report sheets | download the file |
| SEO and AI-search visibility | Ahrefs | Semrush, Searchable | keywords, competitors' pages, backlinks, how AI answers describe the category, in positioning research | export from the tool's UI |
| Ads and ABM | ZenABM, Google Ads | LinkedIn Ads CSV export (it has no official MCP) | account-level LinkedIn data, campaign results | the CSV export |

How to add a server: Claude Code's MCP docs, https://code.claude.com/docs/en/mcp. Connect read access first and add write access one tool at a time, when a task needs it.

## For agencies

`agency/` holds what you need to run this workspace for several companies: `client-structure-canon.md` (one private repository per client, shaped like `marketing/`), `client-launch/` (the onboarding protocol and templates), `scripts/` (multi-repo sync and new-client setup). Read `SECURITY.md` before the second client.

## Checks

```
bash scripts/check-routers.sh      # routers point to files that exist, auto-loaded files stay small
python3 scripts/check-links.py     # links and repo paths resolve
bash scripts/check-public.sh       # nothing private before you publish a fork
```

CI runs the same three plus script syntax and skill frontmatter on every push.

## About Digital Hunch

[Digital Hunch](https://digital-hunch.com/) is a marketing team for B2B SaaS companies at $1–20M ARR. A fractional CMO and channel specialists build the marketing function and run it with the founder. This repository is the setup we build for our clients.

### Track record

- **Xappex** (Excel connectors for HubSpot and Salesforce): yearly ARR growth went from 7% to 11.15%, with marketing at under 4% of revenue.
- **Oversecured** (B2B SaaS, security testing for mobile apps). Enterprise buyers, 6–12 month sales cycles, almost no search demand for the category. In 60 days of ABM (deal-based ICP, channel tests, LinkedIn ABM, thought leader ads, impression-to-deal analytics): $250K marketing-influenced pipeline, 563 target accounts engaged, 18 accounts in pipeline, 9 marketing-influenced deals.
- **Bluepear** (B2B SaaS startup, brand bidding monitoring for paid search). A known list of buyers, most of whom didn't yet know they had the problem. Buyer segments, target account lists, content per segment, LinkedIn ABM and Google Ads: $150K pipeline from ABM leads, 69% of companies on the target lists reached, LinkedIn ABM became the company's #2 lead channel.
- **AI inference platform** (name under NDA; developer SDKs for on-device AI). Several launches on the calendar and a small audience on X and LinkedIn. Launch narrative, team content on X and LinkedIn, creator program: 5 weeks from kickoff to launch, 202K views on product posts and threads on X, 200 developers testing the product.
- **A domain registrar:** 3× sales in the first month. Google Ads scaled 2.5× once conversion data was confirmed.

Clutch: rated 4.9.

5 years, 40+ B2B projects across the founding team.

**Rebuilding SaaS Marketing:** a podcast hosted by our co-founder Renata Zinnatullina, with founders and marketing leaders from Userpilot, ChartMogul, Product Fruits and others on how they're rebuilding marketing for the AI era.

### Want us to set it up?

We do that on client projects: we agree the access list with you, connect your tools, fill the memory from your calls and docs, and keep it current every week while we work. A fractional CMO builds the strategy on top and runs your marketing from it, with every channel traced to closed ARR.

The repository stays with you when the project ends. Your team and your AI tools keep working from the same memory.

Start with an [intro call](https://digital-hunch.com/book-a-growth-call). If there's a fit, we begin with a two-week sprint on your ICP, channels and messaging.

## License

MIT, see `LICENSE`.

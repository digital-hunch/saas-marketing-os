---
name: marketing-context-create
description: >
  Creates the canonical marketing context files for your company in marketing/ from
  what you already have (product docs, site, call transcripts, interviews, analytics):
  context/context.md (company, product, positioning, constraints), context/icp.md,
  context/people.md, the marketing/CLAUDE.md router (links, operating instructions,
  active channels) and a draft of strategy/system.md (goals and channels, in the owner's
  own words). These files are the single source of truth on the company for Claude and
  the team. Trigger on: "set up the marketing context", "create the product context",
  "create the marketing context", "context files for the company", "master context
  file", "start the marketing workspace". Use ONLY for initial creation; for updates use
  marketing-context-update.
metadata:
  version: 0.1.0
  author: Digital Hunch
---

# Marketing Context: Create

This skill builds the **marketing context** of your company so that any future Claude
session and any team member has a working understanding of the company, the product and
the market out of the box. Run it once, when the `marketing/` folder is still empty.

There is **no single master file**. The context is split the way the whole `marketing/`
folder is:

| What | Where it goes |
|---|---|
| Company, product, positioning, constraints | `marketing/context/context.md` |
| ICP and segments | `marketing/context/icp.md` |
| Who is who: the team, stakeholders, vendors | `marketing/context/people.md` |
| Links (tools you use), operating instructions, terminology, active channels | `marketing/CLAUDE.md` (router) |
| Dashboards, GA4, GSC, CRM, trackers | `marketing/analytics/data-sources.md` |
| Goals, main metric, active channels | `marketing/strategy/system.md` (`## Goals`, `## How`), a draft from the owner's own words only |

If anything about placement is unclear, read `.claude/rules/marketing.md` before writing.

---

## Step 0: Confirm scope

**First, check what already exists.** Look at `marketing/context/`:
- If `marketing/context/` does not exist, create it (`mkdir -p marketing/context`), then continue.
- If `context/context.md`, `icp.md` or `people.md` already exist with real content, **stop**:
  this skill is for initial creation only. Tell the user which files exist, show their
  `last_updated`, and switch to `marketing-context-update`.
- If only some of the three exist, create the missing ones and do not touch the existing.

Then confirm with the user:

1. **Company name**, as it should appear in the files
2. **Domain / website**, used to search across sources
3. **Active channels**, a checklist (multi-select):
   - SEO / AEO
   - Paid traffic (Google Ads, Meta Ads, LinkedIn Ads, etc.)
   - LinkedIn ABM Ads
   - Strategic narrative
   - CRM / lifecycle email
   - Positioning
   - Content
   - Other (ask the user to specify)

If the user has already provided some of this, skip those questions and confirm what you
found. Ask only what's missing.

---

## Step 1: Identify priority sources

Ask the user which materials are the **highest priority**:

> "Which materials matter most for the context?
>  - Product docs, a product overview, a pitch deck?
>  - The website (which pages describe the product and the customer best)?
>  - Call transcripts or customer interviews (Fireflies, Granola, files, pasted text)?
>  - Analytics (GA4, GSC, the CRM, a dashboard)?
>  - Anything else I must take into account?"

If the user names specific items, use those as primary sources. If they say "find what you
can", proceed with broad searches in Step 2.

---

## Step 2: Gather data from all sources in parallel

Run these pulls **in parallel**. Search by company name AND domain (without TLD).

### A. The repository
Anything already in `marketing/`: `research/` (interview summaries, competitor notes),
`calls.md`, `decisions-log.md`, earlier drafts.

### B. The website and product docs
Home page, product and pricing pages, docs, release notes, the about page. Pull the pages
that describe the product, the customer and the pricing.

### C. Call transcripts and interviews
Sales calls, customer interviews, onboarding and customer-success calls, product
walkthroughs. If you use Fireflies or Granola, search there; otherwise point the skill at
the transcript files or paste the text. Pull full transcripts for the 2–3 most relevant ones.

### D. Analytics and the CRM
GA4, GSC, the CRM, any dashboard the user named: where traffic and leads come from today,
which segments convert, what the funnel looks like. Only what is connected or shared.

### E. Team documents (if you keep them)
Google Drive, Notion or wherever the team writes: positioning docs, ICP cards, competitor
analyses, strategy decks. Prioritise the product overview and anything on the customer.

### F. Ask the user

> "I found [N] materials. Is there anything else important I should include?
>  For example: internal docs, dashboard links, brand guidelines?"

Wait for the answer before moving to Step 3.

---

## Step 3: Intake, block by block

Ask clarifying questions **block by block**, never all at once. In each block first show
what you already extracted from sources, so the user only fills gaps. Confirm what you
understood before moving on.

### Block A: People → `context/people.md`

> "From the materials, these people are involved: [names + roles].
>  Confirm or add:
>  1. Who is the **decision-maker** on marketing strategy and budget?
>  2. Who runs marketing **day to day**?
>  3. Who did I miss (the founder, the sales lead, a product manager, a support expert who knows the customer)?
>  4. Anything specific about working with each person, time zones, time off?
>  5. Who owns each channel? Which email gets access to which tool?
>  6. Is anyone outside the team working on marketing?"

### Block B: Company and product → `context/context.md`

> "The materials describe the company and product like this: [2–3 sentence summary].
>  Clarify:
>  1. What are the main products or modules in the line?
>  2. Any product names that are easy to mix up and must not be confused?
>  3. Pricing model: how do you charge?
>  4. Is there a trial, a free tier, promo mechanics?
>  5. Anything technical that marketing needs to know (stack, integrations)?"

### Block C: Market and positioning → `context/context.md`

> "I found [your positioning / nothing on positioning].
>  Clarify:
>  1. What is your market position in 1–2 sentences, in your own words?
>  2. Is there a separate positioning document? Share the link.
>  3. Who are the key competitors (3–5)?
>  4. Is there a competitor analysis document?"

If a positioning doc exists, read it, write a 3–5 sentence summary and link the full doc.
This records what the company says today. Deciding the positioning is separate work and starts with the owner's own bet.

### Block D: ICP → `context/icp.md`

> "I found [ICP cards / mentions of segments / nothing].
>  Clarify:
>  1. How many main segments do you have? Name them.
>  2. Are there ready ICP cards? Share the links.
>  3. What are the main product use cases (3–5)?
>  4. What is the GEO prioritization (Tier 1, Tier 2)?"

If ICP cards exist, write a 3–5 line summary per segment and link the full cards. If they
don't, leave placeholders. **Do not suggest running ICP Builder**; that is a separate task.

### Block E: Goals → `strategy/system.md`, `## Goals`

> "1. What are the marketing goals for the current quarter?
>  2. What is the main metric (the one number you move)?
>  3. What are the 2–3 strategic priorities for the quarter?
>  4. What is the annual or long-term goal?
>  5. What does the funnel look like? Where is the weakest point?"

Write down **only what the owner said**, in their words. Do not add goals, priorities or a
strategy of your own: `strategy/` starts with a human bet. If the owner has no answer yet,
do not create the file; say so in the delivery message.

### Block F: Active channels → `strategy/system.md`, `## How`

For **each active channel** from Step 0:

> "For the **[channel name]** zone, clarify:
>  1. What is this zone's goal for the current quarter?
>  2. What are you actively doing now (3–5 activities)?
>  3. Which metrics do you track?
>  4. Any blockers (budget, dev, pending decisions)?
>  5. Is there a working doc or dashboard? Share the link.
>  6. Who does this: someone in-house, a vendor, an agency?"

`## How` describes how the machine is built: channels, vendors, what is done in-house.
A folder `channels/<channel>/` appears later, when work in the channel actually starts.
If the user lacks info for a zone, mark it `{fill in}` and continue.

### Block G: Constraints and terms (optional) → `context/context.md`, router

> "Last block, optional:
>  1. Any brand restrictions: words, tone, competitors that must not be mentioned?
>  2. Legal / compliance constraints?
>  3. What has already been tried and didn't work?
>  4. Any internal terms the team uses that I should use too?"

---

## Step 4: Links

Collect every link from the previous steps and ask for the missing ones:

> "Let's collect the links:
>  - The tools you use for coordination, if any (Slack channels, Asana or Linear project, the Drive or Notion folder, the Fireflies series) → the router
>  - GA4, GSC, the CRM, dashboards, trackers → `analytics/data-sources.md`
>  - Positioning document, ICP cards, competitor analysis → as links in `context/`
>  - Anything else important?"

Skip links that are not relevant.

---

## Step 5: Operating instructions for the router

Draft the **Operating instructions** block of `marketing/CLAUDE.md`. Keep it to 5–7
concrete lines:

- Language (internal docs / outward-facing documents)
- Main metric
- Terminology (the company's own names for products and concepts)
- Active channels (in-house · vendors · what is out of scope for now)
- Anti-hallucination: where numbers come from
- Do-not list, if any

Show it to the user before writing:

> "I've drafted the operating instructions for the router. Review and correct:"

---

## Step 6: Write the files

Rules for every file:

- **YAML frontmatter is mandatory** on `context/*` and `strategy/system.md`, by
  `.claude/rules/frontmatter.md`. `page_type: reference` for `context.md` and `people.md`,
  `icp` for `icp.md`, `plan` for `system.md`. `entity_type: company`, `entity: [Company Name]`.
  **No quotes in YAML.** `author` = the person running the skill, in English.
- **`status: draft`.** The agent never sets `reviewed` or `canonical`; a person does.
- `sources` = the materials actually used, one per line. Every fact in the body carries an
  inline source; unverified numbers are flagged `[needs verification]`.
- Empty fields → `{fill in}`. Never make things up.
- Linked external docs → a 3–5 line summary plus the link.
- The router and `analytics/data-sources.md` have **no frontmatter**.
- No changelog table inside the files: history is git, decisions go to `decisions-log.md`.

### `context/context.md`

```
# [Company Name] — context

## Company
[what the company is, stage, size, markets]

## Product
[what it does · product line / modules · pricing model · tech context]

## Positioning
[positioning in the company's words · category and market · competitors table · links]

## Constraints
[brand restrictions · legal / compliance · what did not work before · open questions]
```

A section stays in this file while it is thin. It becomes its own file
(`product.md`, `positioning.md`, `constraints.md`) only when it grows.

### `context/icp.md`

```
# [Company Name] — ICP

## Segments
[3–5 lines per segment + link to the full card]

## Use cases

## GEO priority
```

### `context/people.md`

```
# [Company Name] — people

## Team and stakeholders
| Name | Role | Decides on | Contact | Time zone, time off | Notes |

## Channel owners
| Name | Channel / zone | Email for tool access |

## Vendors / third-party
| Who | What they do | Contact on our side |
```

Agency names live **only here**, never in outward-facing documents.

### `strategy/system.md` (only if the owner answered Blocks E–F)

```
# [Company Name] — system

## Goals
[goal + main metric + date; later a dated log of shifts]

## How
[channels · vendors · what is done in-house, one block per active zone]
```

### Router `marketing/CLAUDE.md`

Fill the `[to fill in]` fields: coordinates, operating instructions from Step 5, and the
folder map, **one line per file or folder, no status and no retelling**. Status goes to
`now.md`.

### `analytics/data-sources.md`

Create it if there is at least one dashboard, tracker or data source to record. Pointers
only, no passwords.

---

## Step 7: Deliver

1. Save the files in `marketing/`. Create `context/` if it is missing.
2. Update `marketing/now.md` (stage, next dates, open decisions; ≤2,000 characters).
3. Summary message:

> "Done. Marketing context for [Company Name]:
>  - `marketing/context/context.md`
>  - `marketing/context/icp.md`
>  - `marketing/context/people.md`
>  - [`strategy/system.md`, the router, `analytics/data-sources.md`: whichever of these were created]
>
>  **Filled in:** [sections with real content]
>  **Still `{fill in}`:** [placeholders]
>  **All files are in draft status.** Review them and set reviewed yourself."

4. The files are in git. Commit when you're ready; don't commit on the user's behalf unless asked.

---

## Guardrails

- **Never fabricate data.** If something isn't in the sources or the user's input, write `{fill in}`.
- **Never suggest running other skills (ICP Builder, Positioning Builder).** If a doc doesn't
  exist, leave a placeholder.
- **Always read sources before asking.** Don't ask for what is already documented.
- **Use the company's actual terminology**, not generic marketing language. If they say
  "platform", don't write "tool".
- **Mark hypotheses explicitly.** Something inferred from one transcript and not validated
  gets `[needs validation]`.
- **If the user provides minimal info**, fill what's possible and state clearly which
  sections are incomplete and what is needed to finish them.
- **Keep `context.md` at about 1,500–3,000 words.** If a section bloats, summarise and link,
  or split it into its own file.
- **Output format:** `.md` files in `marketing/`. No other formats.

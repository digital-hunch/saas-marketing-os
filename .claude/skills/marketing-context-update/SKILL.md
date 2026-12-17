---
name: marketing-context-update
description: >
  Updates the existing marketing context of your company in place, in marketing/:
  context/context.md, context/icp.md, context/people.md, strategy/system.md (goals and
  channels) and the router CLAUDE.md. Use for quarterly refreshes or when marketing enters
  a new phase (new goals, new channels, new ICP segments). Focuses on the living parts
  (goals, active channels, ICP shifts, recent learnings) without touching stable parts
  (company, product, positioning, people) unless explicitly asked. Trigger on: "update the
  context after a new quarter", "quarterly context update", "refresh the marketing
  context", "update the product context", "we moved to a new phase", "quarterly context
  review". Use ONLY for updates of existing files; for initial creation use
  marketing-context-create.
metadata:
  version: 0.1.0
  author: Digital Hunch
---

# Marketing Context: Update (Quarterly Refresh)

This skill updates the **existing** marketing context. It is the quarterly refresh run by
whoever owns marketing, and the ad-hoc update when marketing enters a new phase.

The context is several files, not one:

| What | Where | Kind |
|---|---|---|
| Goals, main metric | `strategy/system.md`, `## Goals` | living |
| Active channels, who does what | `strategy/system.md`, `## How` | living |
| ICP and segments | `context/icp.md` | living when segments shift |
| Constraints, what did not work | `context/context.md`, `## Constraints` | living |
| Company, product, positioning | `context/context.md` | stable |
| Who is who | `context/people.md` | stable |
| Links, operating instructions, terminology, active channels | `CLAUDE.md` (router) | stable |
| Dashboards, trackers, data sources | `analytics/data-sources.md` | as needed |

- **Stable parts**: touch only if the user asks.
- **Living parts**: refresh by default.

---

## Step 0: Read the existing files yourself

Don't ask the user to attach anything. Read from the repository, in this order:
`marketing/now.md`, `marketing/CLAUDE.md`, `context/context.md`, `context/icp.md`,
`context/people.md`, `strategy/system.md`, the header of `decisions-log.md`.

If `marketing/context/` is missing or empty, **stop and switch to `marketing-context-create`**.

A mature context may have `context.md` split into `product.md`, `positioning.md`,
`constraints.md`. Work with the files as they are; do not merge them back.

Then:
1. Note which files and sections exist.
2. Note `last_updated` in each frontmatter. The earliest one among the files you will
   update is your **search horizon**. If the frontmatter is missing or looks wrong, use git:
   `git log -1 --format=%ad --date=short -- marketing/context/context.md`
3. Note the active channels in the router.
4. Note which sections are still `{fill in}`.

---

## Step 1: Confirm scope of update

> "I've opened the marketing context for [Company Name], last updated: [date].
>
>  What needs updating?
>  - 🟡 **Goals** (`strategy/system.md`): new goals for the quarter
>  - 🟡 **Channels** (`strategy/system.md`): what changes across channel zones
>  - **ICP** (`context/icp.md`): new segments, or a changed understanding of current ones?
>  - **Constraints** (`context/context.md`): new restrictions or learnings?
>  - **People** (`context/people.md`): changes in the team, stakeholders or vendors?
>  - **Product**: changes in the product line or pricing?
>  - **Positioning**: major positioning changes?
>  - **Links**: new dashboards or documents?
>  - **Active channels**: a channel added or paused?
>  - **Fill placeholders**: is anything from `{fill in}` known now?"

The user can pick several. Default focus: goals and channels. Stable parts are updated
only on explicit request.

---

## Step 2: Gather fresh data from sources

For the parts being updated, pull **in parallel**, from the search horizon to today:

- **The repository**: `decisions-log.md`, `calls.md`, new files in `research/`,
  `analytics/analyses/`, `channels/*/reports/`. What the team already decided is the first source.
- **Call transcripts and interviews**: strategy meetings, planning sessions, new customer
  interviews, sales calls. From Fireflies or Granola if you use them, otherwise the files
  or pasted text the user points at.
- **Product docs and the site**: anything that changed since the horizon (new modules,
  pricing, release notes).
- **Team documents**, if you keep them in Drive or Notion: recently modified docs in the
  marketing folder.
- **Coordination tools**, if you use them (Slack, Asana, Linear): decisions, blockers,
  milestones, recent task activity per channel.
- **Analytics and dashboards**: the links in `analytics/data-sources.md`: current state
  against the goal.

---

## Step 3: Block-by-block update intake

Walk through the parts the user picked. **Block by block.** For each: show the **current
content** and **what you found in fresh sources**, then ask what should change.

### Block A: Goals 🟡 → `strategy/system.md`, `## Goals`

> "Current goals in the file: [paste].
>  From fresh sources I see: [insights].
>
>  Clarify:
>  1. What are the goals for the new quarter ([Q + YYYY])?
>  2. Does the main metric stay the same?
>  3. The 2–3 strategic priorities for the quarter?
>  4. Where is the weakest point of the funnel now? Has it changed since last quarter?
>  5. The annual goal: on track, accelerating, adjusting?"

Write down **what the owner says**. Do not propose goals or a strategy of your own here:
`strategy/` starts with a human bet. A changed goal is added to the dated log of shifts in
`## Goals`; the previous one is not erased.

### Block B: Channels 🟡 → `strategy/system.md`, `## How`

For **each active zone**:

> "Zone **[channel name]**:
>  Current entry: [paste].
>  Activity from sources over the last [N] weeks: [observations].
>
>  Clarify:
>  1. Has the zone's goal for this quarter changed?
>  2. What are you doing now (3–5 activities)?
>  3. The zone's metrics?
>  4. Blockers?
>  5. Who does it: in-house, a vendor, an agency. Has anything changed?
>  6. Are the working doc and dashboard links still current?"

A new channel: add a block. A paused channel: ask "Keep the block marked
`[paused YYYY-MM-DD]` or remove it?" Channel detail (approach, learnings, reports) lives in
`channels/<channel>/strategy.md`, not here: in `## How` keep the short picture.

### Block C: ICP (if selected) → `context/icp.md`

> "Current segments in the file: [list].
>
>  Clarify:
>  1. Any new segments? (short summary + link to the full ICP card)
>  2. Has the understanding of existing ones changed (new pains, triggers)?
>  3. Are any segments no longer a priority?
>  4. Has the GEO prioritization changed?"

### Block D: Constraints (if selected) → `context/context.md`, `## Constraints`

> "Current constraints: [paste].
>
>  Clarify:
>  1. New brand restrictions?
>  2. What was tried this quarter and didn't work?
>  3. New open questions?"

### Block E: People (only if selected) → `context/people.md`

> "Current team and stakeholders: [list]. Vendors: [list].
>
>  Clarify:
>  1. Has anyone left or joined, in the team, among stakeholders, or among vendors?
>  2. Changes in decision-making?
>  3. Anything specific about working with the new people?"

### Block F: Product / Positioning (only if selected) → `context/context.md`

Stable parts; major rewrites are rare.

> "Tell me specifically what changed in the [product / positioning], and I'll update
>  only that fragment without rewriting the whole section."

### Block G: Links

> "Any new links to add? A dashboard, a zone's working doc, last quarter's document?"

Coordination tools (Slack, Asana, Linear, Drive, Notion, Fireflies) → the router.
Dashboards, trackers, GA4, GSC, the CRM → `analytics/data-sources.md`.

### Block H: Filling placeholders

> "These placeholders are still in the files:
>  - [file › section]: {fill in}
>
>  Can any of them be filled in now?"

---

## Step 4: Operating instructions (if needed)

Ask once:

> "Has anything changed in how Claude should work with the marketing folder?
>  A new language or tone, new do-nots, new terms, new data sources, a channel added or paused?"

If yes, show the current Operating instructions block of the router and change only what
changed. Keep it short.

---

## Step 5: Prepare the edits

- **Edit only what was discussed.** Everything else stays byte for byte.
- **Frontmatter of each changed file:**
  - `last_updated` = today (YYYY-MM-DD)
  - `author` = the person running this update, in English
  - `sources`: append the new materials used
  - `title` / `page_type` / `entity_type` / `entity` stay as they are
  - `status`: if the file was `reviewed` or `canonical` and you changed its content, set
    `unreviewed`. The agent never sets `reviewed` or `canonical` itself.
  - no quotes in YAML
  - if a file has no frontmatter yet, add it by `.claude/rules/frontmatter.md`
- **Decisions go to `decisions-log.md`**, newest on top: `## YYYY-MM-DD — one line`, with
  the person who decided and where it was said. A changed goal, a paused channel, a new
  segment are decisions. There is no changelog table inside the context files.
- **Placeholders** that were not filled stay `{fill in}`.
- **Paused channel**: keep the block with `[paused YYYY-MM-DD]`. Don't delete history silently.
- Every new fact carries an inline source; unverified numbers are flagged `[needs verification]`.

---

## Step 6: Show the summary before writing

> "Ready to update. Changes:
>
>  ✅ `strategy/system.md` › Goals: goals for [Q + YYYY]
>  ✅ `strategy/system.md` › How › SEO: focus on AEO, 3 new milestones
>  ✅ `context/icp.md`: new segment [name]
>  ➕ `analytics/data-sources.md`: 2 new dashboards
>  📝 `decisions-log.md`: [N] entries
>
>  Apply? (yes / edits)"

Wait for confirmation before writing.

---

## Step 7: Deliver

1. Write the edits **into the same files**. No new copies, no dated versions, no `-v2`.
2. Update `marketing/now.md` if the stage, dates or open decisions changed.
3. The router is edited only if a file appeared or moved, or operating instructions
   changed, never for status.
4. Delivery message:

> "Marketing context for [Company Name] updated:
>  **What changed:** [file › section, bulleted]
>  **What stayed the same:** [list]
>  **Status:** changed files are set to unreviewed. Review them and set reviewed yourself.
>  **Next update:** in 3 months, or earlier if the phase changes."

5. The files are in git. Commit when you're ready; don't commit on the user's behalf unless asked.

---

## Guardrails

- **Never rewrite stable parts without an explicit request.** Company, product, positioning
  and people are stable by design.
- **Use `last_updated` as the search horizon** (or the last git commit date if the
  frontmatter is unreliable).
- **If a file is malformed or sections are missing**, don't fix it silently. Tell the user
  what is missing and ask whether to repair the structure or update what exists.
- **A context that still lives in one old single file** (for example `context/project-context.md`):
  don't update it. Tell the user and offer to split it into the canonical files first.
- **If the user wants a major rewrite** ("the whole company pivoted"): the previous files go
  to `marketing/_archive/` and `marketing-context-create` starts from scratch. This skill is for
  incremental refreshes.
- **Never fabricate fresh data.** If sources don't have it and the user doesn't know, leave
  the previous content with `[needs review]`.
- **Output format:** `.md` files in `marketing/`. No other formats.

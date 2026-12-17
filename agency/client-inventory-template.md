# _inventory.md — client folder inventory template

> This is a **template**. Copy it into the client repository as `CL-<Client>/_inventory.md`, replace `<client>` and run the inventory over your client's folder. The output is your personal index: what already exists, what to move into the repo, what to leave on Drive, what to throw away.
>
> The sections follow the client folder canon (`.claude/rules/marketing.md`; the full canon is `agency/client-structure-canon.md`). The inventory is a working index, **no frontmatter needed** (same as registers and logs).

---

## How to run it (2 ways)

**A. By hand.** Walk through the sources below, sort what you find into the sections, set the type and the owner mark.

**B. With Claude.** Open a session in your client's folder and give it a request along these lines:

> Run an inventory of client `<client>` following the template `agency/client-inventory-template.md`.
> Sources: our Google Drive folder for the client, the client's calls in Fireflies, the Asana project, the Slack channel.
> For each material found: canon section · what it is · type (knowledge/asset) · note (duplicate/outdated/boundary).
> Don't move or delete anything; only build the index. Mark anything debatable with ⚠️ and ask.

Claude fills in the tables; you then set the owner marks (`[ok]`/`[stale]`/…) and decide the boundaries.

---

## Sources (where we collect from)
- **Google Drive**: the client folder: `{link / Drive ID}`
  > ⛔ **Only the project folder on the shared Drive.** Personal My Drive is never inventoried, **under any circumstances**: those are drafts. Files from there don't appear in the inventory at all: not as a line, not as a `[skip]` mark, not as an "orphan". If a file isn't in the project folder, it doesn't exist for the inventory.
- **Fireflies**: the client's calls
- **Asana**: the client project: `{link}`
- **Slack**: the client's internal channel: `{#channel}` (+ the external one, if any)
- Inventory date: `{YYYY-MM-DD}` · Run by: `{name}`

## Type legend
- **knowledge**: text/table → moves into the repo as `.md`/`.csv`.
- **asset**: deck/media/design/pdf/final deliverable → stays on **Drive**, only a pointer in the repo.
- ⚠️: a section boundary or a duplicate: needs a decision or a check before moving.

## Owner marks (set by the project owner)
- `[ok]`: checked, current, moving it.
- `[stale]`: outdated, **not moving** (left on Drive as an archive).
- `[superseded → <what>]`: a newer version exists, we move that one and ignore this one.
- `[archive]`: needed but not current: only a pointer to Drive, the content isn't pulled.
- `[skip]`: irrelevant / junk.
> With duplicates, by default we take **the most recent by modification date**; when in doubt, ask.
> If the versions were made on the same day, take **the latest by modification time**. Check that they really are versions of one document and not different things with similar names.

---

## Sections (per the client folder canon)

> Fill in only what was actually found. Leave an empty section with a dash: it's a signal that "there's no content here yet" (grow-into).

### 1. context/ — the canon about the client (company · product · positioning · constraints · icp · people)
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

### 2. strategy/ — why we were hired + how we get there (system · hypotheses · Qn plans)
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

### 3. channels/ — as the work happens (google-ads · seo · crm-marketing · website · listings · …)
| Channel | What | Type | Owner mark | Note |
|---|---|---|---|---|
| | | | | |

### 4. analytics/ — data-sources + cross-channel analyses (raw data → Drive)
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

### 5. research/ — qualitative intelligence (discovery, market, competitors, instruments)
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

### 6. calls / decisions — the call register + the decisions ledger
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

### 7. runbooks/ — SOPs (mature accounts only)
| What | Type | Owner mark | Note |
|---|---|---|---|
| | | | |

---

## Outside the client repository (seen it, will take it to other sections)
- DH fees and rates → **BackOffice/Finance**
- Contract / scope / NDA → **BackOffice/Legal** (only a pointer in the client repo)
- Presale / proposals → **Sales/<client>/** (only a pointer in the client repo)
- Polished client-facing decks / contracts / final reports / media → **Google Drive** (a pointer in the repo)

| What | Where | Note |
|---|---|---|
| | | |

---

## Boundary decisions (needed from the project owner)
1. **Client maturity:** light (the spine: `CLAUDE.md` + `context/{context,icp,people}` + `strategy/system.md` + `calls.md` + `decisions-log.md`) or rich (the full tree)?
2. **Which channels are actually active**: which ones we create in `channels/` now, which are too early.
3. **Duplicates / outdated**: what we take, what goes to the archive.
4. **Debatable materials (⚠️)**: where they belong: `context` vs `research`, `channels/reports` vs `analytics/analyses`.

## What we move first (the inventory's outcome)
> A short list of priorities after the markup; this is where you start filling the folder.
1.
2.
3.

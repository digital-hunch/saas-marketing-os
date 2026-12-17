---
title: Frontmatter for knowledge files — field spec
page_type: reference
entity_type: agency
status: canonical
last_updated: 2026-11-05
author: Digital Hunch
sources:
  - CLAUDE.md (root guide)
---

# Frontmatter for knowledge files

Every **knowledge/content file** the agent creates or migrates starts with this YAML. It is **not** placed on `CLAUDE.md`, `now.md`, registers and logs (`decisions-log.md`, `calls.md`, `data-sources.md`), skills, templates, or content that already carries its own lifecycle frontmatter (LinkedIn posts, for example).

```yaml
---
title: <title>
page_type: <case | icp | process | insight | reference | profile | plan | report | notes | template>
entity_type: <company | agency | client | competitor | prospect | candidate | partner | guest>
entity: <specific name if applicable — e.g. Acme; else omit the line>
status: <draft | unreviewed | reviewed | canonical | archived>
confidence: <high | medium | low>   # optional
last_updated: <YYYY-MM-DD>
author: <author name>
sources:
  - <link/path>
---
```

## Rules
- `page_type` and `entity_type` are **closed lists**. Extend them deliberately, not with free text.
- Every fact in the body still carries an inline source; unverified numbers are flagged `[needs verification]`.
- **No quotes in YAML.** Values are not wrapped in `"` or `'`. The usual problem is a colon followed by a space (`: `) inside a value: YAML reads it as a nested key. Rephrase it or replace it with `—`. A URL (`https://…`) is fine without quotes: there is no space after the colon.
- `author` is filled in from the session account (email → name from the team table); when a file is created by hand, the name of whoever made the document. **The author's name is always in English** (`Jane Doe`, `John Smith`), whatever language the document is in.
- `status`: `draft` — being written; `unreviewed` — written, nobody has checked it; `reviewed` — checked by a person; `canonical` — the source of truth, can be referenced and published to `shared/`; `archived` — retired.

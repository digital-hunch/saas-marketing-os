# Changelog

Skill versions live in each `SKILL.md` under `metadata.version`. This file tracks the repository as a whole.

## 0.1.0 — unreleased

First public release.

- Workspace template: `marketing/` with `context/`, `strategy/`, `channels/`, `research/`, `narrative/`, `production/`, `analytics/`, `runbooks/`, plus `now.md`, `decisions-log.md`, `calls.md`; rules in `.claude/rules/`.
- Two skills in `.claude/skills/`: `marketing-context-create` and `marketing-context-update`.
- `agency/`: multi-client canon, sync scripts, client-launch protocol.
- Checks: `scripts/check-routers.sh`, `scripts/check-links.py`, `scripts/check-public.sh`; CI runs them on every push.

Planned for later releases: more skills.

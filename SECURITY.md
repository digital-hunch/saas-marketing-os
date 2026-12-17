# Security and privacy

This repository is a template. Once you fill it with your own marketing, it holds your customers' names, your numbers and your plans. Treat it like that from the first commit.

## What never goes into git

- **Secrets.** API keys, MCP tokens, OAuth refresh tokens, webhook URLs. `.claude/settings.local.json` is the usual leak: Claude Code writes per-machine permissions and sometimes credentials there. It is in `.gitignore`; keep it there.
- **Data pulls.** Call indexes, CRM exports, customer lists, analytics CSVs. `marketing/**/*.csv` and `*.xlsx` are ignored by default. If you need a data file in the repo, it should be a template with invented rows.
- **Other people's material.** Call recordings and transcripts, interview notes with names, contracts. Keep a pointer (where it lives, who has access), not the file.
- **Anything about a company that is not yours** without their agreement: a client, a prospect, a partner.

## If you run this for several companies

Read `agency/` first. The rule there is one private repository per client, access granted by name, and nothing about client A in the repository of client B. Open one client per session: a long session that touches two clients is how their data ends up in the wrong folder.

## Before you make a fork public

Run `scripts/check-public.sh` and read what it prints. It looks for emails, local paths, chat and drive links, credential patterns and any extra strings you list in a banned-strings file (people, companies, domains). A clean run is necessary, not sufficient: the script does not catch a company that is recognisable from the story alone. Have a person read the files with lessons and examples.

## Reporting a problem

If you find personal data, a credential or a client's material in this repository, email hello@digital-hunch.com with the file path. We remove it and rewrite history where needed.

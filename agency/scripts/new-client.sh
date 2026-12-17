#!/usr/bin/env bash
# Scaffold a new client repository CL-<Name> by the canon
# (agency/client-structure-canon.md, "Basic placement rules").
# Stage 1, step 4 of agency/client-launch/protocol.md.
#
#   agency/scripts/new-client.sh <Name> [--remote] [--dry-run]
#
#   <Name>      English, no spaces, starts with a capital: Acme, NorthwindLabs
#   --remote    also create the PRIVATE GitHub repo $ORG/CL-<Name> and set it as origin
#               (nothing is pushed: run agency/scripts/sync.sh afterwards)
#   --dry-run   print what would be done, change nothing
#
# What it does: folder CL-<Name>/ with .gitignore, .gitattributes, CLAUDE.md (router),
# now.md; `git init`; adds CL-<Name> to CLIENT_REPOS in agency/scripts/repos.env.
# What it does NOT do: grant access (by name, by hand), create Slack / Asana / Drive,
# create empty skeleton folders (the canon says: folders appear when there is content).
set -euo pipefail

# DH_NEW_CLIENT_ROOT lets tests point the script at a scratch copy of the workspace.
ROOT="${DH_NEW_CLIENT_ROOT:-$(cd "$(dirname "$0")/../.." && pwd)}"
cd "$ROOT"
if [ ! -f agency/scripts/repos.env ]; then
  echo "agency/scripts/repos.env not found." >&2
  echo "Copy the example and fill it in:  cp agency/scripts/repos.env.example agency/scripts/repos.env" >&2
  exit 1
fi
source agency/scripts/repos.env

NAME=""; REMOTE=0; DRY=0
for a in "$@"; do
  case "$a" in
    --remote)  REMOTE=1 ;;
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*)        echo "Unknown option: $a" >&2; exit 2 ;;
    *)         [ -z "$NAME" ] || { echo "One client name only." >&2; exit 2; }; NAME="$a" ;;
  esac
done
[ -n "$NAME" ] || { echo "Usage: agency/scripts/new-client.sh <Name> [--remote] [--dry-run]" >&2; exit 2; }

NAME="${NAME#CL-}"
if ! [[ "$NAME" =~ ^[A-Z][A-Za-z0-9]+$ ]]; then
  echo "Name must be English letters and digits, no spaces, starting with a capital (got: $NAME)." >&2
  exit 2
fi
REPO="CL-$NAME"
TODAY="$(date +%F)"

[ -e "$REPO" ] && { echo "$REPO/ already exists. Nothing changed." >&2; exit 1; }
for c in ${CLIENT_REPOS[@]+"${CLIENT_REPOS[@]}"}; do
  [ "$c" = "$REPO" ] && { echo "$REPO is already in CLIENT_REPOS (agency/scripts/repos.env). Nothing changed." >&2; exit 1; }
done
grep -q '^CLIENT_REPOS=(.*)' agency/scripts/repos.env || { echo "CLIENT_REPOS line not found in agency/scripts/repos.env." >&2; exit 1; }

if [ "$DRY" = 1 ]; then
  echo "Would create: $ROOT/$REPO/ with .gitignore, .gitattributes, CLAUDE.md, now.md"
  echo "Would run:    git init in $REPO/"
  echo "Would add:    $REPO to CLIENT_REPOS in agency/scripts/repos.env"
  [ "$REMOTE" = 1 ] && echo "Would create: private GitHub repo $ORG/$REPO and set it as origin"
  exit 0
fi

mkdir "$REPO"

printf '.DS_Store\n__pycache__/\n' > "$REPO/.gitignore"

# .gitattributes: copy the merge policy from a neighbouring client repo, as the canon says.
SRC=""
for c in ${CLIENT_REPOS[@]+"${CLIENT_REPOS[@]}"}; do
  [ -f "$c/.gitattributes" ] && { SRC="$c/.gitattributes"; break; }
done
if [ -n "$SRC" ]; then
  cp "$SRC" "$REPO/.gitattributes"
else
  cat > "$REPO/.gitattributes" <<'EOF'
# DH-SYNC merge policy — keep BOTH sides on conflict so parallel edits by
# the whole team never error and no one's context is dropped.
*.md   merge=union
*.csv  merge=union
*.tsv  merge=union
*.txt  merge=union
# Governance file: normal 3-way merge so founders see real conflicts.
CLAUDE.md !merge
EOF
fi

cat > "$REPO/CLAUDE.md" <<EOF
# $NAME — client router

Start with \`now.md\` (status: what is in progress, next dates, open decisions). Client folder rules — \`.claude/rules/marketing.md\`, canon — \`agency/client-structure-canon.md\`. Launch process — \`agency/client-launch/protocol.md\`.

## Coordinates
- Asana: [to fill in]
- Google Drive: [to fill in]
- Slack: [to fill in: internal channel] · shared with the client: [to fill in]
- Fireflies: [to fill in]
- Access tracker (Google Sheet shared with the client): [to fill in]; pointer also goes to \`analytics/data-sources.md\`
- Account lead: [to fill in] · fractional CMO: [to fill in] · PM: [to fill in]
- Presale / proposal → \`Sales/[to fill in]/\`. Contract, rates → \`BackOffice/\`.

## Operating instructions
- Language: [to fill in: internal docs / client documents]
- Main metric: [to fill in]
- Terminology: [to fill in]
- Active DH services: [to fill in from the contract: in scope · out of scope · what the client owes us]
- Anti-hallucination: every number with its source file; unverified numbers are flagged \`[needs verification]\`.

## Folder map
- \`now.md\` — status.

Folders appear when there is content for them (\`context/\`, \`strategy/\`, \`analytics/\`, \`research/\`, \`channels/\`, \`decisions-log.md\`, \`calls.md\`). One line per file or folder, no status here.
EOF

cat > "$REPO/now.md" <<EOF
# $NAME — where we are (updated $TODAY)

## Stage
Launch, stage 1 — client setup (\`agency/client-launch/protocol.md\`). Repository created $TODAY.

## In progress
- [to fill in]

## Next dates
- Kickoff: [to fill in]

## Open decisions
- [to fill in]

## Rule
Update at the end of every session where something changed. No status in the router.
EOF

git -C "$REPO" init -q -b main

# Add to CLIENT_REPOS (single-line array in repos.env).
REPO="$REPO" perl -0pi -e 's/^(CLIENT_REPOS=\([^)\n]*)\)/$1 $ENV{REPO})/m' agency/scripts/repos.env
grep -q "^CLIENT_REPOS=(.*\b$REPO)" agency/scripts/repos.env || { echo "Could not add $REPO to agency/scripts/repos.env — add it by hand." >&2; exit 1; }

echo "✓ $REPO/ created: .gitignore, .gitattributes, CLAUDE.md, now.md"
echo "✓ $REPO added to CLIENT_REPOS in agency/scripts/repos.env"

if [ "$REMOTE" = 1 ]; then
  gh repo create "$ORG/$REPO" --private --source "$REPO" --remote origin
  echo "✓ private repo $ORG/$REPO created, origin set (nothing pushed yet)"
else
  echo "· GitHub repo not created. When ready:"
  echo "    gh repo create $ORG/$REPO --private --source $REPO --remote origin"
fi

echo
echo "Next:"
echo "  1. Grant access to $ORG/$REPO by name to the project team (GitHub → Settings → Collaborators)."
echo "  2. Fill in the [to fill in] fields in $REPO/CLAUDE.md and $REPO/now.md."
echo "  3. Run agency/scripts/sync.sh \"$NAME: client repo\" to commit and push."
echo "  4. Add the client to your agency status file and your Slack / Asana coordination map."

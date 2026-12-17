#!/usr/bin/env bash
# ONE-COMMAND SYNC — do everything in a single pass:
#   • clone any section/client repo you have access to but haven't cloned yet
#   • commit + push all your local changes (wrapper + every section/client repo)
#   • pull everyone else's changes
# i.e. "upload all" + "update all" merged. Repos you can't access are skipped.
#
# Usage: agency/scripts/sync.sh ["optional commit message"]
#
# ARCHITECTURE (read before debugging "nothing to commit"):
#   Each top-level section (marketing/, ...) is its OWN git repo, cloned
#   into a same-named folder. The wrapper repo .gitignores those folders, so
#   `git status` at the ROOT looks clean even when section files changed.
#   sync_repo (agency/scripts/lib-sync.sh) handles each repo: commit → union-merge remote → push.
#   Same-line edits by two people are auto-kept (both versions) and flagged at the end.
set -uo pipefail
cd "$(dirname "$0")/../.."
if [ ! -f agency/scripts/repos.env ]; then
  echo "agency/scripts/repos.env not found." >&2
  echo "Copy the example and fill it in:  cp agency/scripts/repos.env.example agency/scripts/repos.env" >&2
  exit 1
fi
source agency/scripts/repos.env
source agency/scripts/lib-sync.sh
[ "$ORG" = "REPLACE_ME" ] && { echo "Set ORG in agency/scripts/repos.env first."; exit 1; }

# The only argument is the commit message — there are no flags. Without this guard
# a typo like `sync.sh --help` silently becomes the commit message for every repo.
case "${1:-}" in
  -h|--help|help)
    echo "Usage: agency/scripts/sync.sh [\"commit message\"]"
    echo
    echo "Clones repos you can access but haven't cloned, commits + pushes your"
    echo "local changes in every repo, then pulls everyone else's. No flags."
    exit 0 ;;
  -*)
    echo "sync.sh: «$1» is not a flag — the only argument is the commit message." >&2
    echo "Usage: agency/scripts/sync.sh [\"commit message\"]" >&2
    exit 2 ;;
esac
MSG="${1:-sync}"

# Identity for the root-CLAUDE.md guard. Use the GitHub login (per-person), NOT
# git email — several teammates may commit under one shared mailbox address.
export DH_ROOT="$PWD"
DH_LOGIN="$(gh api user --jq .login 2>/dev/null || true)"; export DH_LOGIN
export DH_IS_FOUNDER=0
for f in ${FOUNDERS[@]+"${FOUNDERS[@]}"}; do [ "$f" = "$DH_LOGIN" ] && DH_IS_FOUNDER=1; done
if [ -z "$DH_LOGIN" ]; then
  echo "⚠ you are not signed in to GitHub: sync can neither pull nor push changes."
  echo "  sign in: gh auth login   (in the terminal, from this folder)"
elif [ "$DH_IS_FOUNDER" = 1 ]; then
  echo "you: $DH_LOGIN (founder — may edit root CLAUDE.md)"
else
  echo "you: $DH_LOGIN (root CLAUDE.md is read-only for you)"
fi

sync_or_clone() { # $1 = folder, $2 = repo name
  if [ -d "$1/.git" ]; then
    sync_repo "$1" "$MSG"
  elif gh repo view "$ORG/$2" >/dev/null 2>&1; then
    echo "⤓ clone  $ORG/$2 → $1"
    gh repo clone "$ORG/$2" "$1"
  else
    echo "· skip   $1 (no repo or no access)"
  fi
}

DH_UNION_REPORT=""; export DH_UNION_REPORT   # collects same-line auto-merges to flag at the end

sync_repo "." "$MSG"                                   # wrapper
source agency/scripts/repos.env                               # re-read: the wrapper may have brought a new repo list
for s in "${SECTIONS[@]}";     do sync_or_clone "$s" "$s"; done
for c in ${CLIENT_REPOS[@]+"${CLIENT_REPOS[@]}"}; do sync_or_clone "$c" "$c"; done

echo "Done."
[ -x scripts/check-routers.sh ] && { echo; echo "Router check (a hint, not a gate):"; bash scripts/check-routers.sh; }
if [ -n "$DH_UNION_REPORT" ]; then
  echo
  echo "⚠️  ATTENTION: during this sync two people edited the same lines."
  echo "    Git kept BOTH versions so nothing is lost. Check these spots by eye"
  echo "    and remove the extra copy, so duplicates don't pile up:"
  echo
  printf '%s' "$DH_UNION_REPORT"
fi

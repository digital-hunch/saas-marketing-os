#!/usr/bin/env bash
# Shared repo-sync helper. Sourced by sync.sh (and its update-all/upload-all aliases).
#
# THREE FILE STATES (why this exists — read before debugging "nothing happened"):
#   1. Modified   — edited in the working tree, git hasn't recorded it.       (local only)
#   2. Committed  — `git commit` recorded a snapshot.                          (still local only)
#   3. Pushed     — `git push` sent commits to GitHub.                         (shared, safe)
# The old upload-all only handled 1 → 2 → 3 when the tree was DIRTY. A tree that
# was clean but had unpushed commits (stuck at state 2) was reported "clean" and
# never pushed. sync_repo() closes that gap: it always pushes when HEAD is ahead
# of its upstream, even with a clean tree.

# PARALLEL EDITS (why the pull below is a union-merge, not --ff-only):
#   5-7 people edit the same folder at once. --ff-only refused to integrate any
#   divergence and demanded a manual rebase. Now each repo ships a .gitattributes
#   (see ensure_gitattributes) marking knowledge files `merge=union`: on a
#   conflicting hunk git keeps BOTH sides instead of erroring — nothing is lost,
#   no side wins. Non-mergeable clashes (binaries, the governance CLAUDE.md) still
#   abort cleanly and get reported rather than leaving the repo half-merged.

# ensure_gitattributes <folder> — drop our union-merge policy into the repo (once)
# so every clone auto-merges parallel edits the same way. Appended, never clobbered.
ensure_gitattributes() {
  local dir="$1" f="$1/.gitattributes"
  [ -f "$f" ] && grep -q "DH-SYNC merge policy" "$f" 2>/dev/null && return
  {
    echo "# DH-SYNC merge policy — keep BOTH sides on conflict so parallel edits by"
    echo "# the whole team never error and no one's context is dropped."
    echo "*.md   merge=union"
    echo "*.csv  merge=union"
    echo "*.tsv  merge=union"
    echo "*.txt  merge=union"
    echo "# Governance file: normal 3-way merge so founders see real conflicts."
    echo "CLAUDE.md !merge"
  } >> "$f"
  echo "  + $dir/.gitattributes (merge policy)"
}

# ensure_identity <folder> — sign commits with the person's own name.
# WHY: with no email configured, git invents one from the machine name, so
# commits arrive as `Jane Doe <jane.doe@MacBook-Pro.local>`
# — an address GitHub can't match to any profile, so those commits show up with
# no author at all. Others share one team mailbox and read as one
# person. Nobody remembers to set this, so sync sets it, keyed on the GitHub
# login you're already signed in as (DH_LOGIN, from sync.sh).
#
# Replaces ONLY a broken signature (machine-derived, shared, or missing) — a
# personal address is left alone. Per-repo config, so it can't leak into anyone's
# unrelated projects. Past history is never rewritten.
#
# TEMPLATE: replace example.com with your company domain, hello@example.com with
# your shared mailbox, and the login table below with your own team.
ensure_identity() {
  local dir="$1"
  [ -n "${DH_LOGIN:-}" ] || return 0
  # Keep only a signature that identifies one person here: a company-domain
  # address, or GitHub's noreply. Everything else gets replaced — the machine
  # name, the shared hello@, and personal gmail (one person ended up signing as
  # two different people across repos).
  case "$(git -C "$dir" config user.email 2>/dev/null)" in
    hello@example.com)                           ;;   # shared → fix
    *@example.com|*@users.noreply.github.com) return 0 ;;
  esac

  # Resolved once per run. List every teammate: GitHub login → name + confirmed
  # work email. A login with no email here falls back to GitHub's own noreply
  # address, which is always correct and linked to the profile, rather than a
  # guess. Add new hires here.
  if [ -z "${DH_SIG_NAME:-}" ]; then
    case "$DH_LOGIN" in
      founder-login-1)     DH_SIG_NAME="Founder One";           DH_SIG_EMAIL="founder1@example.com" ;;
      founder-login-2)     DH_SIG_NAME="Founder Two";           DH_SIG_EMAIL="founder2@example.com" ;;
      teammate-login)      DH_SIG_NAME="Teammate Name";         DH_SIG_EMAIL="teammate@example.com" ;;
      # Never sign as the admin/service account, for anyone. It's a shared
      # account, so its name in the history hides who actually did the work.
      # Leave the existing signature alone and say how to switch.
      shared-admin-login)  DH_SIG_NAME="-"
        echo "  ⚠ you are signed in as the shared admin account $DH_LOGIN: I won't sign commits with it."
        echo "     switch to your own: gh auth switch   (or gh auth login)" ;;
      *) DH_SIG_NAME="-"
         echo "  ⚠ login $DH_LOGIN is unknown to me: add yourself to ensure_identity (agency/scripts/lib-sync.sh)" ;;
    esac
    [ -n "${DH_SIG_EMAIL:-}" ] || [ "$DH_SIG_NAME" = "-" ] || DH_SIG_EMAIL="$(
      gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"' 2>/dev/null)"
    [ -n "${DH_SIG_EMAIL:-}" ] || DH_SIG_NAME="-"
  fi
  [ "$DH_SIG_NAME" = "-" ] && return 0

  git -C "$dir" config --local user.name  "$DH_SIG_NAME"
  git -C "$dir" config --local user.email "$DH_SIG_EMAIL"
  echo "  + $dir: commit signature → $DH_SIG_NAME <$DH_SIG_EMAIL>"
}

# guard_root_claude <folder> — root CLAUDE.md governs everything inside, so only
# founders may change it. For everyone else we preserve their edit under
# personal/ (git-ignored) and restore the tracked version, so it's never
# committed or pushed. DH_IS_FOUNDER / DH_ROOT are set once by sync.sh.
guard_root_claude() {
  local dir="$1" f="CLAUDE.md"
  [ "${DH_IS_FOUNDER:-0}" = "1" ] && return
  # Client repositories are the exception. Their root CLAUDE.md is not a rulebook
  # but the working router for the project (what lives where, current statuses,
  # this week's decisions): the project team edits it, not only the founders.
  # Section rulebooks (Clients, Delivery, Workspace, Sales …) stay protected.
  for c in ${CLIENT_REPOS[@]+"${CLIENT_REPOS[@]}"}; do [ "$dir" = "$c" ] && return; done
  [ -n "$(git -C "$dir" status --porcelain -- "$f")" ] || return
  local bak="${DH_ROOT:-.}/personal/blocked-claude-md" stamp tag
  stamp="$(date +%Y%m%d-%H%M%S)"
  tag="$(printf '%s' "$dir" | tr '/. ' '___')"
  mkdir -p "$bak"
  cp "$dir/$f" "$bak/${tag}-$stamp.md" 2>/dev/null || true
  if git -C "$dir" ls-files --error-unmatch "$f" >/dev/null 2>&1; then
    git -C "$dir" checkout HEAD -- "$f"     # revert tracked edit (staged + worktree)
  else
    rm -f "$dir/$f"                          # drop untracked new file
  fi
  echo "  ⚠ $dir/CLAUDE.md: root CLAUDE.md is founders-only — your edit was NOT synced."
  echo "     saved to personal/blocked-claude-md/ — send it to a founder to apply."
}

# integrate_remote <folder> — pull the team's changes and union-merge them.
# Union merge is SILENT: when two people edit the same line it quietly keeps both.
# The user wants those spots named, so we first run a TRIAL merge with union
# switched off (via .git/info/attributes, which overrides the in-tree rule) to
# see exactly where the two sides overlap, then abort it and do the real union
# merge. The overlaps are collected into DH_UNION_REPORT for the final summary.
integrate_remote() {
  local dir="$1"
  git -C "$dir" rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1 || return 0
  git -C "$dir" fetch -q || { echo "  ! $dir: fetch failed (network/access?)"; return 0; }

  local here there base
  here="$(git -C "$dir" rev-parse HEAD)"
  there="$(git -C "$dir" rev-parse '@{u}')"
  base="$(git -C "$dir" merge-base HEAD '@{u}' 2>/dev/null)"

  [ "$here" = "$there" ] && return 0                      # already up to date
  [ "$base" = "$there" ] && return 0                      # only we are ahead → push handles it
  if [ "$base" = "$here" ]; then                          # only they are ahead → fast-forward
    git -C "$dir" merge --ff-only -q '@{u}'; return 0
  fi

  # DIVERGED. Trial merge with union OFF to locate same-line overlaps (type 3).
  local attr="$dir/.git/info/attributes" hits="" uf lines
  printf '*.md merge\n*.csv merge\n*.tsv merge\n*.txt merge\n' > "$attr"
  if ! git -C "$dir" merge --no-commit --no-ff -q '@{u}' >/dev/null 2>&1; then
    while IFS= read -r uf; do
      [ -z "$uf" ] && continue
      # the trial left conflict markers in the file — report where they start.
      lines="$(grep -n '^<<<<<<<' "$dir/$uf" 2>/dev/null \
               | cut -d: -f1 | sed 's/^/~line /' | paste -sd', ' - )"
      hits="${hits}      • ${uf}${lines:+ (${lines})}"$'\n'
    done < <(git -C "$dir" diff --name-only --diff-filter=U)
  fi
  git -C "$dir" merge --abort 2>/dev/null || true
  rm -f "$attr"

  # Real integration, union ON.
  if git -C "$dir" merge --no-edit -q '@{u}'; then
    [ -n "$hits" ] && DH_UNION_REPORT="${DH_UNION_REPORT}📄 ${dir}: BOTH versions kept, check by eye:"$'\n'"${hits}"
  else
    echo "  ! $dir: conflict git couldn't auto-merge — reverted, resolve by hand:"
    git -C "$dir" diff --name-only --diff-filter=U | sed 's/^/      • /'
    git -C "$dir" merge --abort 2>/dev/null || true
  fi
}

# sync_repo <folder> <commit-message>
# guard CLAUDE.md → commit (if modified) → union-merge remote → push (if ahead / no upstream)
sync_repo() {
  local dir="$1" msg="${2:-sync}"
  [ -d "$dir/.git" ] || { echo "· skip   $dir (not linked yet)"; return; }

  ensure_gitattributes "$dir"   # self-propagating merge policy
  ensure_identity "$dir"        # commit under your own name, not the machine's
  guard_root_claude "$dir"      # hold back non-founder edits to root CLAUDE.md

  # state 1 → 2: commit local edits so nothing is lost and the merge is clean.
  if [ -n "$(git -C "$dir" status --porcelain)" ]; then
    echo "✎ commit $dir"
    git -C "$dir" add -A
    git -C "$dir" commit -q -m "$msg"
  fi

  # integrate remote via union-merge (combines parallel edits, flags same-line overlaps).
  integrate_remote "$dir"

  # state 2 → 3: push when there are unpushed commits OR no upstream is set yet.
  if ! git -C "$dir" rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
    echo "⤴ push   $dir (new branch)"
    git -C "$dir" push -u origin HEAD || echo "  ! $dir: push failed (check access)"
  elif [ "$(git -C "$dir" rev-list --count '@{u}..HEAD' 2>/dev/null || echo 0)" -gt 0 ]; then
    echo "⤴ push   $dir"
    git -C "$dir" push || echo "  ! $dir: push failed (check access)"
  else
    echo "· synced $dir"
  fi
}

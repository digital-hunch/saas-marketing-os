#!/usr/bin/env python3
"""Find references to files that are missing from the repo.

Run: python3 scripts/check-links.py           (exit 1 on any broken reference)
     python3 scripts/check-links.py --warn    (print only, exit 0)

What is checked:
  1. every markdown link [text](path) to a local file, resolved from the file's folder;
  2. backtick paths into the repo's own folders (.claude/, agency/, scripts/, marketing/),
     resolved from the repo root;
  3. backtick paths starting with references/ or scripts/, resolved from the file's folder
     and from the nearest skill folder.
Paths into marketing/ describe files you will create, so only the folder under marketing/
has to exist. Placeholders in <angle brackets> are skipped.
"""
import re, sys, pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent
SKIP_DIRS = {'.git', 'node_modules', '_archive'}
PLACEHOLDER = re.compile(r'[<>{}*|…]|YYYY|\.\.\.')
REPO_DIRS = ('.claude/', 'agency/', 'scripts/', 'marketing/')
# External or git-ignored by design: mentioned in the docs, never present in the repo.
ALLOW = {'.claude/skills/email-sequence', 'references/email-sequence-playbook.md', 'URL'}
ALLOW_SUFFIX = ('settings.local.json', 'repos.env')
MARKETING_DIRS = {p.name for p in (ROOT / 'marketing').iterdir() if p.is_dir()} if (ROOT / 'marketing').exists() else set()

def skill_dir(f):
    for p in f.parents:
        if p.parent.name == 'skills':
            return p
    return None

def clean(t):
    return t.split('#')[0].strip().rstrip('/')

def check(f, ref, kind):
    t = clean(ref)
    if not t or PLACEHOLDER.search(t) or re.match(r'^(https?:|mailto:|#|~|/|\$)', t):
        return True
    if t in ALLOW or t.endswith(ALLOW_SUFFIX):
        return True
    if kind == 'link':
        return (f.parent / t).exists() or (ROOT / t).exists()
    if t.startswith('marketing/'):
        parts = t.split('/')
        return len(parts) < 2 or parts[1] in MARKETING_DIRS or (ROOT / t).exists()
    sd = skill_dir(f)
    if sd is not None and t.startswith(('references/', 'scripts/', 'assets/', 'examples/')):
        if (f.parent / t).exists() or (sd / t).exists():
            return True
    if t.startswith(REPO_DIRS):
        return (ROOT / t).exists() or (f.parent / t).exists()
    if t.startswith(('references/', 'scripts/', 'assets/', 'examples/')):
        return (f.parent / t).exists()
    return True  # anything else is a path inside your own folders, not checked

def main():
    warn = '--warn' in sys.argv
    broken = []
    for f in sorted(ROOT.rglob('*.md')):
        if SKIP_DIRS & set(f.parts):
            continue
        for ln, line in enumerate(f.read_text(encoding='utf-8', errors='replace').splitlines(), 1):
            for r in re.findall(r'\]\(([^)\s]+)\)', line):
                if not check(f, r, 'link'):
                    broken.append((f.relative_to(ROOT), ln, r))
            for r in re.findall(r'`([^`\s]+/[^`\s]+)`', line):
                if not check(f, r, 'path'):
                    broken.append((f.relative_to(ROOT), ln, r))
    for f, ln, r in broken:
        print(f'{f}:{ln}: missing {r}')
    print(f'{len(broken)} broken reference(s)')
    sys.exit(0 if (warn or not broken) else 1)

if __name__ == '__main__':
    main()

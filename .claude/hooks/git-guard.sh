#!/usr/bin/env bash
# PreToolUse(Bash) guard enforcing the git policy in AGENTS.md:
# no push, no PR creation/merge, no commit on main.
input=$(cat)
cmd=$(jq -r '.tool_input.command // empty' <<<"$input")
cwd=$(jq -r '.cwd // empty' <<<"$input")
[ -z "$cmd" ] && exit 0

# git with optional global options (-c k=v, -C dir, --flag[=v]) before the subcommand
arg='(\S*"[^"]*"\S*|\S*'"'"'[^'"'"']*'"'"'\S*|\S+)'
git_sub="(^|[^[:alnum:]_-])git(\s+(-[cC]\s+${arg}|--?[[:alnum:]-]+(=${arg})?))*\s+"

deny() { echo "Blocked by .claude/hooks/git-guard.sh: $1 (see AGENTS.md Policy)." >&2; exit 2; }

grep -qP "${git_sub}push\b" <<<"$cmd" && deny "agents never push; the maintainer pushes"
grep -qP '(^|[^[:alnum:]_-])gh\s+pr\s+(create|merge)\b' <<<"$cmd" && deny "agents never create or merge PRs"

if grep -qP "${git_sub}commit\b" <<<"$cmd"; then
  branch=$(git -C "${cwd:-.}" branch --show-current 2>/dev/null)
  [ "$branch" = "main" ] && deny "never commit on main; create the story branch first (story-<epic>-<story>-<slug>)"
fi
exit 0

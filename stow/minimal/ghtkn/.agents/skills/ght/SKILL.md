---
name: ght
description: >
  Use ght instead of gh for GitHub CLI work, GitHub API calls, PRs, issues,
  releases, authentication, and cloning GitHub repos. Always load this skill
  before using gh, suggesting gh, or cloning a GitHub repository. Use for
  "gh repo clone", "gh pr", "gh issue", "gh api", "gh release", GitHub auth,
  and private GitHub repository access.
---

# Use ght instead of gh

Never run `gh` directly and never suggest `gh` without translating it.

1. Run `ght status` before any GitHub CLI command.
   - Exit `0`: continue.
   - Exit `1` (agent locked) or `2` (authentication required): stop and ask
     the user to run `ght login` in their own terminal. Do not run `ght login`
     yourself. After the user confirms, run `ght status` again.
   - Any other exit: show the error and stop.
2. Translate `gh ...` to `ght -- ...`:
   - `gh repo clone owner/repo` becomes `ght -- repo clone owner/repo`
   - `gh pr list` becomes `ght -- pr list`
   - `gh api ...` becomes `ght -- api ...`
3. Use `ght -- repo clone owner/repo` instead of `gh repo clone` when cloning
   GitHub repos, including private repos.
4. Never run `gh auth login`; use `ght status`, `ght login`, or `ght revoke`.
5. If `ght` fails, report the error. Do not fall back to plain `gh`.

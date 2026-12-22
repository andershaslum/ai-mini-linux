# AGENTS.md

Guidance for agents working in this repository.

## Coding rules
- Use Bash with strict mode (`set -euo pipefail`) in shell scripts.
- Keep scripts `shellcheck` clean; avoid unsafe or unquoted expansions.
- Use standard Linux tools only: no package installs, network fetches, or new external dependencies.

## Security checks
- Never print, store, or log credentials, tokens, or other sensitive data.
- Scan changes for secrets before commit/push; do not push if a potential secret is found.

## AI assistance
- Commits and PRs created with AI assistance are marked with the line `Assisted-by: OpenCode (<model>)` in the commit message and the `ai-assisted` label on the PR.

## Priority
- If a skill contradicts these rules, AGENTS.md always wins.

# Contributing to dev-toolkit

Thanks for wanting to contribute! This repo grows with the community, and all contributions are welcome — from a typo fix to a brand new script.

## Ways to contribute

- **Add a script** — a shell script you actually use every day
- **Improve dotfiles** — better defaults, new aliases, useful functions
- **Expand a cheatsheet** — missing commands, better examples
- **Add a new cheatsheet** — a topic that isn't covered yet
- **Add a template** — GitHub Actions workflows, Dockerfiles, config files
- **Fix bugs / improve existing content** — corrections, clarifications

## Guidelines

### Scripts

- Shell scripts should work on **macOS and Linux** (bash/zsh)
- Add a header comment with: purpose, usage, and an example
- Use `set -e` to exit on errors
- Handle missing arguments with a helpful usage message
- Test your script before submitting

```bash
#!/usr/bin/env bash
# purpose.sh — One-line description
# Usage: ./purpose.sh <arg1> [optional-arg]
#
# Example:
#   ./purpose.sh foo

set -e

ARG="${1:?Usage: $0 <arg1>}"
```

### Cheatsheets

- Use clear, working examples
- Keep a consistent format (headers, code blocks, tables)
- Prefer common/widely-applicable commands over obscure flags
- One topic per file

### Dotfiles

- Include a comment explaining *why* a setting exists if it's not obvious
- Group related settings with a section header comment
- Don't include personal info (name, email — those are placeholders)

## Submitting a PR

1. Fork the repo
2. Create a branch: `git checkout -b add-my-script`
3. Make your changes
4. Test locally
5. Submit a PR with a short description of what you added

That's it. No CLA, no lengthy process. Just good content.

## Reporting issues

Found a script that doesn't work? A cheatsheet error? Open an issue — include:
- What you expected
- What actually happened
- Your OS and relevant version numbers

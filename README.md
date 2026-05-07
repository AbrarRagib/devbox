# 🧰 dev-toolkit

> The everyday developer toolbox — scripts, dotfiles, cheatsheets, and templates that make your workflow faster.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Stars](https://img.shields.io/github/stars/yourusername/dev-toolkit?style=social)](https://github.com/yourusername/dev-toolkit)

---

## What's inside

| Folder | What you get |
|---|---|
| [`scripts/git/`](scripts/git/) | Aliases, cleanup, branch management |
| [`scripts/docker/`](scripts/docker/) | Prune, shell-in, restart helpers |
| [`scripts/ssh/`](scripts/ssh/) | Key generation, config templates |
| [`scripts/system/`](scripts/system/) | Port killer, disk cleanup, process finder |
| [`dotfiles/`](dotfiles/) | `.zshrc`, `.gitconfig`, `.vimrc` with sane defaults |
| [`cheatsheets/`](cheatsheets/) | Git, Docker, Linux, Regex, SQL, Vim |
| [`templates/`](templates/) | GitHub Actions CI, PR/issue templates, Dockerfiles |

---

## Quick start

```bash
git clone https://github.com/yourusername/dev-toolkit.git
cd dev-toolkit

# Explore scripts
ls scripts/

# Install dotfiles (backs up existing ones)
./install.sh

# Use a cheatsheet
cat cheatsheets/git.md
```

---

## Scripts

### Git

```bash
# Clean up merged branches
./scripts/git/cleanup-branches.sh

# Pretty oneline log
./scripts/git/lg.sh

# Undo last commit (keep changes staged)
./scripts/git/undo.sh

# Find the commit that introduced a bug
./scripts/git/bisect-helper.sh <good-tag> <bad-tag> <test-command>
```

### Docker

```bash
# Prune everything (images, containers, volumes, networks)
./scripts/docker/prune-all.sh

# Open a shell inside a running container
./scripts/docker/shell.sh <container-name-or-id>

# Restart a container and follow logs
./scripts/docker/restart-and-log.sh <container-name>

# List containers with their port mappings
./scripts/docker/ports.sh
```

### System

```bash
# Kill whatever is using a port
./scripts/system/kill-port.sh 3000

# Find and free disk space
./scripts/system/disk-cleanup.sh

# Find the process eating your CPU
./scripts/system/top-processes.sh

# Watch a file for changes and run a command
./scripts/system/watch-run.sh <file> <command>
```

### SSH

```bash
# Generate a new SSH key with best-practice settings
./scripts/ssh/new-key.sh your@email.com

# Add host to ~/.ssh/config
./scripts/ssh/add-host.sh myserver user@192.168.1.1
```

---

## Dotfiles

Dotfiles are in the `dotfiles/` folder. Run the installer to symlink them into your home directory — it backs up anything that already exists.

```bash
./install.sh
```

What's included:

- **`.gitconfig`** — useful aliases (`git lg`, `git undo`, `git cleanup`), delta diff, push defaults
- **`.zshrc`** — sensible history, better completion, aliases, prompt
- **`.vimrc`** — line numbers, syntax highlight, 2-space indent, sane defaults

---

## Cheatsheets

Quick-reference markdown files you can open, search, and print.

- [`git.md`](cheatsheets/git.md) — branching, rebasing, stashing, bisect, submodules
- [`docker.md`](cheatsheets/docker.md) — containers, images, volumes, networks, compose
- [`linux.md`](cheatsheets/linux.md) — files, processes, networking, permissions, cron
- [`regex.md`](cheatsheets/regex.md) — anchors, groups, lookaheads, common patterns
- [`sql.md`](cheatsheets/sql.md) — joins, window functions, CTEs, indexes, explain
- [`vim.md`](cheatsheets/vim.md) — motions, registers, macros, splits, plugins

---

## Templates

Drop-in templates for your projects:

- **[`.github/workflows/ci.yml`](templates/.github/workflows/ci.yml)** — Node.js CI that tests on push and PR
- **[`.github/workflows/release.yml`](templates/.github/workflows/release.yml)** — Automated releases with changelog
- **[`.github/PULL_REQUEST_TEMPLATE.md`](templates/.github/PULL_REQUEST_TEMPLATE.md)** — Structured PR checklist
- **[`.github/ISSUE_TEMPLATE/`](templates/.github/ISSUE_TEMPLATE/)** — Bug report + feature request templates
- **[`Dockerfile`](templates/Dockerfile)** — Multi-stage Node.js build (small, secure, fast)
- **[`docker-compose.yml`](templates/docker-compose.yml)** — App + Postgres + Redis stack

---

## Contributing

Contributions are very welcome! This repo grows with the community.

- Found a useful script? Add it to the right `scripts/` folder.
- Have dotfile tweaks? Open a PR against `dotfiles/`.
- Missing a cheatsheet topic? Submit it.

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines. Look for [`good first issue`](https://github.com/yourusername/dev-toolkit/labels/good%20first%20issue) labels.

---

## License

MIT — do whatever you want with it. [LICENSE](LICENSE)

---

> ⭐ If this saved you time, a star helps others find it.

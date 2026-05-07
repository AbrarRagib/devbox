# Git Cheatsheet

## Setup

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor vim
```

---

## Basics

```bash
git init                    # Initialize a repo
git clone <url>             # Clone a remote repo
git clone <url> <dir>       # Clone into a specific directory
git status                  # Show working tree status
git status -sb              # Short format with branch info
git add <file>              # Stage a file
git add -A                  # Stage all changes
git add -p                  # Stage interactively (hunk by hunk)
git commit -m "message"     # Commit with message
git commit --amend          # Edit last commit (message or files)
git commit --amend --no-edit # Amend without editing message
```

---

## Branches

```bash
git branch                  # List local branches
git branch -a               # List all branches (incl. remote)
git branch <name>           # Create a branch
git checkout <name>         # Switch to branch
git checkout -b <name>      # Create and switch
git switch <name>           # Switch (modern syntax)
git switch -c <name>        # Create and switch (modern syntax)
git branch -d <name>        # Delete merged branch
git branch -D <name>        # Force delete branch
git branch -m <old> <new>   # Rename branch
```

---

## Remote

```bash
git remote -v               # List remotes
git remote add origin <url> # Add remote
git fetch                   # Fetch all remotes
git fetch --prune           # Fetch and remove deleted remote branches
git pull                    # Fetch + merge
git pull --rebase           # Fetch + rebase (cleaner history)
git push                    # Push current branch
git push -u origin <branch> # Push and set upstream
git push --force-with-lease # Force push (safer than --force)
git push origin --delete <branch> # Delete remote branch
```

---

## Diff & Log

```bash
git diff                    # Unstaged changes
git diff --staged           # Staged changes
git diff <branch1>..<branch2> # Between branches
git log                     # Full log
git log --oneline           # Compact log
git log --oneline --graph   # With branch graph
git log --author="Name"     # Filter by author
git log -p <file>           # Show changes to a file over time
git log -S "search term"    # Find commits that added/removed text
git show <commit>           # Show a commit's details
git blame <file>            # Show who changed each line
```

---

## Stash

```bash
git stash                   # Stash working changes
git stash push -m "message" # Stash with a name
git stash list              # List stashes
git stash pop               # Apply and remove latest stash
git stash apply stash@{2}   # Apply without removing
git stash drop stash@{2}    # Delete a stash
git stash clear             # Delete all stashes
git stash branch <name>     # Create a branch from a stash
```

---

## Rebase

```bash
git rebase <branch>         # Rebase current onto branch
git rebase -i HEAD~3        # Interactive rebase (last 3 commits)
git rebase --continue       # Continue after resolving conflict
git rebase --abort          # Abort and return to previous state
git rebase --skip           # Skip a conflicting commit
```

### Interactive rebase commands
| Command | Meaning |
|---|---|
| `pick` | Keep commit as-is |
| `reword` | Edit commit message |
| `edit` | Pause to amend commit |
| `squash` | Merge into previous commit |
| `fixup` | Like squash, discard message |
| `drop` | Remove commit |

---

## Undoing

```bash
git reset HEAD~1            # Undo last commit (keep changes staged)
git reset --soft HEAD~1     # Same as above
git reset --mixed HEAD~1    # Undo last commit (unstage changes)
git reset --hard HEAD~1     # Undo and discard changes (dangerous!)
git revert <commit>         # Create a new commit that undoes one
git checkout -- <file>      # Discard unstaged changes in a file
git restore <file>          # Same (modern syntax)
git clean -fd               # Remove untracked files and directories
```

---

## Cherry-pick

```bash
git cherry-pick <commit>    # Apply a commit to current branch
git cherry-pick A..B        # Apply a range of commits
git cherry-pick --no-commit # Apply without committing
```

---

## Tags

```bash
git tag                     # List tags
git tag v1.0.0              # Create lightweight tag
git tag -a v1.0.0 -m "msg" # Create annotated tag
git push origin v1.0.0      # Push a tag
git push origin --tags      # Push all tags
git tag -d v1.0.0           # Delete local tag
git push origin :refs/tags/v1.0.0 # Delete remote tag
```

---

## Bisect

```bash
git bisect start
git bisect bad              # Current commit is bad
git bisect good v1.0.0      # Mark a known-good commit
# Git checks out midpoint — test, then:
git bisect good             # or: git bisect bad
# Repeat until Git finds the culprit
git bisect reset            # Return to original HEAD
```

---

## Submodules

```bash
git submodule add <url> <path>    # Add submodule
git submodule update --init       # Initialize after clone
git submodule update --remote     # Pull latest from submodule
git submodule foreach git pull    # Update all submodules
```

---

## Advanced

```bash
# Find commits that touched a string
git log -S "function_name" --source --all

# Show what a branch would look like merged
git log main..feature --oneline

# Export a range as patches
git format-patch main..feature -o patches/

# Apply a patch file
git apply patches/0001-my-change.patch

# List files changed between two branches
git diff --name-only main..feature
```

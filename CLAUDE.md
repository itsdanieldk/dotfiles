# CLAUDE.md

## Rules

- **Never run `./install`, `stow` or `brew install`**: they mutate the live machine. Edit and report.
- **No git writes** (commit, push, stash, branch, stage, rewrite) unless asked in that message.
- `HEAD`, the index and disk may all differ: the user stages selectively.

## Layout

Each non-hidden top-level dir is a stow package mirroring `$HOME` (`zsh/.zshrc` → `~/.zshrc`).

- Package roots hold only real `$HOME` paths. Repo tooling lives in dotted dirs, which `install`'s `*(/)` skips.
- **`--no-folding` is mandatory**, or `~/.ssh` and `~/.claude` become repo symlinks and apps write secrets into git.
- A new file needs a re-stow: `stow -d ~/dotfiles -t ~ --no-folding -R <pkg>`. Edits apply at once.
- Adding or removing a package: update the README's package table.
- No `.stow-local-ignore`: it replaces stow's defaults, which skip VCS files and `*~` backups.
- Notes for `install`, the Brewfile, and shell/ssh/git load order are path-scoped rules in `.claude/rules/`.

## Checks

`.githooks/checks.zsh` is the pre-commit hook (`--staged`, on the index) and CI (on the tree); no `set -e` on purpose. `core.hooksPath` is set repo-locally, never in the tracked `.gitconfig`. `/dotfiles-check` is the full run.

## Secrets and ignores

- `/.gitignore` allowlists inside `ssh/`, `claude/`, `gh/`, `k9s/` and `git/`: **a new tracked file there needs its own `!` line.**
- `git/.config/git/config-work` and `claude/.claude/CLAUDE.md` stay untracked.
- `git/.config/git/ignore` applies to every repo on the machine; keep it conservative.

## Conventions

- `# ====` banners; `install` and the Brewfile add `# --- Sub-section ---`.
- Comments: one terse line, preferably trailing, only where losing it lets a bug back in. Never restate code.
- Ghostty and `.gitignore` have no trailing comments (`x  # note` breaks the line): put them on their own line.

## Vendored files

MIT, listed in `LICENSE.md` and the README; keep their licence headers.

- `claude/.claude/statusline.sh` (ClaudeCodeStatusLine): stay bash 3.2-compatible, don't restyle.
- The btop, Ghostty and k9s Catppuccin Frappé themes; the full MIT text is in `LICENSE.md`.

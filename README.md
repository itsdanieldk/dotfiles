# dotfiles

**⚙️ macOS configuration for Apple Silicon, managed with [GNU Stow](https://www.gnu.org/software/stow/)**

[![check](https://github.com/itsdanieldk/dotfiles/actions/workflows/check.yml/badge.svg)](https://github.com/itsdanieldk/dotfiles/actions/workflows/check.yml)
[![License: Unlicense](https://img.shields.io/badge/license-Unlicense-blue.svg)](LICENSE.md)
![macOS arm64](https://img.shields.io/badge/macOS-arm64-000000.svg?logo=apple)
![zsh](https://img.shields.io/badge/shell-zsh-4EAA25.svg)

Every non-hidden top-level directory is a stow package that mirrors `$HOME`: `zsh/.zshrc` becomes `~/.zshrc`. One
interactive `./install` sets up the rest.

- **Leaf-only symlinks** — `--no-folding` keeps `~/.ssh` and `~/.claude` real directories, so secrets stay out of git
- **One installer** — asks before each step, and skips what is already there
- **Catppuccin Frappé everywhere** — Ghostty, Neovim, AeroSpaceBar, riftborders, bat, btop, delta, fzf, k9s, lazygit
- **Private by default** — telemetry off except in Claude Code, allowlist `.gitignore`s for credentials
- **Checked** — a pre-commit hook and CI run gitleaks, zsh syntax, shellcheck, config parsing and Brewfile lint

> **Apple Silicon only.** Every Homebrew path assumes `/opt/homebrew`, and `install` exits on an Intel Mac.

## Install

```zsh
git clone https://github.com/itsdanieldk/dotfiles.git ~/dotfiles
cd ~/dotfiles && ./install
```

`install` asks before each step: Xcode Command Line Tools, Homebrew, the Brewfile packages, stow, then macOS defaults.

| Flag | Effect |
|------|--------|
| `--yes`, `-y` | Yes to every prompt except the security-weakening one. Prime sudo first with `sudo -v` |
| `--adopt` | Resolve stow conflicts by moving `$HOME` files into the repo. **Destructive** — review `git diff` after |
| `--allow-insecure` | With `--yes`, also accept the security-weakening prompt |

## Packages

| Package | Contents |
|---------|----------|
| `aerospace` | AeroSpace config based on the upstream default: six workspaces with apps pinned to them, 8 px gaps, and Option moved to Caps Lock, so Option still types `[ ] { } \`; Hyperkey makes Caps Lock Esc on tap and ⌃⌥⌘ on hold; starts at login and launches AeroSpaceBar and riftborders |
| `aerospacebar` | AeroSpaceBar config: a flat native look in Catppuccin Frappé colours with a capsule behind the active workspace only (`background-opacity` must stay above 0, or it disappears), the focused app's name, all six workspaces shown even when empty; `install` points the app at the repo file, because its saves would replace the symlink |
| `bat` | Theme and style |
| `btop` | Catppuccin theme; `install` seeds `btop.conf`, which btop rewrites on exit |
| `claude` | Claude Code settings that deny reads of keys, credentials and `.env` files, and git, GitHub and deploy writes; a vendored statusline |
| `gh` | GitHub CLI config; the token in `hosts.yml` stays untracked |
| `ghostty` | IosevkaTerm Nerd Font Mono; left Option as Alt, so right Option still types Danish characters; `ctrl+shift+space` vi mode for scrollback, search and splits; Caps Lock+Enter toggles the quick terminal from any app |
| `git` | delta, LFS, SSH-signed commits and tags, global ignore |
| `hushlogin` | Silences "Last login" |
| `k9s` | Transparent Catppuccin skin; `.zprofile` points `K9S_CONFIG_DIR` at `~/.config/k9s` |
| `lazygit` | Catppuccin theme, delta diffs |
| `nvim` | lazy.nvim with Catppuccin, lualine, Neo-tree, Telescope, Treesitter, gitsigns, which-key and snacks (dashboard, notifier, zen, lazygit, terminal, scratch, words); Mason-installed `lua_ls` and `elixirls`; blink.cmp completion; conform.nvim formatting (stylua, mix, prettier); system clipboard; `æ`/`ø`/`å` stand in for `[`/`]`/`@` on the Danish layout; `<leader>h` opens a keymap cheat sheet |
| `riftborders` | Catppuccin Lavender border around the focused window only, never on World of Warcraft |
| `ssh` | Keychain agent, hardened algorithms |
| `zsh` | zimfw with the minimal prompt, completions, fzf-tab, syntax highlighting, substring search and autosuggestions; fzf, zoxide |

`.claude/` holds this repo's own Claude Code skills, path-scoped rules and hooks, not a `$HOME` config.

## Homebrew

`install` lists what [`Brewfile`](Brewfile) declares but the machine lacks, asks once, and runs
`brew bundle install --no-upgrade`; upgrades stay a deliberate `brew upgrade`. It mirrors the machine 1:1 (formulae,
casks and App Store apps). The only third-party taps are `acsandmann/tap`,
`anthonymaley/musictui`, `gigalixir/brew`, `nikitabobko/tap` and `rdrkr/tap`, all declared `trusted: true`.

## Machine-local files

Untracked and optional; each is read only if it exists.

| File | Holds |
|------|-------|
| `~/.ssh/config.local` | Extra SSH hosts, read before `Host *` |
| `git/.config/git/config-work` | The work identity for repos under `~/work/` |
| `claude/.claude/CLAUDE.md` | Global Claude Code instructions, linked to `~/.claude/CLAUDE.md` |

## macOS defaults

| Area | Changes |
|------|---------|
| Finder | Extensions, path and status bars; list view, folders first; new windows at home; empty desktop; visible `~/Library`; Trash emptied after 30 days; no `.DS_Store` on network or USB volumes |
| Dock & desktop | Hidden on the left edge, 36 px tiles magnifying to 64 px, no recents, Spaces keep their order, no Quick Note hot corner, wallpaper click keeps windows; Mission Control groups windows by app, no drag-to-edge tiling, no window-opening animation, ctrl-cmd-drag moves windows |
| Keyboard | Fastest key repeat System Settings allows, no accent picker, no text substitutions, full keyboard access, Globe key off; Hyperkey makes Caps Lock Esc on tap and ⌃⌥⌘ on hold (launch at login stays a toggle in its settings) |
| Screenshots | To the clipboard without a shadow; recordings to `~/Pictures/Screenshots` |
| Miscellaneous | Expanded save and print dialogs, local saves instead of iCloud, no swipe navigation, seconds in the clock, no Time Machine prompts, plain-text TextEdit |
| Gatekeeper | Optional: no first-run warning for downloaded apps. Skipped by `--yes` unless `--allow-insecure` |

## Privacy

Telemetry is off for dotnet, azure-cli and Homebrew (`.zprofile`) and gh (`config.yml`). Claude Code has only error
reporting off (its settings `env`). The vendored statusline calls only Anthropic's usage API; its update check is off.

## License

[Unlicense](LICENSE.md), except these vendored MIT files:

- `claude/.claude/statusline.sh`, from [ClaudeCodeStatusLine](https://github.com/daniel3303/ClaudeCodeStatusLine):
  Copyright (c) 2025 Daniel Oliveira
- The btop, Ghostty and k9s themes, from [Catppuccin](https://github.com/catppuccin): Copyright (c) 2021 Catppuccin

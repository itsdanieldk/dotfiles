---
paths:
    - "zsh/**"
    - "ssh/**"
    - "git/**"
---

# Load order (wrong order breaks silently)

- `.zimrc`: completion defs → `completion` → fzf-tab → widget wrappers; Catppuccin → syntax highlighting → history-substring-search; autosuggestions last; `git-info` before `minimal`.
- `.zshrc`: keymap, `WORDCHARS` and plugin vars before zim's `init.zsh`; zstyle overrides, history sizes and `ZSH_HIGHLIGHT_HIGHLIGHTERS` after it.
- `.zprofile`: `typeset -U path PATH fpath FPATH` first (repeated in `.zshrc` for non-login shells).
- Optional sources use `if [[ -r f ]]; then source f; fi`: `[[ ]] && source` leaves `$?=1` and the first prompt's λ turns red.
- `ssh/.ssh/config`: first match wins; Includes above `Host *`, which stays last. Never pin `KexAlgorithms` (it strips with `-`); legacy hosts get `+` values in `config.local`.
- `.gitconfig`: `[includeIf "gitdir/i:~/work/"]` stays last (`/i`: case-insensitive FS). `[delta]` is the single source of truth.

---
paths:
    - "install"
---

# install

zsh, `set -eu` + `pipefail`; shellcheck can't parse it.

- arm64 and `/opt/homebrew` only; no `/usr/local` fallback.
- `set -e`: keep a bare `(( ))`/`[[ ]]` inside `if`; never end a function with `[[ ]] && cmd`.
- The Brewfile is read on FD 3, or `ask()`'s `read -q` eats its lines.
- `brew_needs_trust` runs before `jq` exists; both guards at its top are load-bearing.
- `brew install --formula` is deliberate: a bare install can pick a same-named cask.
- Failures warn and continue. Fatal only: stow conflict (1), unknown flag (2), non-arm64 (3).

---
paths:
    - "install"
---

# install

zsh, `set -eu` + `pipefail`; shellcheck can't parse it.

- arm64 and `/opt/homebrew` only; no `/usr/local` fallback.
- `set -e`: keep a bare `(( ))`/`[[ ]]` inside `if`; never end a function with `[[ ]] && cmd`.
- Packages: one `brew bundle install --no-upgrade` after one prompt, no per-package prompts; never `--cleanup`.
- Failures warn and continue. Fatal only: stow conflict (1), unknown flag (2), non-arm64 (3).

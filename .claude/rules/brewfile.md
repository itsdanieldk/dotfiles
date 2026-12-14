---
paths:
    - "Brewfile"
    - "install"
---

# Brewfile

Installed by `install` via `brew bundle install --no-upgrade`; the pre-commit hook parses it with `brew bundle list`.

- One `Brewfile` for every Mac: no profiles, no untracked overlay.
- 1:1 with the machine: every on-request formula, cask and `mas` app is declared; VS Code extensions aren't managed. `brew "mas"` must come before the `mas` entries.
- Canonical names only — the drift checks compare canonical names: `brew info --formula --json=v2 <name> | jq -r '.formulae[0].name'`.
- Taps go in a `# Taps` block above their packages, each with `trusted: true` once the user agrees to trust it; prefer homebrew-core.
- New entries go under the matching `# --- Section ---`.

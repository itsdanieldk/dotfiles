---
paths:
    - "Brewfile"
    - "install"
---

# Brewfile

Parsed by `install`'s regex, not `brew bundle`; anything else is silently skipped.

- One `Brewfile` for every Mac: no profiles, no untracked overlay.
- 1:1 with the machine: every on-request formula, cask and `mas` app is declared; VS Code extensions aren't managed. `brew "mas"` must come before the `mas` entries.
- Canonical names only — an alias is re-prompted every run: `brew info --formula --json=v2 <name> | jq -r '.formulae[0].name'`.
- Taps go in a `# Taps` block above their packages; prefer homebrew-core.
- New entries go under the matching `# --- Section ---`.

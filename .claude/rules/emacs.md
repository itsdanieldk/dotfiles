---
paths:
    - "emacs/**"
---

# Emacs

- Terminal-only, for quick edits: the emacs-plus cask is a GUI build, so every launcher passes `-nw`; packages via `use-package` from GNU/NonGNU ELPA and MELPA. Ask before adding a package or setting.
- `custom-file` lives outside the repo, or Customize writes through the stow link.
- A `~/.emacs.d` or `~/.emacs` shadows `~/.config/emacs`.

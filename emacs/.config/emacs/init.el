;;; init.el -*- lexical-binding: t -*-

(setq custom-file (locate-user-emacs-file "custom.el"))  ; else Customize writes through the stow link into the repo
(load custom-file t)

(setq inhibit-startup-message t
      visible-bell t)
(menu-bar-mode -1)

(editorconfig-mode 1)  ; off by default, and vanilla indents with tabs

(with-eval-after-load 'package
  (add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t))
(setq use-package-always-ensure t)  ; fetches the archive list on first install, so no refresh at startup

(load-theme 'wombat t)

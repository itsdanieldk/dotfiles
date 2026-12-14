#!/usr/bin/env zsh
# ============================================================
# Repo checks
# ============================================================
# --staged checks the index (pre-commit: the user stages selectively); without it, the tracked tree (CI).
# No set -e: every check runs, and the exit status says whether any failed.
setopt pipefail

cd "$(git rev-parse --show-toplevel)" || exit 1

staged=false
if [[ ${1-} == --staged ]]; then staged=true; fi

fail=0
problem() { print -u2 -P "%F{red}✘%f $1"; fail=1 }

content() {
    if $staged; then git show ":$1"; else cat -- "$1"; fi
}

if $staged; then
    files=(${(f)"$(git diff --cached --name-only --diff-filter=ACMR)"})
else
    files=(${(f)"$(git ls-files)"})
fi


# --- zsh syntax ---
for f in ${(M)files:#(install|zsh/.zshrc|zsh/.zprofile|zsh/.zimrc|.githooks/*)}; do
    content $f | zsh -n || problem "zsh syntax: $f"
done


# --- Brewfile ---
if (( ${files[(Ie)Brewfile]} )); then
    # brew bundle's own parser: unknown verbs and a mas line without id: fail here instead of at install.
    if command -v brew >/dev/null; then
        content Brewfile | HOMEBREW_NO_AUTO_UPDATE=1 brew bundle list --all --file=- >/dev/null \
            || problem "Brewfile: brew bundle can't parse it"
    fi
    dups=$(content Brewfile | grep -oE '^(brew|cask|tap|mas)[[:space:]]+"[^"]+"' | sort | uniq -d)
    if [[ -n $dups ]]; then
        problem "declared more than once in Brewfile:"
        print -u2 -r -- "$dups"
    fi
fi


# --- Structured configs ---
# A parse error makes the app fall back to its defaults without a word.
if command -v jq >/dev/null; then
    for f in ${(M)files:#*.json}; do
        content $f | jq empty 2>/dev/null || problem "invalid JSON: $f"
    done
fi
if command -v yq >/dev/null; then
    for f in ${(M)files:#*.(yml|yaml)}; do
        content $f | yq -p yaml . - >/dev/null 2>&1 || problem "invalid YAML: $f"
    done
    for f in ${(M)files:#*.toml}; do
        content $f | yq -p toml . - >/dev/null 2>&1 || problem "invalid TOML: $f"
    done
fi


# --- Emacs Lisp ---
# An unbalanced form ends init.el mid-file: Emacs keeps what it already evaluated and skips the rest.
if command -v emacs >/dev/null; then
    for f in ${(M)files:#*.el}; do
        emacs --batch -Q --eval '(with-temp-buffer (insert-file-contents (pop command-line-args-left)) (emacs-lisp-mode) (check-parens))' \
            =(content $f) >/dev/null 2>&1 || problem "unbalanced Emacs Lisp: $f"
    done
fi


# --- Ghostty ---
# =(…) only expands as a whole word, hence the anonymous function.
ghostty=/Applications/Ghostty.app/Contents/MacOS/ghostty
if [[ -x $ghostty ]] && (( ${files[(Ie)ghostty/.config/ghostty/config]} )); then
    () { $ghostty +validate-config --config-file=$1 } =(content ghostty/.config/ghostty/config) \
        || problem "invalid Ghostty config: ghostty/.config/ghostty/config"
fi


# --- Shell scripts ---
if command -v shellcheck >/dev/null; then
    for f in ${(M)files:#*.sh}; do
        content $f | shellcheck -S warning -e SC1091 - || problem "shellcheck: $f"
    done
fi


# --- Lua ---
# Syntax errors and drift from .stylua.toml, which format-on-save enforces.
if command -v stylua >/dev/null; then
    for f in ${(M)files:#*.lua}; do
        content $f | stylua --check --stdin-filepath $f - >/dev/null || problem "stylua: $f"
    done
fi


# --- Secrets ---
# The repo is public.
if command -v gitleaks >/dev/null; then
    if $staged; then
        gitleaks git --pre-commit --staged --redact --no-banner . || problem "gitleaks found a secret"
    else
        gitleaks git --redact --no-banner . || problem "gitleaks found a secret"
    fi
else
    print -u2 "gitleaks not installed; secret scan skipped."
fi

exit $fail

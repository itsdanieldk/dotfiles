# ============================================================
# PATH hygiene
# ============================================================
# Every login shell re-runs this file and appends, so dedupe as we go.
typeset -U path PATH fpath FPATH


# ============================================================
# Telemetry
# ============================================================
export DOTNET_CLI_TELEMETRY_OPTOUT=1            # dotnet CLI
export AZURE_CORE_COLLECT_TELEMETRY=0           # azure-cli
export HOMEBREW_NO_ANALYTICS=1                  # Homebrew


# ============================================================
# Homebrew
# ============================================================
[[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Keg-only: never linked into /opt/homebrew/bin.
[[ -d /opt/homebrew/opt/postgresql@17/bin ]] && path=(/opt/homebrew/opt/postgresql@17/bin $path)


# ============================================================
# JetBrains
# ============================================================
export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"


# ============================================================
# .NET
# ============================================================
export DOTNET_NOLOGO=1

# /etc/paths.d/dotnet-cli-tools holds a literal "~" path_helper never expands.
export PATH="$PATH:$HOME/.dotnet/tools"


# ============================================================
# k9s
# ============================================================
export K9S_CONFIG_DIR=$HOME/.config/k9s  # macOS default is ~/Library/Application Support/k9s


# ============================================================
# OrbStack
# ============================================================
if [[ -r ~/.orbstack/shell/init.zsh ]]; then source ~/.orbstack/shell/init.zsh; fi

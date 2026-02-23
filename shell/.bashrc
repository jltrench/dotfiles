[[ $- != *i* ]] && return

PS1='[\u@\h \W]\$ '

_bashrc_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [[ -f "$_bashrc_dir/aliases.sh" ]]; then
  source "$_bashrc_dir/aliases.sh"
fi
unset _bashrc_dir

if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate bash)"
fi

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init bash)"
fi

if [[ -d "$HOME/.local/share/pnpm" ]]; then
  export PNPM_HOME="${PNPM_HOME:-$HOME/.local/share/pnpm}"
  case ":$PATH:" in
    *":$PNPM_HOME:"*) ;;
    *) export PATH="$PNPM_HOME:$PATH" ;;
  esac
fi

if [[ -d "$HOME/.opencode/bin" ]]; then
  export PATH="$HOME/.opencode/bin:$PATH"
fi

if [[ -f "$HOME/.bashrc.local" ]]; then
  source "$HOME/.bashrc.local"
fi

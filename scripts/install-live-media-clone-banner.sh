#!/usr/bin/env bash
set -euo pipefail

# Live Media clone banner installer.
# Installs a shell function that displays the banner only when cloning
# repositories owned by LiveMedia48. It does not run project code.

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/live-media48"
BANNER_FILE="$CONFIG_DIR/git-clone-banner.sh"
mkdir -p "$CONFIG_DIR"

cat > "$BANNER_FILE" <<'BANNER'
# Live Media banner for LiveMedia48 Git clones only.
git() {
  if [[ "${1-}" == "clone" ]] && case " $* " in *github.com[:/]LiveMedia48/*) true ;; *) false ;; esac; then
    printf '\n\033[1;32m'
    if command -v figlet >/dev/null 2>&1; then
      figlet -f standard "Live Media"
      printf '\033[0;91m'
      figlet -f standard -w 200 "Entertainment"
    else
      printf '  _     _ ve Media\n'
      printf ' | |   (_)\n'
      printf ' | |    _   _____\n'
      printf ' | |   | | /  ___/\n'
      printf ' | |___| | \___  \n'
      printf ' \_____/_/ /_____/\n'
      printf '       Entertainment\n'
    fi
    printf '\033[0;90m'
    printf '%s\n' 'DEVELOPMENT • AUTOMATION • OPEN SOURCE • AI INNOVATION • DIGITAL SOLUTIONS'
    printf '\033[0m\n'
  fi
  command git "$@"
}
BANNER

add_source() {
  local rc="$1"
  local line='[[ -f "${XDG_CONFIG_HOME:-$HOME/.config}/live-media48/git-clone-banner.sh" ]] && source "${XDG_CONFIG_HOME:-$HOME/.config}/live-media48/git-clone-banner.sh"'
  touch "$rc"
  if ! grep -Fq 'live-media48/git-clone-banner.sh' "$rc"; then
    printf '\n# Live Media: show branding only before cloning LiveMedia48 repositories\n%s\n' "$line" >> "$rc"
  fi
}

case "${SHELL##*/}" in
  zsh) add_source "$HOME/.zshrc" ;;
  bash) add_source "$HOME/.bashrc" ;;
  *)
    echo "Unsupported shell: ${SHELL##*/}. Add the source line from README manually."
    exit 1
    ;;
esac

echo "Live Media clone banner installed."
echo "Open a new terminal, then use git clone for a LiveMedia48 GitHub repository."

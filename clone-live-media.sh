#!/usr/bin/env bash
set -euo pipefail

# Live Media one-shot clone launcher.
# Usage: bash clone-live-media.sh <repository-url> [git-clone-options...]
# No shell startup files or system settings are modified.

if [[ $# -lt 1 ]]; then
  echo "Usage: bash clone-live-media.sh <repository-url> [git clone options]" >&2
  exit 2
fi

repo_url="$1"
shift

case "$repo_url" in
  https://github.com/LiveMedia48/*|git@github.com:LiveMedia48/*)
    ;;
  *)
    echo "This launcher is only for repositories owned by LiveMedia48." >&2
    exit 2
    ;;
esac

printf '\n\033[1;32m'
if command -v figlet >/dev/null 2>&1; then
  figlet -f standard "Live Media"
  printf '\033[0;91m'
  figlet -f standard -w 200 "Entertainment"
else
  printf 'Live Media\n'
  printf '\033[0;91mEntertainment\n'
fi
printf '\033[0;90m'
printf '%s\n' 'DEVELOPMENT • AUTOMATION • OPEN SOURCE • AI INNOVATION • DIGITAL SOLUTIONS'
printf '\033[0m\n'

exec git clone "$repo_url" "$@"

#!/usr/bin/env bash
set -euo pipefail

# Live Media one-shot clone launcher.
# Uses the bundled FIGlet Standard font; no FIGlet package is required.
# It does not edit shell startup files or system settings.

if [[ $# -lt 1 ]]; then
  echo "Usage: bash clone-live-media.sh <repository-url> [git clone options]" >&2
  exit 2
fi

repo_url="$1"
shift

case "$repo_url" in
  https://github.com/LiveMedia48/*|git@github.com:LiveMedia48/*) ;;
  *)
    echo "This launcher is only for repositories owned by LiveMedia48." >&2
    exit 2
    ;;
esac

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
font_file="$tmp_dir/standard.flf"

font_url="https://raw.githubusercontent.com/LiveMedia48/LiveMedia48-Template/main/fonts/standard.flf"
if ! curl -fsSL "$font_url" -o "$font_file"; then
  echo "Could not retrieve the bundled Live Media banner font." >&2
  exit 1
fi

render_figlet_standard() {
  local banner_text="$1"
  awk -v text="$banner_text" '
    FNR == 1 {
      split($0, header, " ")
      height = header[2]
      comment_lines = header[6]
      glyph_code = 32
      next
    }
    FNR <= comment_lines + 1 { next }
    {
      line = $0
      sub(/\r$/, "", line)
      sub(/@+$/, "", line)
      gsub(/\\$/, " ", line)
      glyph_row++
      glyph[ glyph_code, glyph_row ] = line
      if (glyph_row == height) {
        glyph_code++
        glyph_row = 0
        if (glyph_code == 127) exit
      }
    }
    END {
      alphabet = " !\"#$%&\047()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~"
      for (row = 1; row <= height; row++) {
        output = ""
        for (i = 1; i <= length(text); i++) {
          ch = substr(text, i, 1)
          code = index(alphabet, ch) + 31
          if (code >= 32 && code <= 126) output = output glyph[code, row] " "
        }
        sub(/[[:space:]]+$/, "", output)
        print output
      }
    }
  ' "$font_file"
}

printf '\n\033[1;32m'
render_figlet_standard "Live Media"
printf '\033[0;91m'
render_figlet_standard "Entertainment"
printf '\033[0;90m'
printf '%s\n' 'DEVELOPMENT • AUTOMATION • OPEN SOURCE • AI INNOVATION • DIGITAL SOLUTIONS'
printf '\033[0m\n'

git clone "$repo_url" "$@"

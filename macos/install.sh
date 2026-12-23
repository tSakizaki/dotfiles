#!/bin/bash
# macos/home 以下を $HOME へコピーする。
#   ./install.sh          何が変わるかを表示するだけ（変更しない）
#   ./install.sh --apply  反映する（既存ファイルは ~/.dotfiles-backup/<日時>/ に退避）
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
apply=false
case "${1:-}" in
  "") ;;
  --apply) apply=true ;;
  *) echo "usage: $0 [--apply]" >&2; exit 2 ;;
esac
backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

put() { # put <コピー元> <$HOME からの相対パス>
  local src="$1" rel="$2" dst="$HOME/$2"
  if [ -e "$dst" ] && cmp -s "$src" "$dst"; then echo "same    $rel"; return; fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then echo "update  $rel"; else echo "new     $rel"; fi
  $apply || return 0
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mkdir -p "$backup/$(dirname "$rel")"
    mv "$dst" "$backup/$rel"
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
}

while IFS= read -r -d '' f; do
  put "$f" "${f#"$here/home/"}"
done < <(find "$here/home" -type f ! -name .DS_Store -print0)

# 以前からリポジトリ直下にあるファイルのうち、今も使っているもの
for rel in .zsh/git-prompt.sh .zsh/git-completion.bash .vim/rc/dein.toml; do
  put "$here/../$rel" "$rel"
done

if $apply; then
  if [ -d "$backup" ]; then echo "backup: $backup"; fi
else
  echo "(確認のみ。反映するには --apply)"
fi

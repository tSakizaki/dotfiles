# macOS の設定（2026年版）

リポジトリ直下の古い設定はそのまま残し、現在の Mac の設定をここにまとめています。

- `home/` … `$HOME` と同じ配置の設定ファイル
- `Brewfile` … Homebrew のパッケージ（`brew bundle --file=macos/Brewfile`）
- `install.sh` … 引数なしで確認のみ、`--apply` で反映（既存ファイルは `~/.dotfiles-backup/` に退避）

このリポジトリは公開なので、会社用の設定や個人情報は次のファイルに書きます。

- `~/.zshrc.local`
- `~/.gitconfig.local`（`[user]` の `name` / `email` など）

`--apply` の前にこの2つを用意してください。

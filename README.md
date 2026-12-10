# dotfiles

[Ubuntu on WSL](https://ubuntu.com/desktop/wsl) と [macOS](https://www.apple.com/macos/) の開発環境を構築する dotfiles です。

## 🚀 Installation

### Ubuntu on WSL

```sh
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply Hiratake
```

#### Optional Git commit signing on WSL

<details>

<summary>SSH signing setup</summary>

対話形式のセットアップでは、Git の SSH コミット署名を設定するか尋ねられます。有効にする場合は、SSH 公開鍵または `.pub` ファイルの絶対パス（`~/` も可）を入力してください。SSH エージェントまたは署名プログラムから、公開鍵に対応する秘密鍵を利用できるようにしておいてください。

セットアップ済みの端末では、`chezmoi init` で設定を入力し直し、`chezmoi apply ~/.config/git/config` で Git の設定を反映します。

##### Using 1Password

1. Windows 側の 1Password で署名に使う SSH キーを開き、メニューの「コミットの署名を設定する」を選びます。
2. WSL 用に設定するチェックボックスを選び、Git の設定スニペットをコピーします。
3. chezmoi の質問で SSH コミット署名と別の署名プログラムの使用を有効にし、スニペットの `=` より右側の値を入力します。

| chezmoi の入力項目 | スニペットからコピーする値 |
|:--|:--|
| SSH 公開鍵 | `[user]` の `signingkey` の値（`ssh-ed25519` などの鍵種別を含む公開鍵） |
| SSH 署名プログラムの絶対パス | `[gpg "ssh"]` の `program` の値（引用符を除いた、`/mnt/c/…/op-ssh-sign-wsl.exe` などのパス） |

`gpg.format = ssh` と `commit.gpgsign = true` は chezmoi が設定します。[1Password のコミット署名ガイド](https://www.1password.dev/ssh/git-commit-signing) · [1Password の WSL 向け手順](https://www.1password.dev/ssh/integrations/wsl#sign-git-commits-with-ssh)

##### Manual configuration

`~/.config/git/signing.local` に署名設定を直接記述することもできます。同じ項目が複数の設定にある場合は、このファイルの設定が優先されます。

```gitconfig
[user]
  signingKey = ~/.ssh/id_ed25519.pub
[gpg]
  format = ssh
[commit]
  gpgSign = true
```

1Password などの署名プログラムを使う場合は、同じファイルの `[gpg "ssh"]` セクションに `program` を設定してください。

</details>

### macOS

Homebrew を導入していない場合は、ターミナルで公式インストーラーを実行してください。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

インストールが完了したら、表示される **Next steps** に従って `brew` を `PATH` に追加してください。インストーラーで Xcode Command Line Tools を導入できなかった場合は、`xcode-select --install` を実行し、インストールの完了を待ってください。

開発ツールの導入が済み、ターミナルで `brew --version` が実行できることを確認したら、次のコマンドで dotfiles をセットアップします。

```sh
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply Hiratake
```

## 🔡 Fonts

Zsh のテーマに [Powerlevel10k](https://github.com/romkatv/powerlevel10k) を使用しています。テーマのアイコンを表示するには、ホスト側に [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts) に対応したフォントをインストールしてください。推奨フォントは [Meslo Nerd Font](https://github.com/romkatv/powerlevel10k#fonts) です。

## 📃 License

MIT

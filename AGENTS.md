# Agent Instructions

このファイルは、Codex や Claude Code、GitHub Copilot などの AI ツールがこのリポジトリについて理解したり、作業を行う際に遵守すべき事項などをまとめたりしたものです。  
スクリプトや設定ファイルを追加・変更したり、ドキュメントを更新したりする際には、以下のコンテキストと規約を厳守して回答・コード生成を行なってください。

規約を変更する場合は、このファイルもしくは `.agents/docs/` 内のファイルを更新し、`README.md` や `.github/CONTRIBUTING.md` に重複して記載しないでください。

## Project Overview

開発環境を、[chezmoi](https://www.chezmoi.io/) を用いて macOS もしくは Ubuntu on WSL 上に構築する dotfiles です。

## Project Structure

`.chezmoiroot` で `home/` をソースディレクトリに指定しているため、chezmoi が管理するファイルは全て `home/` 配下に置きます。リポジトリのルートにあるファイルは、ホームディレクトリには配置されません。

```
/
├── home/                                 # chezmoi のソースディレクトリ
│   ├── .chezmoiscripts/                  # chezmoi が実行するスクリプト
│   │   ├── run_before_all.sh.tmpl        # 全 OS 共通の事前処理
│   │   ├── run_before_wsl_00.sh.tmpl     # WSL の事前処理
│   │   ├── run_after_darwin_01.sh.tmpl   # macOS のツールのインストールと設定
│   │   └── run_after_wsl_01.sh.tmpl      # WSL のツールとインストールと設定
│   ├── .chezmoi.yaml.tmpl                # chezmoi の設定ファイルのテンプレート
│   ├── .chezmoiignore                    # 配置しないファイルの指定
│   ├── dot_bash_aliases.tmpl             # bash / ZSH 共通のエイリアス
│   ├── dot_bash_profile, dot_bashrc      # bash の設定
│   ├── dot_Brewfile                      # macOS で Homebrew からインストールするツール
│   ├── dot_config
│   │   ├── git/                          # Git の設定
│   │   ├── lima/                         # Lima の設定
│   │   └── mise                          # mise の設定
│   ├── dot_p10k.zsh                      # Powerlevel10k の設定
│   ├── dot_profile.tmpl                  # ログインシェルの設定
│   ├── dot_vim/, dot_vimrc               # Vim の設定
│   └── dot_zshrc                         # ZSH の設定
├── install.sh                            # リポジトリを clone 済みの場合のセットアップ用スクリプト
├── scripts/
│   └── check.sh                          # テンプレートとシェルスクリプトの確認用スクリプト
└── README.md                             # 利用者向けのドキュメント
```

## Commands

chezmoi は、`-S .` でこのリポジトリをソースディレクトリとして指定して実行します。`chezmoi apply` は実際にホームディレクトリのファイルを書き換えてスクリプトを実行するため、確認の際は必ず `--dry-run` や `diff` を使用してください。

```
chezmoi -S . diff                       # 適用した場合の差分を表示する
chezmoi -S . apply --dry-run --verbose  # 適用した場合の処理内容を表示する
chezmoi -S . cat ~/.profile             # テンプレートを展開した結果を表示する
chezmoi -S . execute-template < <file>  # テンプレートを展開した結果を表示する
chezmoi -S . data                       # テンプレート変数の一覧を表示する
bash -n <file>                          # Bash の構文をチェックする
zsh -n <file>                           # Zsh の構文をチェックする
./scripts/check.sh                      # 一時設定で macOS・WSL 向けのテンプレート展開とシェルの構文を確認する
```

`./scripts/check.sh` には chezmoi、Bash、Zsh が必要です。初期化時の対話入力は仮の値で確認します。確認対象と手順の詳細は、[chezmoi ドキュメントの「確認方法」](.agents/docs/chezmoi.md#確認方法)を参照してください。

## General Rules

- コメントや回答は、必ず日本語で行なってください。
- スクリプトや設定ファイルのコメント、見出しやスキップの通知、対話入力など、利用者に向けて表示する文言は日本語で記述してください（書き方は `chezmoi` ドキュメントを参照）。
- 作業を行う際、不明点がある場合には必ずユーザーに対して「こういうことですか？」と確認をしてから作業を進めるようにしてください。
- コードを新しく追加・変更する際には、まず何をするのか計画を立てた上で、ユーザーに「このような計画で進めようと思います」と提案してください。このとき、ユーザーから計画の修正を求められた場合には、計画を修正し、ユーザーへ再提案してください。
- `chezmoi apply`（`--dry-run` なし）、`install.sh`、`brew` / `apt` / `mise` のインストールコマンドなど、作業中のマシンの環境を変更するコマンドは、ユーザーの許可なく実行しないでください。
- macOS と WSL の両方に関わる変更を行う場合は、両方のスクリプト・設定に同じ変更が必要かを確認してください。片方のみを変更する場合は、その理由をユーザーに伝えてください。
- `home/` 配下のファイルを変更した際は、作業の最後に `./scripts/check.sh` を実行してください。
- 全てのコミットメッセージは [Conventional Commits](https://www.conventionalcommits.org/ja/) に従う必要があります。（例：`fix: armの場合のgcmのパスを修正`、`build: デフォルトのnodeとpnpmのバージョンを変更`）

## Instruction Priority

指示が矛盾する場合は、以下の優先順位に従ってください。

1. ユーザーの明示的な指示
2. このファイルの指示
3. `.agents/docs/` 配下のタスク別ドキュメント
4. その他の慣例や推測

## References

タスクに基づいて、以下を読み込みます。全てのファイルを一度に読み込むのではなく、関連するものだけを読み込むようにしてください。

| File | Description |
|:--|:--|
| `.agents/docs/chezmoi.md` | `home/` 配下のテンプレート・スクリプト・設定ファイルの追加・変更（命名規則、OS の分岐、べき等性） |

## Technology Stack

- dotfiles 管理 : chezmoi（テンプレートは Go の `text/template` と sprig の関数）
- スクリプト : bash
- シェル : ZSH（Zinit、Powerlevel10k）、bash
- パッケージ管理 : Homebrew（macOS）、apt（WSL）、pipx
- ランタイム管理 : mise（Node.js、pnpm、rust、ruby）
- 対象 OS : macOS（Apple Silicon / Intel）、Ubuntu on WSL（arm64 / amd64）
- エディタ設定 : EditorConfig、Prettier

## Template Variables

`home/.chezmoi.yaml.tmpl` で定義し、各テンプレートで使用する変数です。

| Variable | Description |
|:--|:--|
| `.name` | Git で使用するユーザー名（対話入力） |
| `.email` | Git で使用するメールアドレス（対話入力） |
| `.darwin` | macOS の場合に `true` |
| `.wsl` | WSL の場合に `true`（Linux かつカーネルのリリース名に `microsoft` を含む） |
| `.wslGitSigning.enabled` | WSL で chezmoi による Git の SSH コミット署名設定を有効にするか（対話入力） |
| `.wslGitSigning.key` | Git の署名に使う SSH 公開鍵または公開鍵ファイルのパス（対話入力） |
| `.wslGitSigning.program` | 1Password などの SSH 署名プログラムの WSL 上の絶対パス（任意の対話入力） |
| `.chezmoi.arch` | CPU アーキテクチャ（`arm64` / `amd64`） |

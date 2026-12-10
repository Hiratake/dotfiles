#!/bin/bash

set -uo pipefail

cd "$(dirname "$0")/.." || exit 1

for required_command in chezmoi bash zsh; do
  if ! command -v "$required_command" >/dev/null 2>&1; then
    printf -- '❌️ %s が見つかりません。\n' "$required_command" >&2
    exit 1
  fi
done

if command -v shellcheck >/dev/null 2>&1; then
  run_shellcheck=true
else
  run_shellcheck=false
  printf -- '❌️ ShellCheck が見つからないため、lint をスキップします。\n'
fi

# 実際の chezmoi 設定やホームディレクトリを使わずに展開する
if ! check_dir=$(mktemp -d "${TMPDIR:-/tmp}/dotfiles-check.XXXXXX"); then
  printf -- '❌️ 検証用の一時ディレクトリを作成できませんでした。\n' >&2
  exit 1
fi
trap 'rm -rf -- "$check_dir"' EXIT

chezmoi_command=(
  chezmoi -S .
  --destination "$check_dir/home"
  --cache "$check_dir/cache"
  --persistent-state "$check_dir/state"
)
systems=(darwin wsl)
test_name='Test User'
test_email='test@example.com'
init_template=home/.chezmoi.yaml.tmpl
errors=0

fail() {
  printf -- '❌️ %s\n' "$1" >&2
  errors=$((errors + 1))
}

# 仮の対話入力で初期化テンプレートを展開し、生成した設定から値を読み直す
bootstrap_config="$check_dir/bootstrap.yaml"
generated_config="$check_dir/generated.yaml"
if ! printf -- 'data: {}\n' >"$bootstrap_config"; then
  printf -- '❌️ 初期化用の一時設定を書き込めませんでした。\n' >&2
  exit 1
fi
if "${chezmoi_command[@]}" -c "$bootstrap_config" -o "$generated_config" execute-template \
    --init --stdinisatty=true \
    --promptString "❔️ Git のユーザー名を入力してください=$test_name" \
    --promptString "❔️ Git のメールアドレスを入力してください=$test_email" <"$init_template" &&
    git_identity=$("${chezmoi_command[@]}" -c "$generated_config" execute-template '{{ .name }}|{{ .email }}') &&
    [[ $git_identity == "$test_name|$test_email" ]]; then
  printf -- '✅️ %s の初期化と入力値を確認しました。\n' "$init_template"
else
  fail "$init_template の初期化または入力値の確認に失敗しました。"
fi

# 初期化以外のテンプレートと、チェックスクリプトで扱う配置時のシェルスクリプトを集める
if ! find home -type f \
    \( -name '*.tmpl' -o -name .chezmoiignore -o -path 'home/.chezmoiscripts/*.sh' \) \
    ! -path "$init_template" -print0 >"$check_dir/templates"; then
  printf -- '❌️ 検証対象のファイルを一覧にできませんでした。\n' >&2
  exit 1
fi

for system in "${systems[@]}"; do
  darwin=false
  wsl=false
  if [[ $system == darwin ]]; then
    darwin=true
  else
    wsl=true
  fi
  config="$check_dir/$system.yaml"
  if ! printf -- 'data:\n  darwin: %s\n  wsl: %s\n  name: "%s"\n  email: "%s"\n' \
      "$darwin" "$wsl" "$test_name" "$test_email" >"$config"; then
    fail "$system 用の一時設定を書き込めませんでした。"
    continue
  fi

  while IFS= read -r -d '' file; do
    label="$file ($system)"
    case "$file" in
      *.tmpl|*/.chezmoiignore)
        if ! rendered=$("${chezmoi_command[@]}" -c "$config" execute-template <"$file"); then
          fail "$label のテンプレート展開に失敗しました。"
          continue
        fi
        ;;
      *)
        if ! rendered=$(<"$file"); then
          fail "$label の読み込みに失敗しました。"
          continue
        fi
        ;;
    esac
    case "$file" in
      *.sh|*.sh.tmpl|home/dot_profile.tmpl|home/dot_bash_aliases.tmpl)
        if ! bash -n <<<"$rendered"; then
          fail "$label の Bash 構文チェックに失敗しました。"
          continue
        fi
        ;;
    esac
    if [[ $run_shellcheck == true && $file == home/.chezmoiscripts/* ]] &&
        ! shellcheck --shell=bash --severity=warning - <<<"$rendered"; then
      fail "$label の ShellCheck に失敗しました。"
      continue
    fi
    printf -- '✅️ %s を確認しました。\n' "$label"
  done <"$check_dir/templates"
done

# OS 分岐のないシェル設定の構文を確認する
for file in home/dot_bash_profile home/dot_bashrc; do
  if bash -n "$file"; then
    printf -- '✅️ %s を確認しました。\n' "$file"
  else
    fail "$file の Bash 構文チェックに失敗しました。"
  fi
done
for file in home/dot_zshrc home/dot_p10k.zsh; do
  if zsh -n "$file"; then
    printf -- '✅️ %s を確認しました。\n' "$file"
  else
    fail "$file の Zsh 構文チェックに失敗しました。"
  fi
done

if ((errors > 0)); then
  printf -- '\n❌️ %d 件のエラーが見つかりました。\n' "$errors" >&2
  exit 1
fi
printf -- '\n✅️ すべての検証に合格しました。\n'

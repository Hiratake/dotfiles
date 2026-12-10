# dotfiles

Dotfiles for [Ubuntu on WSL](https://ubuntu.com/desktop/wsl) and [macOS](https://www.apple.com/macos/).

## 🚀 Installation

### Ubuntu on WSL

```sh
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply Hiratake
```

#### Optional Git commit signing on WSL

To sign commits on a WSL machine, create `~/.config/git/signing.local` and set `signingKey` to the path to your SSH signing key. Make sure Git can access the matching private key, for example through your SSH agent.

```gitconfig
[user]
  signingKey = ~/.ssh/id_ed25519.pub
[gpg]
  format = ssh
[commit]
  gpgSign = true
```

If you use a custom signer such as 1Password, add its `program` setting under `[gpg "ssh"]` in the same file. If you already use the previous WSL signing setup, copy your signing settings to this file before applying the updated dotfiles.

### macOS

If Homebrew is not installed, run the official installer in Terminal.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Wait for the installer to finish and follow its **Next steps** to add `brew` to your `PATH`. If the installer could not set up the Xcode Command Line Tools, run `xcode-select --install` and wait for that installation to finish.

Once the developer tools are ready and `brew --version` works in your terminal, run the dotfiles setup.

```sh
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply Hiratake
```

## 🔡 Fonts

This dotfiles uses the Zsh theme [Powerlevel10k](https://github.com/romkatv/powerlevel10k), so it requires you to install a font on your host machine with support for the [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts) glyphs. I recommend the [Meslo Nerd Font](https://github.com/romkatv/powerlevel10k#fonts).

## 📃 License

MIT

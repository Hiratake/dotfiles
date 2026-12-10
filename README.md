# dotfiles

Dotfiles for [Ubuntu on WSL](https://ubuntu.com/desktop/wsl) and [macOS](https://www.apple.com/macos/).

## 🚀 Installation

### Ubuntu on WSL

```sh
sh -c "$(curl -fsSL get.chezmoi.io)" -- init --apply Hiratake
```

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

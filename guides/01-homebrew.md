# 01 · Homebrew & Packages

Homebrew is the foundation — install it first, then let the `Brewfile` do the
bulk work.

## 1. Xcode Command Line Tools

Required for git, compilers, and most brew formulae.

```bash
xcode-select --install
```

## 2. Install Homebrew

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

On Apple Silicon, add it to your PATH (the installer prints this too):

```bash
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv)"
```

> This is already captured in `dotfiles/` and the `.zprofile` snippet.

## 3. Install everything from the Brewfile

```bash
cd ~/development/mac_setup
brew bundle --file=Brewfile
```

This installs all formulae, casks, and taps in one shot. Re-runnable anytime.

## What's in the Brewfile

**Modern CLI:** `bat` · `eza` · `fzf` · `ripgrep` · `git-delta` · `tree` ·
`htop` · `btop` · `hyperfine`

**Networking:** `curl` · `wget` · `telnet` · `grpcurl` · `websocat`

**Git/dev:** `gh` · `watchman` · `neovim`

**Languages:** `node` · `python@3.13` · `go` · `maven` · `gcc`
(see [05-languages.md](05-languages.md))

**Infra:** `golang-migrate` · `spring-boot`

**Casks (GUI):** `iterm2` · `warp` · `stats`

## ✅ Verify

```bash
brew --version
brew bundle check --file=Brewfile   # should say "dependencies are satisfied"
brew leaves                          # top-level formulae you installed
brew list --cask                     # installed casks
```

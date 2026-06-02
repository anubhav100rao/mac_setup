# 02 · Shell & Terminal

The shell is **zsh** + **oh-my-zsh** + **Powerlevel10k** theme, with a few
plugins and an `fzf-git` integration.

## 1. oh-my-zsh

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

## 2. Powerlevel10k theme

```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
```

Set in `~/.zshrc`:

```zsh
ZSH_THEME="powerlevel10k/powerlevel10k"
```

The full prompt config lives in `~/.p10k.zsh`. Copy the one from `dotfiles/` if
you saved it, or run `p10k configure` to regenerate. **Requires the MesloLGS
Nerd Font** — see [03-fonts.md](03-fonts.md).

## 3. Custom zsh plugins

Clone these into `$ZSH_CUSTOM/plugins/`:

```bash
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

git clone https://github.com/zsh-users/zsh-autosuggestions \
  "$ZSH_CUSTOM/plugins/zsh-autosuggestions"

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

git clone https://github.com/joshskidmore/zsh-fzf-history-search \
  "$ZSH_CUSTOM/plugins/zsh-fzf-history-search"
```

Enable in `~/.zshrc`:

```zsh
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  web-search
  zsh-fzf-history-search
)
```

## 4. fzf key-bindings

`fzf` is installed via brew (see [01](01-homebrew.md)). Install its shell
bindings + completion:

```bash
$(brew --prefix)/opt/fzf/install
```

My `.zshrc` also embeds Junegunn's **fzf-git** widgets (Ctrl-G Ctrl-{F,B,T,…}
for files/branches/tags/etc). That block is reproduced in
`dotfiles/zshrc.snippets`.

## 5. Aliases & helper functions

From my `.zshrc` (also in `dotfiles/zshrc.snippets`):

```zsh
alias python=python3
alias py=python3
alias pip=pip3
alias fzf="fzf --preview 'bat {-1} --color=always'"
alias l="ls -hltr"
alias ll="ls -hltr"

coding()      { cd ~/coding; }
development() { cd ~/development; }
downloads()   { cd ~/downloads; }

HISTSIZE=10000
```

## 6. Terminal apps

Installed as casks (from the Brewfile):

- **iTerm2** — primary terminal
- **Warp** — alternative

Set the font in your terminal profile to **MesloLGS NF** (or **JetBrains Mono**)
once fonts are installed.

## ✅ Verify

```bash
echo $SHELL                    # /bin/zsh
echo $ZSH_THEME                # powerlevel10k/powerlevel10k
ls ~/.oh-my-zsh/custom/plugins # the 3 cloned plugins
exec zsh                       # reload; prompt should render with icons
```

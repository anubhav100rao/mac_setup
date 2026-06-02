# 07 · Dotfiles & Secrets

Reference copies of config files live in [`../dotfiles/`](../dotfiles/).

## Files

| Dotfile | Source | Notes |
|---------|--------|-------|
| `dotfiles/gitconfig` | `~/.gitconfig` | git + delta config |
| `dotfiles/zshrc.snippets` | `~/.zshrc` | personal parts only (no secrets) |
| `dotfiles/vscode-extensions.txt` | `code --list-extensions` | restore list |

## Restore

```bash
# git config — copy directly, it has no secrets
cp ~/development/mac_setup/dotfiles/gitconfig ~/.gitconfig

# zsh — MERGE, don't overwrite. oh-my-zsh writes its own .zshrc on install;
# append/merge the personal snippets afterwards:
cat ~/development/mac_setup/dotfiles/zshrc.snippets >> ~/.zshrc
#  ...then open ~/.zshrc and de-duplicate / reorder as needed.

# p10k prompt (if you kept a copy)
# cp ~/development/mac_setup/dotfiles/p10k.zsh ~/.p10k.zsh
```

### .zprofile (Homebrew + JetBrains Toolbox)

```zsh
eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts"
```

---

## 🔐 Secrets

**Rule: no API keys in `.zshrc` or any committed file.**

The old Mac had `OPENAI_API_KEY` hard-coded in `~/.zshrc`. Don't repeat that.

> ⚠️ **Rotate that key.** Anything that lived in a plaintext dotfile should be
> considered leaked — generate a fresh one at the provider and revoke the old.

### The pattern: `~/.secrets`

Keep keys in a single git-ignored file that `.zshrc` sources:

```bash
# ~/.secrets   (chmod 600, never committed)
export OPENAI_API_KEY="sk-..."
export ANTHROPIC_API_KEY="sk-ant-..."
export GEMINI_API_KEY="..."
```

```bash
touch ~/.secrets && chmod 600 ~/.secrets
```

`.zshrc` already sources it (see `zshrc.snippets`):

```zsh
[ -f "$HOME/.secrets" ] && source "$HOME/.secrets"
```

### Even better

- Let each AI CLI manage its own auth (`claude`, `codex login`, `gemini`,
  `vercel login`) instead of exporting raw keys — see [04-node-clis.md](04-node-clis.md).
- For anything sensitive, use the macOS Keychain or a secrets manager
  (1Password CLI: `op`, `brew install 1password-cli`).

## ✅ Verify

```bash
git config --global user.name        # Anubhav Kumar Rao
git config --global core.pager       # delta
grep -r "sk-" ~/.zshrc && echo "❌ secret in zshrc!" || echo "✅ no secrets in zshrc"
```

#!/usr/bin/env bash
#
# bootstrap.sh — idempotent fresh-Mac setup. Safe to re-run.
# Run AFTER installing Xcode CLT + Homebrew (see guides/01-homebrew.md).
#
# Usage:  ./bootstrap.sh
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

log()  { printf "\033[1;34m==>\033[0m %s\n" "$*"; }
ok()   { printf "\033[1;32m  ✓\033[0m %s\n" "$*"; }
warn() { printf "\033[1;33m  !\033[0m %s\n" "$*"; }

# ── 0. sanity ────────────────────────────────────────────────────────────────
if ! command -v brew >/dev/null 2>&1; then
  warn "Homebrew not found. Install it first (see guides/01-homebrew.md). Aborting."
  exit 1
fi
eval "$(/opt/homebrew/bin/brew shellenv)" 2>/dev/null || true

# ── 1. brew bundle ───────────────────────────────────────────────────────────
log "Installing Homebrew packages from Brewfile"
brew bundle --file="$REPO_DIR/Brewfile" || warn "brew bundle had issues; continuing"
ok "brew bundle done"

# ── 2. oh-my-zsh ─────────────────────────────────────────────────────────────
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  log "Installing oh-my-zsh"
  RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  ok "oh-my-zsh already installed"
fi

# ── 3. p10k theme + zsh plugins ──────────────────────────────────────────────
clone_if_missing() { # $1=repo  $2=dest
  if [ ! -d "$2" ]; then log "Cloning $(basename "$2")"; git clone --depth=1 "$1" "$2";
  else ok "$(basename "$2") present"; fi
}
clone_if_missing https://github.com/romkatv/powerlevel10k.git          "$ZSH_CUSTOM/themes/powerlevel10k"
clone_if_missing https://github.com/zsh-users/zsh-autosuggestions       "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
clone_if_missing https://github.com/zsh-users/zsh-syntax-highlighting   "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
clone_if_missing https://github.com/joshskidmore/zsh-fzf-history-search "$ZSH_CUSTOM/plugins/zsh-fzf-history-search"

# ── 4. fonts ─────────────────────────────────────────────────────────────────
log "Installing fonts"
brew install --cask font-meslo-lg-nerd-font font-jetbrains-mono 2>/dev/null || warn "font casks may already be installed"

# ── 5. fzf key-bindings ──────────────────────────────────────────────────────
if [ -x "$(brew --prefix)/opt/fzf/install" ]; then
  log "Installing fzf key-bindings"
  "$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc --no-bash --no-fish
fi

# ── 6. version managers / language extras ────────────────────────────────────
command -v bun  >/dev/null 2>&1 || { log "Installing bun"; curl -fsSL https://bun.sh/install | bash; }
command -v uv   >/dev/null 2>&1 || { log "Installing uv";  curl -LsSf https://astral.sh/uv/install.sh | sh; }
command -v rustc >/dev/null 2>&1 || { log "Installing rustup"; curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y; }

# ── 7. global npm CLIs (incl. AI CLIs) ───────────────────────────────────────
if command -v npm >/dev/null 2>&1; then
  log "Installing global npm CLIs"
  npm install -g \
    @anthropic-ai/claude-code \
    @openai/codex \
    @google/gemini-cli \
    vercel \
    yarn || warn "some npm globals failed"
  command -v corepack >/dev/null 2>&1 && corepack enable || true
fi

# ── 8. dotfiles ──────────────────────────────────────────────────────────────
log "Restoring dotfiles"
cp "$REPO_DIR/dotfiles/gitconfig" "$HOME/.gitconfig"
ok "~/.gitconfig restored"

if ! grep -q "mac_setup zshrc.snippets" "$HOME/.zshrc" 2>/dev/null; then
  {
    echo ""
    echo "# ===== merged from mac_setup zshrc.snippets ====="
    cat "$REPO_DIR/dotfiles/zshrc.snippets"
  } >> "$HOME/.zshrc"
  ok "appended zshrc.snippets to ~/.zshrc (review & de-dupe manually)"
else
  ok "zshrc.snippets already merged"
fi

# secrets file scaffold
if [ ! -f "$HOME/.secrets" ]; then
  printf '# git-ignored secrets, sourced by .zshrc\n# export OPENAI_API_KEY="..."\n' > "$HOME/.secrets"
  chmod 600 "$HOME/.secrets"
  ok "created ~/.secrets (add your keys here, NOT in .zshrc)"
fi

# ── 9. VS Code extensions ────────────────────────────────────────────────────
if command -v code >/dev/null 2>&1; then
  log "Installing VS Code extensions"
  xargs -n1 code --install-extension < "$REPO_DIR/dotfiles/vscode-extensions.txt" || warn "some extensions failed"
else
  warn "'code' not on PATH — open VS Code → Cmd-Shift-P → 'Shell Command: Install code command', then re-run"
fi

log "Done. Open a new terminal (or 'exec zsh') and run 'p10k configure' if the prompt needs setup."
warn "Remember: rotate any API key that was ever stored in a plaintext dotfile."

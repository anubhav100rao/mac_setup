# 🖥️ Mac Setup

Reproducible setup for a fresh macOS machine. Captured from my current Mac so a
new laptop (or an AI agent doing it for me) can rebuild the environment with
minimal clicking.

> **Platform:** Apple Silicon (`arm64`), Homebrew at `/opt/homebrew`.
> If you're on Intel, Homebrew lives at `/usr/local` — adjust paths accordingly.

---

## ⚡ TL;DR — fast path

```bash
# 1. Install Xcode CLT + Homebrew (see 01-homebrew.md)
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. From this folder, run the bootstrap script
cd ~/development/mac_setup   # wherever you cloned this
./bootstrap.sh
```

`bootstrap.sh` is **idempotent** — safe to re-run. It installs everything in the
Brewfile, the global npm CLIs, fonts, and restores dotfiles.

---

## 📚 Guides (read in order)

| # | Guide | What it covers |
|---|-------|----------------|
| 01 | [Homebrew & packages](guides/01-homebrew.md) | Homebrew, formulae, casks, taps, the `Brewfile` |
| 02 | [Shell & terminal](guides/02-shell-terminal.md) | zsh, oh-my-zsh, Powerlevel10k, plugins, iTerm2 / Warp |
| 03 | [Fonts](guides/03-fonts.md) | JetBrains Mono + MesloLGS Nerd Font |
| 04 | [Node & dev CLIs](guides/04-node-clis.md) | Node, pnpm/yarn/bun, Claude Code / Codex / Gemini CLIs |
| 05 | [Languages & toolchains](guides/05-languages.md) | Go, Python (uv), Rust, Java, C/C++, OS-dev tools |
| 06 | [VS Code](guides/06-vscode.md) | Extensions + recommended settings |
| 07 | [Dotfiles & secrets](guides/07-dotfiles.md) | `.gitconfig`, `.zshrc`, env vars, **secret handling** |

---

## 🗂️ Files in this repo

```
mac_setup/
├── README.md            ← you are here
├── bootstrap.sh         ← one-shot idempotent installer
├── Brewfile             ← all brew formulae + casks + taps
├── guides/              ← step-by-step docs (above table)
└── dotfiles/            ← reference copies of my config files
    ├── gitconfig
    └── zshrc.snippets   ← the personal bits of my .zshrc (no secrets)
```

---

## 🔐 Before you start — secrets

Secrets (API keys, tokens) are **never** committed here. The old machine had an
`OPENAI_API_KEY` hard-coded in `.zshrc` — don't do that. See
[07-dotfiles.md](guides/07-dotfiles.md#secrets) for how to handle keys with a
git-ignored `~/.secrets` file.

> ⚠️ **Action item from the old machine:** the `OPENAI_API_KEY` that was sitting
> in `~/.zshrc` should be **rotated** — assume it's compromised since it lived in
> a plaintext dotfile.

---

## 🤖 Notes for the agent doing this setup

- Work top-down: **01 → 07**. Homebrew must exist before anything else.
- Prefer `brew bundle --file=Brewfile` over installing packages one by one.
- The shell is **zsh** with **oh-my-zsh** + **Powerlevel10k**. Don't overwrite
  `~/.zshrc` blindly — merge the snippets from `dotfiles/zshrc.snippets`.
- Everything is verifiable: each guide ends with a `✅ Verify` block of commands.
- If a step needs a GUI login (App Store, JetBrains Toolbox), pause and tell me.

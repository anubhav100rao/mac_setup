# 04 · Node & Dev CLIs

## Node.js

Node is installed via Homebrew (in the Brewfile). The source machine ran
**Node v24**.

```bash
brew install node
node -v   # v24.x
```

> Prefer a version manager? Install `fnm` or `nvm` instead of brew's node:
> `brew install fnm` → `fnm install --lts`. The rest of this guide assumes the
> binaries are on PATH either way.

## Package managers

```bash
# pnpm & yarn were installed via brew; bun via its own installer
brew install pnpm yarn
corepack enable            # lets package.json pin pnpm/yarn versions

# bun
curl -fsSL https://bun.sh/install | bash
```

`bun` installs to `~/.bun`; the PATH lines are in `dotfiles/zshrc.snippets`.

## Global npm CLIs

These were installed globally on the old Mac:

```bash
npm install -g \
  @anthropic-ai/claude-code \
  @openai/codex \
  @google/gemini-cli \
  vercel \
  yarn
```

| Package | Command | Purpose |
|---------|---------|---------|
| `@anthropic-ai/claude-code` | `claude` | Claude Code CLI |
| `@openai/codex` | `codex` | OpenAI Codex CLI |
| `@google/gemini-cli` | `gemini` | Gemini CLI |
| `vercel` | `vercel` | Vercel deployments |

> `claude` may also be installed at `~/.local/bin/claude` via the native
> installer — that's fine, just don't have two on PATH fighting each other.

### Authenticating the AI CLIs

Each CLI authenticates on first run. Keep keys **out of dotfiles** (see
[07-dotfiles.md](07-dotfiles.md#secrets)):

```bash
claude          # opens browser / device login for Claude
codex login     # OpenAI auth
gemini          # Google auth on first run
vercel login
```

## ✅ Verify

```bash
node -v && npm -v
pnpm -v; yarn -v; bun -v
claude --version
codex --version
gemini --version
vercel --version
```

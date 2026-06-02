# Brewfile — install everything with:  brew bundle --file=Brewfile
# Captured from the source Mac (Apple Silicon, Homebrew 5.x).

# ─────────────────────────── taps ───────────────────────────
tap "spring-io/tap"
tap "elastic/tap"

# ───────────────────── CLI tools / formulae ─────────────────
# modern unix replacements & search
brew "bat"            # cat with syntax highlighting
brew "eza"            # modern ls
brew "fzf"            # fuzzy finder
brew "ripgrep"        # fast grep (rg)
brew "git-delta"      # pretty git diffs (core.pager)
brew "tree"
brew "htop"
brew "btop"
brew "hyperfine"      # benchmarking

# networking / http
brew "curl"
brew "wget"
brew "telnet"
brew "grpcurl"
brew "websocat"

# git / dev workflow
brew "gh"             # GitHub CLI
brew "watchman"

# editors
brew "neovim"

# languages & runtimes (system-wide; see guides/05-languages.md)
brew "node"
brew "python@3.13"
brew "go"             # if not present, installs latest go
brew "maven"

# build toolchains / compilers
brew "gcc"

# databases / infra
brew "golang-migrate"
brew "spring-io/tap/spring-boot"

# ─────────────────────────── casks ──────────────────────────
cask "iterm2"         # terminal
cask "warp"           # alternative terminal
cask "stats"          # menu-bar system monitor

# ───────────── casks worth re-adding (were installed via GUI) ─────────────
# Uncomment what you want; these weren't brew-managed on the old Mac but are
# the GUI apps in use:
# cask "visual-studio-code"
# cask "docker"               # Docker Desktop
# cask "jetbrains-toolbox"    # manages IntelliJ/GoLand/etc
# cask "google-chrome"
# cask "rectangle"            # window manager
# cask "font-jetbrains-mono"  # see guides/03-fonts.md
# cask "font-meslo-lg-nerd-font"

# 06 · VS Code

## Install

```bash
brew install --cask visual-studio-code
```

Then enable the `code` shell command: open VS Code → Cmd-Shift-P →
**Shell Command: Install 'code' command in PATH**.

## Extensions

Restore all extensions in one shot:

```bash
xargs -n1 code --install-extension < ~/development/mac_setup/dotfiles/vscode-extensions.txt
```

(The full list lives in [`dotfiles/vscode-extensions.txt`](../dotfiles/vscode-extensions.txt).)

### What's in there, by theme

**Languages & frameworks**
- Go: `golang.go`, `lyonnee.vscode-go-pack`, `doggy8088.go-extension-pack`,
  `premparihar.gotestexplorer`, `766b.go-outliner`, struct-tag/interface helpers
- Python: `ms-python.python`, `ms-python.vscode-pylance`, `ms-python.debugpy`,
  `donjayamanne.python-extension-pack`, `njpwerner.autodocstring`, isort/autopep8
- Java: `redhat.java`, `vscjava.vscode-java-pack` (+ debug/test/gradle/maven)
- Kotlin: `fwcd.kotlin`, `mathiasfrohlich.kotlin`
- C/C++: `ms-vscode.cpptools-extension-pack`, `jeff-hykin.better-cpp-syntax`
- Rust: `rust-lang.rust-analyzer`
- Web/JS: `dbaeumer.vscode-eslint`, `esbenp.prettier-vscode`,
  `dsznajder.es7-react-js-snippets`, `styled-components.vscode-styled-components`
- Shell: `mads-hartmann.bash-ide-vscode`, `timonwong.shellcheck`,
  `foxundermoon.shell-format`

**Data / DB / API**
- `mtxr.sqltools` (+ pg/mysql/sqlite drivers), `alexcvzz.vscode-sqlite`
- `mechatroner.rainbow-csv`, `grapecity.gc-excelviewer`, `dvirtz.parquet-viewer`
- `humao.rest-client`, `rangav.vscode-thunder-client`, `dancheg97.grpc-clicker`
- `graphql.vscode-graphql-syntax`, `redhat.vscode-yaml`, `tamasfe.even-better-toml`

**Tooling / DX**
- `eamodio.gitlens`, `ms-azuretools.vscode-docker`, `ms-azuretools.vscode-containers`
- `ms-vscode-remote.vscode-remote-extensionpack` (SSH/containers/WSL)
- `ms-toolsai.jupyter` (+ renderers/keymap), `formulahendry.code-runner`
- `aaron-bond.better-comments`, `nhoizey.gremlins`, `pkief.material-icon-theme`,
  `vscode-icons-team.vscode-icons`

**Themes** (several installed — pick one)
- `dracula-theme.theme-dracula`, `zhuangtongfa.material-theme`,
  `jdinhlife.gruvbox`, `monokai.theme-monokai-pro-vscode`, `michaelzhou.fleet-theme`

## Recommended settings

Drop this into `~/Library/Application Support/Code/User/settings.json`
(adjust to taste):

```jsonc
{
  "editor.fontFamily": "'JetBrains Mono', 'MesloLGS NF', monospace",
  "editor.fontLigatures": true,
  "editor.fontSize": 14,
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "files.trimTrailingWhitespace": true,
  "workbench.iconTheme": "material-icon-theme",
  "workbench.colorTheme": "Dracula",
  "go.useLanguageServer": true,
  "[python]": { "editor.defaultFormatter": "ms-python.autopep8" },
  "terminal.integrated.fontFamily": "MesloLGS NF"
}
```

## ✅ Verify

```bash
code --version
code --list-extensions | wc -l   # should match the txt file's line count
```

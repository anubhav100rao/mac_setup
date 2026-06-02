# 03 · Fonts

Two font families are in use:

- **MesloLGS NF** — required by Powerlevel10k for prompt icons/glyphs.
- **JetBrains Mono** — primary coding font (full weight range installed).

## Easiest: install via Homebrew Cask

```bash
brew install --cask font-meslo-lg-nerd-font
brew install --cask font-jetbrains-mono
```

> The modern font casks no longer need the old `homebrew/cask-fonts` tap.

## MesloLGS NF (manual, the P10k-blessed way)

If you'd rather match exactly what was on the old Mac, download the 4 official
Powerlevel10k files into `~/Library/Fonts/`:

```bash
cd ~/Library/Fonts
base="https://github.com/romkatv/powerlevel10k-media/raw/master"
for f in "MesloLGS%20NF%20Regular.ttf" "MesloLGS%20NF%20Bold.ttf" \
         "MesloLGS%20NF%20Italic.ttf" "MesloLGS%20NF%20Bold%20Italic.ttf"; do
  curl -fLO "$base/$f"
done
```

Then set your terminal font to **MesloLGS NF**.

## After install

Set the font in:
- **iTerm2** → Settings → Profiles → Text → Font → *MesloLGS NF*
- **VS Code** → `editor.fontFamily` → see [06-vscode.md](06-vscode.md)

## ✅ Verify

```bash
# Should list MesloLGS NF and JetBrainsMono files
ls ~/Library/Fonts | grep -iE 'MesloLGS|JetBrains'
```

If P10k still shows boxes/question marks, the terminal isn't using MesloLGS NF.

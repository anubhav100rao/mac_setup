# 05 · Languages & Toolchains

What was installed on the source Mac, and how to restore each.

## Go

Installed via brew (`go1.23` on the old Mac). Workspace at `~/go`.

```bash
brew install go
```

`~/.zshrc` exports:

```zsh
export GOPATH=$HOME/go
export PATH="$PATH:$(go env GOPATH)/bin"
```

## Python — system + uv

System interpreter via brew (latest, **3.13**), plus **uv** (the fast Python
package/project manager) at `~/.local/bin`.

```bash
brew install python@3.13

# uv (also provides uvx, manages venvs & tool installs)
curl -LsSf https://astral.sh/uv/install.sh | sh
```

Aliases in `.zshrc`: `python`/`py` → `python3`, `pip` → `pip3`.
`ipython` was installed as a uv tool: `uv tool install ipython`.

## Rust

Installed via rustup (`~/.cargo`).

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
# adds ~/.cargo/bin to PATH via ~/.cargo/env
```

## Java

OpenJDK **21 LTS** on the old Mac. Easiest via brew, or JetBrains Toolbox /
SDKMAN if you juggle versions.

```bash
brew install openjdk@21
# symlink so macOS finds it:
sudo ln -sfn $(brew --prefix)/opt/openjdk@21/libexec/openjdk.jdk \
  /Library/Java/JavaVirtualMachines/openjdk-21.jdk
```

Build tool: **Maven** (`brew install maven`). Spring Boot CLI via the
`spring-io/tap` (in the Brewfile).

## C / C++

```bash
brew install gcc
```

`clang` ships with Xcode CLT. VS Code C/C++ extensions are in
[06-vscode.md](06-vscode.md).

## ✅ Verify

```bash
go version
python3 --version && uv --version
rustc --version && cargo --version
java -version
mvn -version
gcc --version
```

# AoC 2026 (Haskell)

## Setup

```bash
brew install ghcup
ghcup install ghc 9.12.2 --set   # must match cabal.project
ghcup install cabal recommended --set
ghcup install hls recommended --set
echo 'export PATH="$HOME/.ghcup/bin:$PATH"' >> ~/.zshrc
pbpaste > .aoc-session           # adventofcode.com session cookie
```

VS Code: pick **Manually via PATH** for HLS.

## Run

```bash
cabal run aoc -- 1            # real input
cabal run aoc -- 1 example    # example input
cabal test
```

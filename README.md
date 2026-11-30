# Advent of Code 2026 (Haskell)

## Setup on a new machine

1. Install the toolchain with ghcup, using the GHC version pinned in `cabal.project`:

   ```bash
   brew install ghcup
   ghcup install ghc 9.12.2 --set
   ghcup install cabal recommended --set
   ghcup install hls recommended --set
   ```

   Make sure `~/.ghcup/bin` is on your PATH. Check that the HLS version supports the
   pinned GHC (`ghcup tui` shows this).

2. Commit as your personal identity. In `~/.gitconfig`:

   ```gitconfig
   [includeIf "gitdir:~/personal/"]
       path = ~/.gitconfig-personal
   ```

   Then put `[user] email = <personal email>` in `~/.gitconfig-personal` and keep the repo under `~/personal/`.

3. Open the folder in VS Code and install the recommended Haskell extension when prompted.

4. `cabal build` (the first build downloads dependencies and takes a while).

## Daily workflow

```bash
# save the input from https://adventofcode.com/2026/day/N/input as inputs/dayNN.txt
cabal run aoc -- 1            # run day 1 on inputs/day01.txt
cabal run aoc -- 1 other.txt  # run day 1 on another file
cabal test                    # check the examples in test/Spec.hs
```

Each day lives in `src/DayNN.hs` with `part1, part2 :: String -> String`.
They are all registered in `src/Days.hs` and `aoc.cabal` already.

## Puzzle inputs

`inputs/` is gitignored. The AoC author asks people not to publish inputs, because
together with the puzzle text they would let someone clone the site. In a **private**
repo that's not an issue, so if you want inputs to sync between machines, delete the
`inputs/` line in `.gitignore`.

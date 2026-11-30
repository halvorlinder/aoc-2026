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

5. Save your AoC session cookie so inputs download automatically. Log in at
   adventofcode.com, open dev tools → Application/Storage → Cookies, copy the value of
   `session`, and save it in `.aoc-session` in the repo root (gitignored). It lasts
   about a month; when downloads start failing with a 400, copy a fresh one.

## Daily workflow

```bash
cabal run aoc -- 1            # real input; downloads inputs/day01.txt on first run
cabal run aoc -- 1 example    # example; first code block on the puzzle page -> inputs/day01.example.txt
cabal run aoc -- 1 other.txt  # any file
cabal test                    # check examples + expected answers in test/Spec.hs
```

The example download grabs the first code block on the puzzle page. That is the example
almost every day; if not, edit `inputs/dayNN.example.txt` by hand.

Each day lives in `src/DayNN.hs` with `part1, part2 :: String -> String`.
They are all registered in `src/Days.hs` and `aoc.cabal` already.

## Puzzle inputs

`inputs/` is gitignored. The AoC author asks people not to publish inputs, because
together with the puzzle text they would let someone clone the site. In a **private**
repo that's not an issue, so if you want inputs to sync between machines, delete the
`inputs/` line in `.gitignore`.

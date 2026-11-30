# Advent of Code 2026 (Haskell)

## Setup on a new machine

1. **Clone the repo** to `~/personal/aoc-2026`:

   ```bash
   git clone git@github.com:halvorlinder/aoc-2026.git ~/personal/aoc-2026
   ```

   On a machine where you only use a per-repo deploy key (like the work Mac), clone
   through the SSH host alias instead: `git@github-aoc:halvorlinder/aoc-2026.git`.
   See [Deploy key setup](#deploy-key-setup-restricted-machines).

2. **Set the commit email** to your GitHub no-reply address. This is per repo, so it
   doesn't come along with the clone:

   ```bash
   cd ~/personal/aoc-2026
   git config user.email "56249210+halvorlinder@users.noreply.github.com"
   ```

3. **Install the toolchain** with ghcup. GHC must match `with-compiler` in
   `cabal.project`, and HLS must have a build for that GHC (HLS 2.14 has none for
   9.10.2, which is why the pin is 9.12.2):

   ```bash
   brew install ghcup
   ghcup install ghc 9.12.2 --set
   ghcup install cabal recommended --set
   ghcup install hls recommended --set
   echo 'export PATH="$HOME/.ghcup/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc
   ```

4. **Build and test:**

   ```bash
   cabal build all --enable-tests
   cabal test
   ```

   The first build downloads dependencies from Hackage and takes a few minutes.

5. **Save your AoC session cookie** so inputs download automatically. Log in at
   adventofcode.com, open dev tools → Application (Chrome) / Storage (Firefox) →
   Cookies, copy the value of `session`, then:

   ```bash
   pbpaste > ~/personal/aoc-2026/.aoc-session
   ```

   It's gitignored, so every machine needs its own copy. It lasts about a month; when
   downloads start failing with a 400, copy a fresh one.

6. **VS Code:**
   - Open the folder (`code ~/personal/aoc-2026`) and accept the recommended Haskell
     extension.
   - If it asks how to manage HLS, choose **Manually via PATH** (the repo's
     `.vscode/settings.json` sets this anyway).
   - If it says HLS isn't installed, VS Code was started before `~/.ghcup/bin` was on
     your PATH. Quit it fully with Cmd+Q and reopen it.
   - The first time, HLS takes about a minute to load the project. Hover and `gh` don't
     show types until the status bar stops spinning.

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

Puzzles open at 06:00 Norwegian time (midnight US Eastern). Running a day before
that gives a "not available" message instead of saving a junk file.

## Puzzle inputs

`inputs/` is gitignored. The AoC author asks people not to publish inputs, because
together with the puzzle text they would let someone clone the site. In a **private**
repo that's not an issue, so if you want inputs to sync between machines, delete the
`inputs/` line in `.gitignore`. Otherwise each machine downloads its own copy, which
is the same input since it's your account.

## Deploy key setup (restricted machines)

On a machine whose GitHub login should only reach work repos, push with an SSH key that
GitHub attaches to this one repository:

1. `ssh-keygen -t ed25519 -f ~/.ssh/aoc-2026 -C "aoc-2026 deploy key"`
2. `pbcopy < ~/.ssh/aoc-2026.pub`, then on GitHub go to the repo's *Settings → Deploy
   keys → Add deploy key*, paste it, and tick **Allow write access**.
3. Add to `~/.ssh/config`:

   ```
   Host github-aoc
     HostName github.com
     User git
     IdentityFile ~/.ssh/aoc-2026
     IdentitiesOnly yes
     AddKeysToAgent yes
     UseKeychain yes
   ```

4. Clone or set the remote with `git@github-aoc:halvorlinder/aoc-2026.git`.

To revoke access, delete the key from the repo's deploy key settings.

## Personal editor setup (optional)

Not part of the repo, but this is what the setup uses:

- VS Code extensions: Vim (`vscodevim.vim`), Gruvbox (`jdinhlife.gruvbox`), Haskell
  (`haskell.haskell`):

  ```bash
  code --install-extension vscodevim.vim --install-extension jdinhlife.gruvbox --install-extension haskell.haskell
  ```

- VS Code user settings: `"workbench.colorTheme": "Gruvbox Dark Medium"`,
  `"files.autoSave": "afterDelay"`, `"vim.surround": true`,
  `"vim.useSystemClipboard": true`, and `"vim.handleKeys": {"<C-o>": true, "<C-i>": true}`.
  Autosave skips format-on-save; use `:w` to format.
- macOS key repeat, so holding `j`/`k` moves smoothly (log out and back in after):

  ```bash
  defaults write -g ApplePressAndHoldEnabled -bool false
  defaults write -g InitialKeyRepeat -int 8   # 120 ms before repeating starts
  defaults write -g KeyRepeat -int 2          # then every 30 ms
  ```

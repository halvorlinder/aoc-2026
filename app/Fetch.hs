-- | Downloads puzzle inputs and examples from adventofcode.com on first use.
--
-- Needs your session cookie, either in the AOC_SESSION environment variable or
-- in a file called .aoc-session in the repo root (gitignored; one per machine).
module Fetch (ensureInput, ensureExample, inputPath, examplePath) where

import Control.Monad (unless, when)
import Data.Char (isSpace)
import Data.List (dropWhileEnd, isPrefixOf)
import System.Directory (createDirectoryIfMissing, doesFileExist)
import System.Environment (lookupEnv)
import System.Exit (die)
import System.Process (readProcess)
import Text.Printf (printf)

year :: Int
year = 2026

-- The AoC author asks automated tools to identify themselves.
userAgent :: String
userAgent = "github.com/halvorlinder/aoc-2026 (personal input fetcher, curl)"

inputPath, examplePath :: Int -> FilePath
inputPath = printf "inputs/day%02d.txt"
examplePath = printf "inputs/day%02d.example.txt"

-- | Path to the real input, downloading it first if it isn't there yet.
ensureInput :: Int -> IO FilePath
ensureInput day = do
  let path = inputPath day
  have <- doesFileExist path
  unless have $ do
    body <- fetch (printf "https://adventofcode.com/%d/day/%d/input" year day)
    when ("Please don't" `isPrefixOf` body || "Puzzle inputs differ" `isPrefixOf` body) $
      die ("Day " <> show day <> " isn't available: " <> takeWhile (/= '\n') body)
    save path body
  pure path

-- | Path to the example input. On first use it takes the first code block on
-- the puzzle page, which is the example almost every day. If it's the wrong
-- block, just edit the file.
ensureExample :: Int -> IO FilePath
ensureExample day = do
  let path = examplePath day
  have <- doesFileExist path
  unless have $ do
    page <- fetch (printf "https://adventofcode.com/%d/day/%d" year day)
    case firstCodeBlock page of
      Nothing -> die ("No code block found on the day " <> show day <> " page. Paste the example into " <> path)
      Just ex -> do
        save path ex
        putStrLn "  (first code block on the puzzle page; edit the file if it's the wrong one)"
  pure path

save :: FilePath -> String -> IO ()
save path body = do
  createDirectoryIfMissing True "inputs"
  writeFile path body
  putStrLn ("Downloaded " <> path)

-- | GET a page with the session cookie. The cookie goes to curl on stdin, so
-- it never shows up in the process list.
fetch :: String -> IO String
fetch url = do
  session <- getSession
  readProcess
    "curl"
    ["--fail", "--silent", "--show-error", "-A", userAgent, "-H", "@-", url]
    ("Cookie: session=" <> session <> "\n")

getSession :: IO String
getSession = do
  fromEnv <- lookupEnv "AOC_SESSION"
  case fromEnv of
    Just s | not (all isSpace s) -> pure (trim s)
    _ -> do
      have <- doesFileExist ".aoc-session"
      unless have $
        die
          "No session cookie. Log in at adventofcode.com, copy the value of the \
          \'session' cookie from your browser's dev tools, and save it in .aoc-session"
      trim <$> readFile ".aoc-session"

trim :: String -> String
trim = dropWhileEnd isSpace . dropWhile isSpace

-- Minimal HTML handling: find the first <pre><code>…</code></pre>, drop inner
-- tags like <em>, and decode the few entities AoC uses.
firstCodeBlock :: String -> Maybe String
firstCodeBlock html = unescape . stripTags . before "</code></pre>" <$> after "<pre><code>" html

after :: String -> String -> Maybe String
after needle = go
  where
    go s
      | needle `isPrefixOf` s = Just (drop (length needle) s)
      | otherwise = case s of
          [] -> Nothing
          (_ : xs) -> go xs

before :: String -> String -> String
before needle = go
  where
    go s
      | needle `isPrefixOf` s = []
      | otherwise = case s of
          [] -> []
          (x : xs) -> x : go xs

stripTags :: String -> String
stripTags = \case
  '<' : xs -> stripTags (drop 1 (dropWhile (/= '>') xs))
  x : xs -> x : stripTags xs
  [] -> []

unescape :: String -> String
unescape = \case
  [] -> []
  '&' : xs -> case [(c, drop (length e) xs) | (e, c) <- entities, e `isPrefixOf` xs] of
    (c, rest) : _ -> c : unescape rest
    [] -> '&' : unescape xs
  x : xs -> x : unescape xs
  where
    entities = [("lt;", '<'), ("gt;", '>'), ("amp;", '&'), ("quot;", '"'), ("#39;", '\'')]

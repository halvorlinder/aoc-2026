module Main (main) where

import Days (solutions)
import Fetch (ensureExample, ensureInput)
import System.Environment (getArgs)
import System.Exit (die)
import Text.Printf (printf)
import Text.Read (readMaybe)

usage :: String
usage =
  unlines
    [ "usage: cabal run aoc -- <day> [example | <file>]",
      "",
      "  cabal run aoc -- 3            real input (downloaded to inputs/day03.txt on first run)",
      "  cabal run aoc -- 3 example    example from the puzzle page (inputs/day03.example.txt)",
      "  cabal run aoc -- 3 my.txt     any file you like"
    ]

main :: IO ()
main =
  getArgs >>= \case
    [d] -> withDay d $ \day -> ensureInput day >>= run day
    [d, mode] | mode `elem` ["example", "ex", "e"] -> withDay d $ \day -> ensureExample day >>= run day
    [d, file] -> withDay d $ \day -> run day file
    _ -> die usage

withDay :: String -> (Int -> IO ()) -> IO ()
withDay d k = maybe (die usage) k (readMaybe d)

run :: Int -> FilePath -> IO ()
run day file = case lookup day solutions of
  Nothing -> die (printf "No solution registered for day %d" day)
  Just (p1, p2) -> do
    input <- readFile file
    printf "Day %02d (%s)\n" day file
    putStrLn $ "  Part 1: " <> p1 input
    putStrLn $ "  Part 2: " <> p2 input

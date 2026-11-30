module Main (main) where

import Days (solutions)
import System.Environment (getArgs)
import System.Exit (exitFailure)
import Text.Printf (printf)

-- Usage:
--   cabal run aoc -- 3            # runs day 3 on inputs/day03.txt
--   cabal run aoc -- 3 my.txt     # runs day 3 on a custom file
main :: IO ()
main =
  getArgs >>= \case
    [d] -> run (read d) (printf "inputs/day%02d.txt" (read d :: Int))
    [d, file] -> run (read d) file
    _ -> putStrLn "usage: aoc <day> [input-file]" >> exitFailure

run :: Int -> FilePath -> IO ()
run day file = case lookup day solutions of
  Nothing -> printf "No solution registered for day %d\n" day >> exitFailure
  Just (p1, p2) -> do
    input <- readFile file
    printf "Day %02d\n" day
    putStrLn $ "  Part 1: " <> p1 input
    putStrLn $ "  Part 2: " <> p2 input

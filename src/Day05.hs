module Day05 (part1, part2) where

import Data.Char (digitToInt, isDigit)
import Data.Containers.ListUtils (nubOrd)
import Data.List (isInfixOf, nub)
import Data.List.Split
import Data.Set qualified as S
import Numeric (showIntAtBase, showOct)

part1 :: String -> String
part1 = solution (!! 3)

part2 :: String -> String
part2 = solution (fst . head . dropWhile (\(a, b) -> length a /= length b) . (\xs -> zip xs (tail xs)))

solution :: ([[String]] -> [String]) -> String -> String
solution selector input = show $ sum $ map read (selector $ iterate (applyFunctions functions) ["0"])
  where
    functions = parseButtons input

parseButtons :: [Char] -> [String -> String]
parseButtons input =
  map
    ( \instr ->
        let (a : rest) = filter isDigit instr
            (b : _) = rest
         in if
              | isInfixOf "->" instr -> map (\c -> if c == a then b else c)
              | isInfixOf "bksp" instr -> (\val -> if length val > 1 then take (length val - 1) val else "0")
              | isInfixOf "*" instr -> show . (* digitToInt a) . read
              | isInfixOf "oct" instr -> flip showOct "" . read
              | isInfixOf "/" instr -> show . flip div (digitToInt a) . read
              | otherwise -> (\val -> if val == "0" then [a] else val ++ [a])
    )
    (splitOn " " input)

applyFunctions :: [String -> String] -> [String] -> [String]
applyFunctions functions values = let states = map (\val -> [f val | f <- functions]) values in nubOrd $ concatMap (filter ((< 5) . length)) states

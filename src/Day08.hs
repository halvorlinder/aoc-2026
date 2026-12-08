module Day08 (part1, part2) where

import Data.List.Split
import GHC.Float (sqrtDouble)

part1 :: String -> String
part1 = solve 0

part2 :: String -> String
part2 = solve 100000000000000

solve :: Int -> String -> String
solve startOffset input = password
  where
    [seedL, startL, lengthL] = lines input
    seed = last $ splitOn " " seedL
    start :: Int = read (last $ splitOn " " startL) + startOffset
    l :: Int = read (last $ splitOn " " lengthL)
    password = map (solveLetter seed) [start - 1 .. start + l - 2]

solveLetter :: String -> Int -> Char
solveLetter seed idx = if sourceIdx < sl then seed !! sourceIdx else solveLetter seed sourceIdx
  where
    sl = length seed
    triangleIndex = idx - sl + 1
    n = ceiling $ (-1 + sqrtDouble (1 + 8 * fromIntegral triangleIndex)) / 2
    tn = div (n * (n + 1)) 2
    offset = tn - triangleIndex
    sourceIdx = n + offset - 1

-- part1 :: String -> String
-- part1 input = take l $ drop (start - 1) foo
--   where
--     [seedL, startL, lengthL] = lines input
--     seed = last $ splitOn " " seedL
--     start :: Int = read $ last $ splitOn " " startL
--     l :: Int = read $ last $ splitOn " " lengthL
--     passwords = iterate nextPassword (1, seed)
--     foo = traceShowId $ snd . fromJust $ find ( (>=start + l) . length . snd) passwords

-- nextPassword :: (Int, String) -> (Int, String)
-- nextPassword (n, prev) = (n +1,prev ++ reverse repl)
--   where
--     repl = take n $ drop (n - 1) prev

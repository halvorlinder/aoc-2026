module Day11 (part1, part2) where

import Data.Bifunctor qualified
import Data.List
import Data.List.Split
import Parse (splitOnce, trim)

part1 :: String -> String
part1 input = show $ foldl (\acc (instr, p) -> if p acc then instr acc else acc) 2026 $ map (Data.Bifunctor.bimap parseInstr parsePred . splitOnce "if" . snd . splitOnce "=") $ lines input

parseInstr :: String -> (Int -> Int)
parseInstr instruction
  | i1 == "acc" = \acc -> instr acc (read i2)
  | otherwise = instr (read i1)
  where
    [i1, op, i2] = (splitOn " " . trim) instruction
    instr = if op == "+" then (+) else (-)

parsePred :: String -> (Int -> Bool)
parsePred instruction
  | instruction == "" = const True
  | i1 == "acc" = \acc -> p acc (read i2)
  | otherwise = p (read i1)
  where
    [i1, comp, i2] = (splitOn " " . trim) instruction
    p = if comp == ">" then (>) else (<)

part2 :: String -> String
part2 input = show $ sum $ map (\(s, e) -> e - s + 1) $ foldr (\instr stateRanges -> mergeRanges $ concatMap instr stateRanges) [(2026, 2026)] parsed
  where
    ls = map (splitOnce "if" . snd . splitOnce "=") $ lines input
    parsed = map (uncurry parseInverseInstr) ls

parseInverseInstr :: String -> String -> ((Int, Int) -> [(Int, Int)])
parseInverseInstr instruction predicate
  | predicate /= "" =
      let idRange = filterRangeByPred antiP; condRange = filterRangeByPred p . transformRange invInstr
       in (\range -> idRange range ++ condRange range)
  | otherwise = (: []) . transformRange invInstr
  where
    [i1raw, opRaw, i2raw] = (splitOn " " . trim) instruction
    [_, pRaw, i4raw] = (splitOn " " . trim) predicate
    i4 = read i4raw
    (p, antiP) = if pRaw == ">" then (((>), i4), ((<), i4 + 1)) else (((<), i4), ((>), i4 - 1))

    invInstr = case (i1raw, opRaw, i2raw) of
      ("acc", "+", _) -> (\acc -> acc - read i2raw)
      ("acc", "-", _) -> (\acc -> acc + read i2raw)
      (_, "+", "acc") -> (\acc -> acc - read i1raw)
      (_, "-", "acc") -> (\acc -> read i1raw - acc)
      _ -> error $ show (i1raw, opRaw, i2raw)

mergeRanges :: [(Int, Int)] -> [(Int, Int)]
mergeRanges ranges = foldl (\merged r1@(r1s, r1e) -> let (r0s, r0e) = head merged in if r0e >= r1s - 1 then (r0s, max r0e r1e) : tail merged else r1 : merged) [head sorted] (tail sorted)
  where
    sorted = sortOn fst ranges

filterRangeByPred :: (Int -> Int -> Bool, Int) -> (Int, Int) -> [(Int, Int)]
filterRangeByPred (comp, cutoff) range@(start, end) =
  case (comp start cutoff, comp end cutoff) of
    (True, True) -> [(start, end)]
    (False, True) -> [(cutoff + 1, end)]
    (True, False) -> [(start, cutoff - 1)]
    (False, False) -> []

transformRange :: (Int -> Int) -> (Int, Int) -> (Int, Int)
transformRange t range = let a = t (fst range); b = t (snd range) in (min a b, max a b)

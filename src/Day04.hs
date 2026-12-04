module Day04 (part1, part2) where
import Data.Foldable (find)
import Data.List (findIndex)
import Data.Map.Strict (Map, fromList)
import qualified Data.Map.Strict as Map
import Data.Maybe
import qualified Data.Set as Set
import Data.Set (Set)
import Data.Char (isSpace)

part1 :: String -> String
part1 = solve False

part2 :: String -> String
part2 = solve True

solve :: Bool -> String -> String
solve singleLine input = show $ sum sols
  where
    filteredInput = if singleLine then filter ( not . isSpace) input else input
    indexedLines = map (zip [0..]) (lines filteredInput)
    sols = map findPeriod indexedLines

findPeriod :: [(Int, Char)] -> Int
findPeriod line = fromJust $ find (\p -> let grouped = getModularIndexMap p line in all ((<2) . Set.size) (Map.elems grouped)) [1..]

getModularIndexMap :: Int -> [(Int, Char)] -> Map Int (Set Char)
getModularIndexMap p ls = grouped2
  where
    modded = map (\(idx, char) -> (mod idx p, char)) ls
    filtered = filter ((/='?') . snd) modded
    grouped2 = Map.fromListWith Set.union [ (k, Set.singleton v) | (k, v) <- filtered ]

module Day01 (part1, part2) where
import Parse (ints)
import qualified Data.IntMap as Map
import Data.List (sort, sortOn)
import qualified Data.List as Map
import Data.Ord (Down(Down))

part1 :: String -> String
part1 = solution Down

part2 :: String -> String
part2 = solution id

solution :: Ord k => (Int -> k) ->  String -> String
solution ordering input = show $ foldr ((*) . fst) 1 (take 3 $ sortOn (ordering . snd) (Map.toList counts))
  where
    counts = Map.fromListWith (+) [(x,1 :: Int) | x <- ints input ]

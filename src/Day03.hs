module Day03 (part1, part2) where
import Parse (grid)
import qualified Data.Map.Strict as Map
import Data.Maybe
import Data.Tuple (swap)

part1 :: String -> String
part1 = solve False

part2 :: String -> String
part2 = solve True

isTree :: Char -> Bool
isTree = (=='#')

addT :: (Num a) => (a, a) -> (a, a) -> (a, a)
addT (a,b) (c,d) = (a+c, b+d)

solve :: Bool -> String -> String
solve allowRotate input = (show . length) isTreeSquares
  where
    (treeGrid, rows, cols) = grid input
    offsets = [(y, x) | y <- [0..rows-1], x <- [0..cols-1]]
    squares = [[ p1, p2, p3, p4 ] |
      offset@(y, x) <- offsets,
      v1 <- [0..if allowRotate then rows-y-1 else 0],
      v2 <- [0.. cols-x-1],
      let
        p1 = addT offset (v1, 0);
        p2 = addT offset (0, v2);
        p3 = addT offset (v2, v1 + v2);
        p4 = addT offset (v1+v2, v1),
        y + v1 + v2 < rows,
        x + v1 + v2 < cols,
        v2 > 0 ]
    isTreeSquares = filter (all (isTree . fromJust . flip Map.lookup treeGrid)) squares

module Day03 (part1, part2) where
import Parse (grid)
import qualified Data.Map.Strict as Map
import Data.Maybe
import Debug.Trace (traceShowId)
import Data.Tuple (swap)

part1 :: String -> String
part1 input = show $ length (filter and isTreeSquares)
  where
    (treeGrid, rows, cols) = grid input
    -- rects = [traceShowId (corners r1 r2 c1 c2) |r1 <- [0..rows-1], c1 <- [0..cols -1], r2 <- [0..r1 - 1], c2 <- [0..c1-1]]
    -- isTreeRects = traceShowId $ (map . map) (isTree . fromJust . flip Map.lookup treeGrid) rects
    squares = [(corners r1 (r1+len) c1 (c1+len)) |r1 <- [0..rows-1], c1 <- [0..cols -1], len <- [1..(minimum [rows - r1, cols - c1] )-1]]
    isTreeSquares = (map . map) (isTree . fromJust . flip Map.lookup treeGrid) squares
    -- foo = traceShowId $ length rects
    -- rectItems = map (map isTree) (map (\rect -> ))

corners r1 r2 c1 c2 = [(r1,c1), (r1, c2), (r2, c1), (r2,c2)]

isTree :: Char -> Bool
isTree = (=='#')

addT :: (Num a) => (a, a) -> (a, a) -> (a, a)
addT (a,b) (c,d) = (a+c, b+d)

inGrid rows cols (y, x) = (y < rows) && (y >= 0) && (x < cols) && (x >= 0)

part2 :: String -> String
part2 input = show $ length foo
  where 
    (treeGrid, rows, cols) = grid input
    offsets = [(y, x) | y <- [0..rows-1], x <- [0..cols-1]]
    squares = [[ p1, p2, p3, p4 ] | 
      p1@(y, x) <- offsets, 
      v1 <- [0..rows-y-1], 
      v2 <- [0..cols-x-1], 
      let 
        p2 = addT p1 (v1, v2); 
        p3 = addT p1 (v2, -v1); 
        p4 = addT p1 (v1+v2, v2-v1), 
        not (v1 == 0 && v2 == 0), v2/=0 , all ( inGrid rows cols ) [p1, p2, p3, p4] ]
    isTreeSquares = map and $ (map . map) (isTree . fromJust . flip Map.lookup treeGrid) squares
    foo = traceShowId $ (filter fst) (zip isTreeSquares squares)


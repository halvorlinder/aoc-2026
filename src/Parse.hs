-- | Input helpers for AoC puzzles. The types are fixed; the bodies are yours.
--
-- Use it from a day with:
--
-- > import Parse
--
-- Every function is 'undefined' until you write it, so calling one you haven't
-- implemented crashes with "Prelude.undefined" at runtime, but everything
-- still compiles.
--
-- Already available without writing anything: 'lines', 'words', 'read',
-- 'Data.List.transpose', and 'Data.List.Split.splitOn' from the split package.
module Parse
  ( -- * Text
    trim,
    paragraphs,
    splitOnce,

    -- * Numbers
    ints,
    naturals,
    digits,
    intLines,

    -- * Grids
    Pos,
    Grid,
    grid,
    inGrid,
    gridWith,
    gridBounds,
    findAll,
    neighbours4,
    neighbours8,
    showGrid,
  )
where

import Data.Map.Strict (Map, split, fromList)
import Data.Char (isSpace, isDigit, digitToInt)
import Data.List (dropWhileEnd, find, intercalate)
import Data.List.Split

-- * Text

-- | Remove leading and trailing whitespace.
--
-- > trim "  abc \n" == "abc"
trim :: String -> String
-- trim input = reverse (dropWhile isSpace (reverse (dropWhile isSpace input)))
trim = dropWhileEnd isSpace . dropWhile isSpace

-- | Split on blank lines. Many puzzles have sections separated by an empty
-- line, for example rules first and then updates.
--
-- > paragraphs "a\nb\n\nc\n" == ["a\nb", "c"]
paragraphs :: String -> [String]
paragraphs = splitOn "\n\n"

-- | Split at the first occurrence of a separator. The separator itself is
-- dropped. If it isn't found, everything goes into the first part.
--
-- > splitOnce ": " "Game 1: 3 blue, 4 red" == ("Game 1", "3 blue, 4 red")
splitOnce :: String -> String -> (String, String)
splitOnce delim input =
  case splitList of
   [] -> ("", "")
   (x : xs) -> (x , intercalate delim xs)
  where splitList = splitOn delim input

-- * Numbers

-- | Every integer in a string, in order, ignoring all other characters.
-- A '-' directly in front of digits makes the number negative.
--
-- > ints "p=-3,12 v=4,-5" == [-3, 12, 4, -5]
ints :: String -> [Int]
ints = map read . filter (any isDigit) . words . map (\c -> if isDigit c || c == '-' then c else ' ')

-- | Like 'ints', but '-' is just a separator. Use it where dashes are ranges,
-- not minus signs.
--
-- > naturals "11-22,95-115" == [11, 22, 95, 115]
naturals :: String -> [Int]
naturals = map read . words . map (\c -> if isDigit c then c else ' ')

-- | Each digit character as its own number, skipping everything else.
--
-- > digits "9081\n" == [9, 0, 8, 1]
digits :: String -> [Int]
digits = map digitToInt . filter isDigit

-- | 'ints' on each non-empty line.
--
-- > intLines "1 2\n-3 4\n" == [[1, 2], [-3, 4]]
intLines :: String -> [[Int]]
intLines = map ints . filter (not . all isSpace) . splitOn "\n"

-- * Grids

-- | A position in a grid as (row, column), with (0, 0) in the top-left
-- corner. Row first means 'Map' ordering walks the grid line by line.
type Pos = (Int, Int)

type Grid a = Map Pos a

-- | Turn a block of text into a grid of characters.
--
-- > grid "ab\ncd" == fromList [((0,0),'a'), ((0,1),'b'), ((1,0),'c'), ((1,1),'d')]
grid :: String -> (Grid Char, Int, Int)
-- grid input = [((r,c), chr) | (r, line) <- zip [0..] (lines input), (c, chr) <- zip [0..] line ]
grid input = (fromList gridList, rows, cols)
  where
    ls = zip [(0::Int)..] (lines input)
    rows = length ls
    cols = length $ snd $ head ls
    gridList = concatMap (\(row, line) -> zipWith (\ col char -> ((row, col), char)) [(0::Int)..] line) ls

inGrid :: Int -> Int -> (Int, Int) -> Bool
inGrid rows cols (y, x) = (y < rows) && (y >= 0) && (x < cols) && (x >= 0)

-- | Like 'grid', but converts each character, for example 'Data.Char.digitToInt'
-- for height maps, or @(== '#')@ for walls.
gridWith :: (Char -> a) -> String -> Grid a
gridWith = undefined
-- gridWith coverter input = [((r,c), chr) | (r, line) <- zip [0..] (lines input), (c, chr) <- zip [0..] line ]

-- | Top-left and bottom-right positions of a non-empty grid.
--
-- > gridBounds (grid "abc\ndef") == ((0, 0), (1, 2))
gridBounds :: Grid a -> (Pos, Pos)
gridBounds = undefined

-- | Every position holding a given value, for example the start 'S'.
--
-- > findAll 'S' (grid ".S\nS.") == [(0, 1), (1, 0)]
findAll :: (Eq a) => a -> Grid a -> [Pos]
findAll = undefined

-- | Up, down, left and right. Doesn't check whether they are inside the grid.
--
-- > neighbours4 (1, 1) == [(0, 1), (2, 1), (1, 0), (1, 2)]
neighbours4 :: Pos -> [Pos]
neighbours4 = undefined

-- | 'neighbours4' plus the four diagonals.
neighbours8 :: Pos -> [Pos]
neighbours8 = undefined

-- | Render a character grid back to text, one line per row. Handy with
-- 'putStrLn' while debugging.
--
-- > showGrid (grid "ab\ncd") == "ab\ncd"
showGrid :: Grid Char -> String
showGrid = undefined

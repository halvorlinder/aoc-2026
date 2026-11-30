module Main (main) where

import qualified Day01
import qualified Day02
import qualified Day03
import qualified Day04
import qualified Day05
import qualified Day06
import qualified Day07
import qualified Day08
import qualified Day09
import qualified Day10
import qualified Day11
import qualified Day12
import Test.Hspec

-- Paste each day's example input from the puzzle text and the expected answers.
-- Remove the pendingWith line once the example is in.
main :: IO ()
main = hspec $ do
  describe "Day01" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day01.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day01.part2 input `shouldBe` "")
  describe "Day02" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day02.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day02.part2 input `shouldBe` "")
  describe "Day03" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day03.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day03.part2 input `shouldBe` "")
  describe "Day04" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day04.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day04.part2 input `shouldBe` "")
  describe "Day05" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day05.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day05.part2 input `shouldBe` "")
  describe "Day06" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day06.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day06.part2 input `shouldBe` "")
  describe "Day07" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day07.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day07.part2 input `shouldBe` "")
  describe "Day08" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day08.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day08.part2 input `shouldBe` "")
  describe "Day09" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day09.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day09.part2 input `shouldBe` "")
  describe "Day10" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day10.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day10.part2 input `shouldBe` "")
  describe "Day11" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day11.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day11.part2 input `shouldBe` "")
  describe "Day12" $ do
    let input = ""
    it "part 1" $ pendingWith "add example" >> (Day12.part1 input `shouldBe` "")
    it "part 2" $ pendingWith "add example" >> (Day12.part2 input `shouldBe` "")

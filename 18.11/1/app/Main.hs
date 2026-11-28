module Main (main) where

import System.IO

main :: IO ()
main = withFile "../../L1.html" ReadMode $ \file -> do
  hSetEncoding file utf8
  contents <- hGetContents file
  let lessThanCount = length (filter (== '<') contents)
  print lessThanCount

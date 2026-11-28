module Main (main) where

import System.IO (IOMode (ReadMode), hGetContents, hSetEncoding, utf8, withFile)

main :: IO ()
main = withFile "../../L1.html" ReadMode $ \file -> do
  hSetEncoding file utf8
  contents <- hGetContents file
  print (length (filter (== '<') contents))

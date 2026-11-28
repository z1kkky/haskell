module Main (main) where

import System.IO

main :: IO ()
main = do
  withFile "../../L1.html" ReadMode $ \input -> do
    hSetEncoding input utf8
    contents <- hGetContents input
    withFile "every-third-line.txt" WriteMode $ \output -> do
      hSetEncoding output utf8
      hPutStr output (unlines (selectEveryThirdLine (lines contents)))

selectEveryThirdLine :: [String] -> [String]
selectEveryThirdLine [] = []
selectEveryThirdLine (_ : _ : thirdLine : remainingLines) =
  thirdLine : selectEveryThirdLine remainingLines
selectEveryThirdLine _ = []

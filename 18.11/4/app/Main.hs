module Main (main) where

import System.IO
import Text.Regex.PCRE ((=~))

main :: IO ()
main = do
  withFile "../../L1.html" ReadMode $ \input -> do
    hSetEncoding input utf8
    contents <- hGetContents input
    let headings = map getHeading (filter isHeading (lines contents))
    withFile "headings.txt" WriteMode $ \output -> do
      hSetEncoding output utf8
      hPutStr output (unlines headings)

isHeading :: String -> Bool
isHeading line = line =~ "(?i)<h[1-6]>.*</h[1-6]>"

getHeading :: String -> String
getHeading line = takeWhile (/= '<') (drop 4 line)

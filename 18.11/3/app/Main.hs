module Main (main) where

import System.IO
import Text.Regex.PCRE ((=~))

main :: IO ()
main = do
  withFile "../../L1.html" ReadMode $ \input -> do
    hSetEncoding input utf8
    contents <- hGetContents input
    let urls = map getUrl (filter hasLink (lines contents))
    withFile "https-urls.txt" WriteMode $ \output -> do
      hSetEncoding output utf8
      hPutStr output (unlines urls)

hasLink :: String -> Bool
hasLink line = line =~ "href=\"https://[^\"]+\""

getUrl :: String -> String
getUrl line = takeWhile (/= '"') (drop 6 (dropWhile (/= 'h') line))

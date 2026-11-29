module Main (main) where

import System.IO
import qualified Data.ByteString as BS
import qualified Data.Text as Text
import qualified Data.Text.Encoding as TextEncoding
import Text.Regex.PCRE ((=~))

main :: IO ()
main = do
  withFile "../../L1.html" ReadMode $ \input -> do
    hSetEncoding input utf8
    contents <- hGetContents input
    let headings = map normalizeHeading (getHeadings contents)
    withFile "headings.txt" WriteMode $ \output -> do
      hSetEncoding output utf8
      hPutStr output (unlines headings)

getHeadings :: String -> [String]
getHeadings contents =
  [Text.unpack (TextEncoding.decodeUtf8 heading) | [_, _, heading] <- matches]
  where
    matches = TextEncoding.encodeUtf8 (Text.pack contents) =~
      "(?is)<h([1-6])(?:[[:space:]][^>]*)?>(.*?)</h\\1[[:space:]]*>" :: [[BS.ByteString]]

normalizeHeading :: String -> String
normalizeHeading = unwords . words

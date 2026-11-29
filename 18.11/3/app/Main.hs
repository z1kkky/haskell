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
    let urls = getUrls contents
    withFile "https-urls.txt" WriteMode $ \output -> do
      hSetEncoding output utf8
      hPutStr output (unlines urls)

getUrls :: String -> [String]
getUrls line = [Text.unpack (TextEncoding.decodeUtf8 url) | [_, url] <- matches]
  where
    matches = TextEncoding.encodeUtf8 (Text.pack line) =~
      "<a[[:space:]][^>]*?(?<![-[:alnum:]_])href[[:space:]]*=[[:space:]]*\"(https://[^\" >]+)\"" :: [[BS.ByteString]]

module Main (main) where

import GHC.IO.Encoding (mkTextEncoding)
import System.IO (IOMode (ReadMode, WriteMode), hGetContents, hPutStr, hSetEncoding, utf8, withFile)

main :: IO ()
main = do
  cp866 <- mkTextEncoding "CP866"
  withFile "../4/headings.txt" ReadMode $ \input -> do
    hSetEncoding input utf8
    contents <- hGetContents input
    withFile "headings-cp866.txt" WriteMode $ \output -> do
      hSetEncoding output cp866
      hPutStr output contents

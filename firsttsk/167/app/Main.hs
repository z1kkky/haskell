-- № 167: y = lg(1 - 2cos x)
f167 :: Double -> Maybe Double
f167 x
    | t <= 0    = Nothing
    | otherwise = Just (logBase 10 t)
  where t = 1 - 2 * cos x

main :: IO ()
main = do
    print (f167 0)
    print (f167 (pi/2))
    print (f167 pi)
    print (f167 (3*pi/2))

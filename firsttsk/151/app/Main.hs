f151 :: Double -> Maybe Double
f151 x
    |x == -1 = Nothing
    |otherwise = Just(x^2/(1+x))
main :: IO ()
main = print(f151 2.0)
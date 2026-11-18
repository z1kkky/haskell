-- № 152: y = sqrt(3x - x^3)
f152 :: Double -> Maybe Double
f152 x
    | t < 0     = Nothing
    | otherwise = Just (sqrt t)
  where t = 3*x - x*x*x

main :: IO ()
main = do
    print (f152 (-2))
    print (f152 (-1))
    print (f152 0)
    print (f152 1)
    print (f152 2)

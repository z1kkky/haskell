-- 165.3: y = sqrt(sin 2x) - sqrt(sin 3x), 0 <= x <= 2pi



nol :: Double -> Double
nol t
    | abs t < 1e-12 = 0
    | otherwise     = t

f165 :: Double -> Maybe Double
f165 x
    | x < 0 || x > 2*pi = Nothing
    | a < 0 || b < 0    = Nothing
    | otherwise         = Just (sqrt a - sqrt b)
  where
    a = nol (sin (2*x))
    b = nol (sin (3*x))

main :: IO ()
main = do
    print (f165 0)
    print (f165 (pi/6))
    print (f165 (pi/3))
    print (f165 (pi/2))
    print (f165 pi)
    print (f165 (2*pi))

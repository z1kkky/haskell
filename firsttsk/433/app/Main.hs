-- № 433: (1^3 + 4^3 + 7^3 + ... + (3n-2)^3) / (1 + 4 + 7 + ... + (3n-2))^2
f :: Double -> Double
f n = verh / (niz * niz)
  where
    verh = sum [(3*k - 2) * (3*k - 2) * (3*k - 2) | k <- [1..n]]
    niz  = sum [3*k - 2                           | k <- [1..n]]

main :: IO ()
main = do
    print (f 10)
    print (f 100)
    print (f 1000)
    print (f 10000)
    print (f 100000)
-- ответ: 3

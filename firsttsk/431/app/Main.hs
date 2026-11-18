-- № 431: (1^2 + 3^2 + ... + (2n-1)^2) / (2^2 + 4^2 + ... + (2n)^2)
f :: Double -> Double
f n = verh / niz
  where
    verh = sum [(2*k - 1) * (2*k - 1) | k <- [1..n]]
    niz  = sum [(2*k) * (2*k)         | k <- [1..n]]

main :: IO ()
main = do
    print (f 10)
    print (f 100)
    print (f 1000)
    print (f 10000)
    print (f 100000)
-- ответ: 1

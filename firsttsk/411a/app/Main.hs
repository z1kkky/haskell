-- № 411a: предел при x -> 0 от (x^2 - 1) / (2x^2 - x - 1)
f :: Double -> Double
f x = (x*x - 1) / (2*x*x - x - 1)

main :: IO ()
main = do
    print (f 0.1)
    print (f 0.01)
    print (f 0.001)
    print (f 0.0001)
    print (f (-0.1))
    print (f (-0.01))
    print (f (-0.001))
    print (f (-0.0001))
-- ответ: 1

-- 411b: предел при x -> 1 от (x^2 - 1) / (2x^2 - x - 1)
f :: Double -> Double
f x = (x*x - 1) / (2*x*x - x - 1)

-- задание 3: предел 2/3

poisk :: Double -> Double -> Double
poisk eps h
    | abs (f (1+h) - 2/3) < eps = h
    | otherwise                 = poisk eps (h/2)

main :: IO ()
main = do
    -- задание 2
    print (f 1.1)
    print (f 1.01)
    print (f 1.001)
    print (f 1.0001)
    print (f 0.9)
    print (f 0.99)
    print (f 0.999)
    print (f 0.9999)
    -- ответ: 2/3

    -- задание 3
    putStrLn "задание 3:"
    print (poisk 0.01 1)
    print (poisk 0.001 1)
    print (poisk 0.0001 1)

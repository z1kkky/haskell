-- 411c: предел при n -> бесконечность от (n^2 - 1) / (2n^2 - n - 1)
f :: Double -> Double
f n = (n*n - 1) / (2*n*n - n - 1)

-- задание 3: предел 1/2

poisk :: Double -> Double -> Double
poisk eps n
    | abs (f n - 0.5) < eps = n
    | otherwise             = poisk eps (n + 1)

-- задание 4: предел НЕ известен

avto :: Double -> Double -> Double
avto eps n
    | abs (f (2*n) - f n) < eps = f (2*n)
    | otherwise                 = avto eps (2*n)

main :: IO ()
main = do
    -- Задание 2
    print (f 10)
    print (f 100)
    print (f 1000)
    print (f 10000)
    print (f 100000)
    -- ответ: 1/2

    putStrLn "Задание 3:"
    print (poisk 0.01 2)
    print (poisk 0.001 2)
    print (poisk 0.0001 2)

    putStrLn "Задание 4:"
    print (avto 0.01 2)
    print (avto 0.001 2)
    print (avto 0.0001 2)

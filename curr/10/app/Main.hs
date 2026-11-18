f3 :: Eq a => a -> [a] -> Int
f3 _ [] = 0
f3 e (x:xs)
    | x == e    = 1 + f3 e xs
    | otherwise = f3 e xs

f4 :: Eq a => [a]-> Maybe a
f4 xs = proverka xs
    where 
        n = length xs
        proverka [] = Nothing
        proverka (y:ys)
            |f3 y xs * 2 > n = Just y
            |otherwise = proverka ys

main :: IO()
main = do
    print (f4 [3, 3, 4, 2, 4, 4, 2, 4, 4 :: Int])
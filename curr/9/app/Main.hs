f3 :: Eq a => a->[a]->Int
f3 e[] = 0
f3 e(x:xs)
    |x == e = 1+f3 e xs
    |otherwise = f3 e xs

main::IO()
main = do 
    print (f3 4 [1, 4, 4, 6, 4 :: Int])

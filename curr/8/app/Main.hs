f2 :: Ord a => [a] -> [a] -> [a]
f2 [] ys = ys
f2 xs [] = xs
f2(x:xs)(y:ys)
    |x<=y = x:f2 xs (y:ys)
    |otherwise = y:f2(x:xs)ys

main::IO()
main = do
    print (f2 [1,4,4,6,73,543,624] [2,2,4,6,8,8,32,44,56,78,87,89,91,95 :: Int])
    print (length (f2 [1,4,4,6,73,543,624] [2,2,4,6,8,8,32,44,56,78,87,89,91,95 :: Int]))
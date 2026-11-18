f1:: [Int] -> Int
f1 x = poisk 0
    where 
        poisk n
            | elem n x = poisk(n+1)
            | otherwise = n

main::IO()
main = do
    print(f1[23,7,44,5,1,5,2,8,11,3,7,6,0,9])
    print(f1[0..1000])

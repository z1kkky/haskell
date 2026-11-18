--main :: IO()
--main = print(sum(map(^2)(filter(\i -> mod i 2 == 0)[1..100])))

{-fib :: Int -> Int
fib 0 = 0
fib 1 = 1
fib n = fib(n-1) + fib(n-2)

main::IO()
main=print(map fib [0..9])-}


grade :: Int -> String
grade n 
    |n <20 && n>=0 = "huevo"
    |n>20&&n<50 = "norm"
    |n>50 && n< 70 = "xorosho"
    |n>70 && n<= 100 = "ZAEBIS"
    |otherwise = "error"







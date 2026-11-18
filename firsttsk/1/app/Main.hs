uncurry1 :: (t1 -> t2 -> t3) -> (t1, t2) -> t3
uncurry1 f = \(x,y) -> f x y 

curry :: ((a, b) -> t) -> a -> b -> t
curry f x y = f(x,y)

uncurry2 :: (t1 -> t2 -> t3) -> (t1, t2) -> t3
uncurry2 f (x,y) = f x y 

add2 :: Int -> Int -> Int
add2 x y = x+y

main :: IO()
main = print(uncurry2 add2 (3,4))
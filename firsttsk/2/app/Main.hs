abs1 :: Int -> Int
abs1 x = if x >= 0 then x else -x

main :: IO ()
main = print (abs1 (-5))
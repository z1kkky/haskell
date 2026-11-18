-- 154а: y = lg(x*x - 4)
-- Область определения: x*x - 4 > 0, т.е. |x| > 2
f154 :: Double -> Maybe Double
f154 x
    | t <= 0    = Nothing
    | otherwise = Just (logBase 10 t)
  where t = x*x - 4

main :: IO ()
main = mapM_ (\x -> putStrLn (show x ++ " -> " ++ show (f154 x))) [-5, -3, -2, 0, 2, 2.5, 3, 10]

rast :: (Double, Double) -> (Double, Double) -> Double
rast (x1, y1) (x2, y2) = (x2 - x1)*(x2 - x1) + (y2 - y1)*(y2 - y1)

minRast :: [(Double, Double)] -> Double
minRast ps = minimum [rast p q | p <- ps, q <- ps, p /= q]

main :: IO ()
main = print (sqrt((minRast [((-5.23), 4.2), (2.456, 13.234), (11241, 211.2), ((-1), 0)])))
alle :: Eq a => [a] -> Bool
alle (x:y:rest) = x == y && alle(y:rest)
alle _= True

main::IO()
main = do
    print (alle[5,5, 5])
    print (alle[5,3,5])


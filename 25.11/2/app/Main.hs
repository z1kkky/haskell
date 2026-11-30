
data Person = Person{
    name   :: String,
    age    :: Int,
    weight :: Double
}deriving (Eq, Show, Read)

seria::Person->String
seria p = "name = " ++ show(name p) ++"\n"++
    "age = " ++ show(age p) ++ "\n" ++
    "weight = " ++ show(weight p)




main::IO()
main = do
    content <- readFile "../text.txt"
    let p2 = read content :: Person
    writeFile "../res.txt" (seria p2)
    

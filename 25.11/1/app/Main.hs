data Person = Person{
    name   :: String,
    age    :: Int,
    weight :: Double
}deriving (Eq, Show, Read)

p1::Person
p1 = Person "wini" 7 20.5

str :: String 
str = show(p1)

main :: IO ()
main = writeFile "../text.txt" str


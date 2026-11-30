import Data.Maybe (fromJust)

data Person = Person{
    name   :: String,
    age    :: Int,
    weight :: Double
}deriving (Eq, Show, Read)

parse::String -> (String, String)
parse str = 
    let (key,val) = break (== '=') str
        vall = drop 2 val
        keyy = filter (/= ' ') key
    in (keyy,vall)

main :: IO()
main = do 
    content <- readFile "../res.txt"
    let srt = lines content
    let pairs = map parse srt 
    let a = lookup "name" pairs
    let b = lookup "age" pairs
    let c = lookup "weight" pairs
    let n = read(fromJust a)::String
    let ag = read(fromJust b)::Int
    let w = read (fromJust c)::Double
    let p2 = Person n ag w
    print p2
    

    
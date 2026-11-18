deliteli :: Int -> [Int]
deliteli n = [d| d <- [1..n-1], mod n d == 0]

sover :: [Int]
sover = [n|n <- [1..], sum(deliteli n) == n]

main::IO()
main = print(take 4 sover)
pary :: [(Int,Int)]
pary = [(x,s-x) | s <- [2..], x <- [1..s-1]]

main::IO()
main = print(take 10 pary)
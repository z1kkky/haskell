troiki::[(Int,Int,Int)]
troiki = [(x,y,z) | z <- [1..], y <-[1..z], x <- [1..y], x*x + y*y == z*z]

main::IO()
main = print (take 10 troiki)
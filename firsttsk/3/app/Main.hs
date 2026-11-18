sub x y = x - y

bind2 f y = \x -> f x y

dec = bind2 sub 1

main::IO()
main = print(dec 42)

\x -> sub -> sub x 1 42
sub 42 1 -> 41

каждый должен написать функцию карри анкарри и бинд2 
ёё
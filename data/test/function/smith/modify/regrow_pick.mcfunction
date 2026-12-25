#> test:smith/modify/regrow_pick
# 選んだ添字を smith.rr.i に書く
# @input
#   macro {max}
#       最後のサブステの添字
# @within function test:smith/modify/regrow_loop
$execute store result storage test: smith.rr.i int 1 run function test:rng/roll {key:"substatus_regrow",min:0,max:$(max)}

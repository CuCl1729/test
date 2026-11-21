#> test:smith/regrow_pick
# @macro max: 最後のサブステの添字。選んだ添字を smith.rr.i に書く
$execute store result storage test: smith.rr.i int 1 run function test:rng/roll {key:"substatus_regrow",min:0,max:$(max)}

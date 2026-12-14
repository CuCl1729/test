#> test:buff/resource/value_int
# 内部。#big_x test.temporary(古い int の値)を大きな数にして #b に入れる
# @within function test:buff/resource/value
function test:big/from_int
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo

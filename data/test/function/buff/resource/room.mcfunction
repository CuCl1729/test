#> test:buff/resource/room
# 内部。回復の容量: #a = 上限 #br_max − 今 #br_cur(test.big.hi / .lo)
# @within function test:buff/resource/apply
scoreboard players operation #a test.big.hi = #br_max test.big.hi
scoreboard players operation #a test.big.lo = #br_max test.big.lo
scoreboard players operation #b test.big.hi = #br_cur test.big.hi
scoreboard players operation #b test.big.lo = #br_cur test.big.lo
function test:big/sub

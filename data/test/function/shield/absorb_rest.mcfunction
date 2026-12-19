#> test:shield/absorb_rest
# 内部。シールドより多く減るとき: #b = 減る量 − シールド、シールドは0
# @context HPが減る人
# @within function test:shield/absorb
scoreboard players operation #sh_t test.big.hi = #a test.big.hi
scoreboard players operation #sh_t test.big.lo = #a test.big.lo
scoreboard players operation #a test.big.hi = #b test.big.hi
scoreboard players operation #a test.big.lo = #b test.big.lo
scoreboard players operation #b test.big.hi = #sh_t test.big.hi
scoreboard players operation #b test.big.lo = #sh_t test.big.lo
function test:big/sub
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
scoreboard players set @s test.status.shield.hi 0
scoreboard players set @s test.status.shield.lo 0

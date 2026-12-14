#> test:big/add
# #a に #b を足す。範囲を超えたら上限か下限で止める。
# 大きな数は test.big.hi / test.big.lo の組で、値 = hi×10000 + lo(lo はいつも 0〜9999、符号は hi だけが持つ)。
# @within
#   function test:buff/**
#   function test:damage/**
#   function test:equip/**
#   function test:job/**
#   function test:magic/**
#   function test:status/**
scoreboard players operation #a test.big.lo += #b test.big.lo
scoreboard players operation #big_c test.temporary = #a test.big.lo
scoreboard players operation #big_c test.temporary /= #10000 test.constant
scoreboard players operation #a test.big.lo %= #10000 test.constant
# compute の足し算は途中を64bitで持ち、答えが32bitに収まらないときだけ失敗する(失敗すると0が入る)
execute store success score #big_ok test.temporary store result score #big_s test.temporary run compute default integer {"type":"minecraft:add","inputs":[{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#a"},"score":"test.big.hi"},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#b"},"score":"test.big.hi"},{"type":"minecraft:score","target":{"type":"minecraft:fixed","name":"#big_c"},"score":"test.temporary"}]}
execute if score #big_ok test.temporary matches 0 if score #b test.big.hi matches 0.. run return run function test:big/max
execute if score #big_ok test.temporary matches 0 run return run function test:big/min
scoreboard players operation #a test.big.hi = #big_s test.temporary
execute if score #a test.big.hi matches ..-2147483648 run function test:big/min

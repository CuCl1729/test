#> test:status/mp/spend
# MPを #big_x test.temporary(32bitの消費量)だけ払う。MPは大きな数なので、足りるかは組のまま正確に比べる。
# 足りれば払って1、足りなければ何も変えずに0を返す
# @context 払う人
# @within
#   function test:action/**
#   function test:battle/**
#   function test:consumable/**
#   function test:job/**
#   function test:magic/**
execute if score @s test.job.blood_rate matches 1.. run return run function test:status/mp/spend_blood
function test:big/from_int
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
execute store result score #a test.big.hi run scoreboard players get @s test.status.mp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.mp.lo
execute store result score #res_cmp test.temporary run function test:big/cmp
execute if score #res_cmp test.temporary matches -1 run return 0
function test:big/sub
scoreboard players operation @s test.status.mp.hi = #a test.big.hi
scoreboard players operation @s test.status.mp.lo = #a test.big.lo
return 1

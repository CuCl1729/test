#> test:status/mp/heal
# MPに #b(大きな数)を足す。最大MPを超えたら最大MPにし(最大MPの得点が無ければ切らない)、負になったら0にする。
# #b を0にして呼ぶと、最大MPと0で切るだけになる
# @context MPを足す相手
# @within
#   function test:consumable/heal
#   function test:equip/rebuild_status
#   function test:status/regene/mp
execute store result score #a test.big.hi run scoreboard players get @s test.status.mp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.mp.lo
function test:big/add
execute store result score #b test.big.hi run scoreboard players get @s test.status.mp_max.hi
execute store result score #b test.big.lo run scoreboard players get @s test.status.mp_max.lo
execute store result score #res_cmp test.temporary run function test:big/cmp
execute if score #res_cmp test.temporary matches 1 if score @s test.status.mp_max.hi = @s test.status.mp_max.hi run scoreboard players operation #a test.big.hi = #b test.big.hi
execute if score #res_cmp test.temporary matches 1 if score @s test.status.mp_max.hi = @s test.status.mp_max.hi run scoreboard players operation #a test.big.lo = #b test.big.lo
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.lo 0
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.hi 0
scoreboard players operation @s test.status.mp.hi = #a test.big.hi
scoreboard players operation @s test.status.mp.lo = #a test.big.lo

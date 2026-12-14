#> test:status/hp/heal
# HPに #b(大きな数)を足す。最大HPを超えたら最大HPにし(最大HPの得点が無ければ切らない)、test:status/hp/sync を呼ぶ。
# 足す量が負なら減り、0で止まる。#b を0にして呼ぶと、最大HPで切るだけになる
# @context HPを足す相手
# @within
#   function test:consumable/heal
#   function test:equip/rebuild_status
#   function test:magic/effect/heal
#   function test:status/regene/hp
execute store result score #a test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp.lo
function test:big/add
execute store result score #b test.big.hi run scoreboard players get @s test.status.hp_max.hi
execute store result score #b test.big.lo run scoreboard players get @s test.status.hp_max.lo
execute store result score #res_cmp test.temporary run function test:big/cmp
execute if score #res_cmp test.temporary matches 1 if score @s test.status.hp_max.hi = @s test.status.hp_max.hi run scoreboard players operation #a test.big.hi = #b test.big.hi
execute if score #res_cmp test.temporary matches 1 if score @s test.status.hp_max.hi = @s test.status.hp_max.hi run scoreboard players operation #a test.big.lo = #b test.big.lo
scoreboard players operation @s test.status.hp.hi = #a test.big.hi
scoreboard players operation @s test.status.hp.lo = #a test.big.lo
function test:status/hp/sync

#> test:altar/mark
# @context 祭壇で呼んだばかりの敵
# @within function test:altar/call
function test:spawn/mark with storage test: spawn_work.p
tag @s add altar_enemy
tag @s add altar_new
scoreboard players operation @s test.altar.near = #spawn_now test.temporary

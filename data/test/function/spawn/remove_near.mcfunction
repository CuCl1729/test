#> test:spawn/remove_near
# 3ブロック以内の湧き場所を1つ消す(記録・両マップの状態・そこから出た敵)
# @context プレイヤー
# @within function test:debug/remove_spawn
data modify storage test: spawn_work.q set value []
data modify storage test: spawn_work.q set from storage test: spawn_world.ids
execute store result score #spawn_found test.temporary run function test:spawn/remove_loop
execute if score #spawn_found test.temporary matches 0 run tellraw @s {text:"近くに湧き場所が無い",color:"gray"}

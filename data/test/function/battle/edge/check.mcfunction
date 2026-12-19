#> test:battle/edge/check
# 床より下に落ちていたら立ち位置へ戻し、床のいちばん外側の1マス(端)にいれば test:battle/edge/reach
# @context アリーナにいる戦闘中のプレイヤー
# @within function test:tick

execute store result score #edge_y test.temporary run data get entity @s Pos[1]
execute if score #edge_y test.temporary matches ..99 run return run function test:battle/slot/tp

execute store result score #edge_x test.temporary run data get entity @s Pos[0]
execute store result score #edge_z test.temporary run data get entity @s Pos[2]
scoreboard players operation #edge_x0 test.temporary = @s test.battle.arena
scoreboard players remove #edge_x0 test.temporary 1
scoreboard players operation #edge_x0 test.temporary *= #500 test.constant
scoreboard players operation #edge_x test.temporary -= #edge_x0 test.temporary

execute if score #edge_x test.temporary matches 1..12 if score #edge_z test.temporary matches 1..12 run return 0
function test:battle/edge/reach

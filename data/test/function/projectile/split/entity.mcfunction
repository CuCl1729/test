#> test:projectile/split/entity
# 敵に当たった弾を、飛んでいた向きを中心に扇に分ける。当たった敵(split_hit)には子が当たらず、追尾も狙わない
# @context 投射体(当たりの処理は済んでいる)
# @within function test:projectile/move_body
scoreboard players set #homing_eid test.temporary 0
execute as @e[tag=split_hit,limit=1] run function test:magic/homing/mark
scoreboard players operation #split_skip test.temporary = #homing_eid test.temporary
tag @e[tag=split_hit] add homing_skip
tag @e remove split_hit
function test:projectile/split/can
execute store result score #split_yaw test.temporary run data get entity @s Rotation[0] 1000
execute store result score #split_pitch test.temporary run data get entity @s Rotation[1] 1000
function test:projectile/split/fan
tag @e remove homing_skip
function test:projectile/kill

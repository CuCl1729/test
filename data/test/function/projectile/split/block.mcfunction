#> test:projectile/split/block
# 壁や地面に当たった弾を、来た向き(逆向き)を中心に扇に分ける
# @context 投射体(#split_n は test:projectile/split/can が入れてある)
# @within function test:projectile/move_body
scoreboard players set #split_skip test.temporary 0
execute store result score #split_yaw test.temporary run data get entity @s Rotation[0] 1000
scoreboard players add #split_yaw test.temporary 180000
execute store result score #split_pitch test.temporary run data get entity @s Rotation[1] -1000
function test:projectile/split/fan
function test:projectile/kill

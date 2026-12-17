#> test:projectile/split/fan
# #split_yaw / #split_pitch(度×1000)を中心に、#split_n 発を asset.config.magic_fan_angle の扇に並べて出す
# @context 投射体
# @within
#   function test:projectile/split/block
#   function test:projectile/split/entity
execute store result score #split_step test.temporary run data get storage test: asset.config.magic_fan_angle 1000
scoreboard players operation #split_step test.temporary /= #split_n test.temporary
# 最初の1発の向き = 中心 − 間隔 × (数 − 1) ÷ 2
scoreboard players operation #split_i test.temporary = #split_n test.temporary
scoreboard players remove #split_i test.temporary 1
scoreboard players operation #split_i test.temporary *= #split_step test.temporary
scoreboard players operation #split_i test.temporary /= #2 test.constant
scoreboard players operation #split_yaw test.temporary -= #split_i test.temporary
execute store result storage test: split_work.pitch float 0.001 run scoreboard players get #split_pitch test.temporary
data remove storage test: split_work.root
execute if data entity @s data.magic_root run data modify storage test: split_work.root set from entity @s data.magic_root
scoreboard players set #split_i test.temporary 0
function test:projectile/split/fan_loop

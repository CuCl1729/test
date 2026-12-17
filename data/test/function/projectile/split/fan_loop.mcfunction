#> test:projectile/split/fan_loop
# @context 投射体
# @within
#   function test:projectile/split/fan
#   function test:projectile/split/fan_loop
execute store result storage test: split_work.yaw float 0.001 run scoreboard players get #split_yaw test.temporary
function test:projectile/split/one with storage test: split_work
scoreboard players operation #split_yaw test.temporary += #split_step test.temporary
scoreboard players add #split_i test.temporary 1
execute if score #split_i test.temporary < #split_n test.temporary run function test:projectile/split/fan_loop

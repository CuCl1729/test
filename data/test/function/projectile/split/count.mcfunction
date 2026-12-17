#> test:projectile/split/count
# 分裂する数 #split_n = 持ち主の multi_shot(無ければ1) + 1
# @context 弾の持ち主
# @within function test:projectile/split/can
scoreboard players set #split_n test.temporary 1
execute if score @s test.multi_shot matches 1.. run scoreboard players operation #split_n test.temporary = @s test.multi_shot
scoreboard players add #split_n test.temporary 1
return 1

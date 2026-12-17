#> test:projectile/split/can
# この弾が分裂するなら1。持ち主が分裂弾(test.job.split)を持ち、弾がまだ分裂で生まれたものでないとき。
# 分裂する数(持ち主の multi_shot + 1)を #split_n に入れる
# @context 投射体
# @within
#   function test:projectile/move_body
#   function test:projectile/split/entity
execute if entity @s[tag=split_child] run return fail
execute unless score @s test.owner = @s test.owner run return fail
scoreboard players operation #split_owner test.temporary = @s test.owner
execute as @a if score @s OhMyDatID = #split_owner test.temporary if score @s test.job.split matches 1.. run return run function test:projectile/split/count
return fail

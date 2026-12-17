#> test:battle/action/skill_cast/split_pick
# 候補(split_cand)の先頭から #split_k 体ぶん外し、残った先頭を当たり先にする
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/split_hit_loop
#   function test:battle/action/skill_cast/split_pick
execute if score #split_k test.temporary matches ..0 run return 0
tag @e[tag=split_cand,limit=1] remove split_cand
scoreboard players remove #split_k test.temporary 1
function test:battle/action/skill_cast/split_pick

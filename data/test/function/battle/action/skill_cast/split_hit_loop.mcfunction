#> test:battle/action/skill_cast/split_hit_loop
# 追加の当たりを1回ずつ。生きている敵が居なくなったら止める
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/split_hit_loop
#   function test:battle/action/skill_cast/split_hits
execute if score #split_n test.temporary matches ..0 run return 0
scoreboard players remove #split_n test.temporary 1
tag @e remove split_cand
execute as @e[tag=enemy,tag=battle_member,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id run tag @s add split_cand
execute store result score #split_k test.temporary if entity @e[tag=split_cand]
execute if score #split_k test.temporary matches 0 run return 0
scoreboard players remove #split_k test.temporary 1
data modify storage test: split_work.roll set value {key:"split_target",min:0}
execute store result storage test: split_work.roll.max int 1 run scoreboard players get #split_k test.temporary
execute store result score #split_k test.temporary run function test:rng/roll with storage test: split_work.roll
function test:battle/action/skill_cast/split_pick
execute as @e[tag=split_cand,limit=1] run function test:battle/action/skill_cast/split_hit_one
function test:battle/action/skill_cast/split_hit_loop

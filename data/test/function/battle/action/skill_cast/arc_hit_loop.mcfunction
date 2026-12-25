#> test:battle/action/skill_cast/arc_hit_loop
# 1回ずつ跳ねる。跳ね先が無くなったら止める
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/arc_hit_loop
#   function test:battle/action/skill_cast/arc_hits
execute if score #arc_n test.temporary matches ..0 run return 0
scoreboard players remove #arc_n test.temporary 1
tag @e remove arc_next
tag @e remove arc_cand
execute as @e[tag=enemy,tag=battle_member,tag=!arc_done,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id run tag @s add arc_cand
execute at @e[tag=arc_from,limit=1] run tag @e[tag=arc_cand,sort=nearest,limit=1] add arc_next
execute unless entity @e[tag=arc_next] run return 0
scoreboard players operation #big_p test.temporary = #arc_p test.temporary
function test:damage/set/scale {who:"#damage"}
execute as @e[tag=arc_next,limit=1] run function test:battle/action/skill_cast/split_hit_one
tag @e remove arc_from
tag @e[tag=arc_next] add arc_from
tag @e[tag=arc_next] add arc_done
function test:battle/action/skill_cast/arc_hit_loop

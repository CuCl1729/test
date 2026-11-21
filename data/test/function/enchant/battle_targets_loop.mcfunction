#> test:enchant/battle_targets_loop
# 候補(同じ戦闘の生きている敵で、まだ当てる相手でないもの)に印を付けてから、狙った相手に一番近い1体を選ぶ
# (execute は条件を全員ぶん先に見るので、得点で「最初の1体だけ」と絞ることはできない)
# @within
#   function test:enchant/battle_targets
#   function test:enchant/battle_targets_loop
execute if score #ent_n test.temporary matches ..0 run return 0
execute at @e[tag=battle_target,tag=!ench_extra,limit=1] as @e[tag=battle_member,tag=enemy,tag=!battle_target,distance=..64,scores={test.status.hp=1..}] if score @s test.battle.id = #target_battle test.battle.id run tag @s add ench_cand
execute at @e[tag=battle_target,tag=!ench_extra,limit=1] run tag @e[tag=ench_cand,sort=nearest,limit=1] add ench_extra
tag @e remove ench_cand
execute unless entity @e[tag=ench_extra,tag=!battle_target] run return 0
tag @e[tag=ench_extra,tag=!battle_target] add battle_target
scoreboard players remove #ent_n test.temporary 1
function test:enchant/battle_targets_loop

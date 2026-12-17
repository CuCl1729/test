#> test:battle/ui/target_confirm
# @e[tag=battle_target]に選択済みの対象が1体以上いる
# @context 決定ボタンを押したプレイヤー
# @within function test:battle/ui/target_resolve

scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.awaiting_target 0

execute if score @s test.battle.pending_target_action matches 1 run function test:battle/action/attack_resolve
execute if score @s test.battle.pending_target_action matches 2 run function test:battle/action/skill_cast/projectile_resolve
execute if score @s test.battle.pending_target_action matches 3 run function test:battle/action/job_skill/magic/resolve
execute if score @s test.battle.pending_target_action matches 4 run function test:battle/action/weapon_skill/resolve
execute if score @s test.battle.pending_target_action matches 5 run function test:job/skill/party/battle_resolve

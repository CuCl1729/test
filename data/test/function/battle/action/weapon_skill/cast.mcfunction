#> test:battle/action/weapon_skill/cast
# 投射の技は1体を狙うので、敵が2体以上なら通常攻撃と同じく相手を選ばせ(pending_target_action 4)、
# 選んだあとに test:battle/action/weapon_skill/resolve から撃つ。範囲・自己の技はすぐ撃つ
# @context 手番のプレイヤー
# @input
#   macro {i}
#       スキルの一覧で選んだ武器の技(data.turn.wa の添字)
# @within function test:battle/action/skill_list/dispatch
execute unless function test:battle/ui/current_actor run return 0
$execute unless data entity @n[tag=battle_marker,distance=..64] data.turn.wa[$(i)] run return run function test:battle/action/skill_cast/refused
$data modify entity @n[tag=battle_marker,distance=..64] data.turn.pending_weapon set value {i:$(i)}
$data modify storage test: battle_ws_form set from entity @n[tag=battle_marker,distance=..64] data.turn.wa[$(i)].form
$execute unless data storage test: {battle_ws_form:"projectile"} run return run function test:battle/action/weapon_skill/fire {i:$(i)}

scoreboard players set @s test.battle.pending_target_action 4
scoreboard players operation #ws_battle test.battle.id = @s test.battle.id
scoreboard players set #enemy_count test.temporary 0
execute as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #ws_battle test.battle.id run scoreboard players add #enemy_count test.temporary 1
execute if score #enemy_count test.temporary matches 0 run return run function test:battle/action/no_target
execute if score #enemy_count test.temporary matches 1 as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #ws_battle test.battle.id run tag @s add battle_target
execute if score #enemy_count test.temporary matches 1 run return run function test:battle/action/weapon_skill/resolve
scoreboard players set @s test.battle.target_max 1
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/target_select
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/target_minecart

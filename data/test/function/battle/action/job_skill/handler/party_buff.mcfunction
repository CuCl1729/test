#> test:battle/action/job_skill/handler/party_buff
# 味方にバフを掛ける。target all: 同じ戦闘の生きている味方全員。target one: 味方を選ばせる(test:battle/ui/target_select の味方版、
# pending_target_action 5。決まったら test:job/skill/party/battle_resolve)。味方が自分だけなら選ばずに自分に掛ける
# @context 手番のプレイヤー
# @input
#   macro {buff_id, stacks, radius, target}
#       target: one | all(radius はターン制では使わない)
# @within function test:battle/action/job_skill_dispatch
function #oh_my_dat:please
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.pending_party set value {job:"",node:""}
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.pending_party.job set from storage test: job_work.skill_entry.job
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.pending_party.node set from storage test: job_work.skill_entry.id
function test:battle/target/clear
scoreboard players operation #party_battle test.battle.id = @s test.battle.id
execute if data storage test: job_work.skill_entry.params{target:"all"} as @a[tag=battle_member,scores={test.status.alive=1}] if score @s test.battle.id = #party_battle test.battle.id run tag @s add battle_target
execute if data storage test: job_work.skill_entry.params{target:"all"} run return run function test:job/skill/party/battle_resolve

scoreboard players set #ally_count test.temporary 0
execute as @a[tag=battle_member,scores={test.status.alive=1}] if score @s test.battle.id = #party_battle test.battle.id run scoreboard players add #ally_count test.temporary 1
execute if score #ally_count test.temporary matches ..1 run tag @s add battle_target
execute if score #ally_count test.temporary matches ..1 run return run function test:job/skill/party/battle_resolve
scoreboard players set @s test.battle.pending_target_action 5
data modify entity @n[tag=battle_marker,distance=..64] data.turn.pick_ally set value 1b
scoreboard players set @s test.battle.target_max 1
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/target_select
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/target_minecart

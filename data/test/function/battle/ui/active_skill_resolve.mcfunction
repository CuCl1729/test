#> test:battle/ui/active_skill_resolve
# 1000 以上はページ送り(1000 + 行き先のページ)、それ以外は一覧(data.turn.active_skill_slot)の番号(1から)
# @context チャットでスキルを選んだ手番のプレイヤー(test:battle/ui/active_skill_poll から)
# @within function test:battle/ui/active_skill_poll
scoreboard players operation #target_index test.temporary = @s test.battle.active_skill_select
scoreboard players set @s test.battle.active_skill_select 0
scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.awaiting_skill 0
execute if score #target_index test.temporary matches 1000.. run return run function test:battle/ui/active_skill_page
scoreboard players remove #target_index test.temporary 1
data modify storage test: skill_list_pick set value {kind:""}
execute store result storage test: skill_list_pick_at.i int 1 run scoreboard players get #target_index test.temporary
function test:battle/ui/active_skill_pick with storage test: skill_list_pick_at
execute if data storage test: skill_list_pick{kind:""} run return run function test:battle/action/skill_list/chat {page:0}
function test:battle/action/skill_list/dispatch

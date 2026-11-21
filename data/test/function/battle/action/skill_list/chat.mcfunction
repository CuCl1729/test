#> test:battle/action/skill_list/chat
# 一覧を10件ずつチャットに出す。押すと
# /trigger test.battle.active_skill_select set <番号>(1から)、ページ送りは 1000 + 行き先のページ(test:battle/ui/active_skill_resolve)
# @context 手番のプレイヤー
# @input
#   macro {page}
#       ページ(0から)
# @within
#   function test:battle/action/skill
#   function test:battle/ui/active_skill_page
#   function test:battle/ui/active_skill_resolve
tellraw @s [{text:"使うスキルを選んでください",color:gold}]
$scoreboard players set #slc_page test.temporary $(page)
scoreboard players operation #slc_from test.temporary = #slc_page test.temporary
scoreboard players operation #slc_from test.temporary *= #10 test.constant
scoreboard players operation #slc_to test.temporary = #slc_from test.temporary
scoreboard players add #slc_to test.temporary 10
data modify storage test: skill_list_chat set value {q:[],line:{n:0,label:""},nav:{p:0}}
data modify storage test: skill_list_chat.q set from entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot
scoreboard players set #slc_i test.temporary 0
function test:battle/action/skill_list/chat_loop
execute store result score #slc_n test.temporary run data get entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot
# ページ送り(前のページがあれば [前へ]、続きがあれば [次へ])
execute if score #slc_page test.temporary matches 1.. run function test:battle/action/skill_list/chat_prev
execute if score #slc_to test.temporary < #slc_n test.temporary run function test:battle/action/skill_list/chat_next
scoreboard players set @s test.battle.active_skill_select 0
scoreboard players enable @s test.battle.active_skill_select
scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.awaiting_skill 6
data remove storage test: skill_list_chat

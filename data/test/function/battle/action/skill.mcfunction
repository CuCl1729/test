#> test:battle/action/skill
# チャットの「スキル」。一覧(test:battle/action/skill_list/build)を出す。
# 何も無ければ今までどおり手番を終え、「魔法…」だけなら種類 → 効果の画面へそのまま進む
# @context 手番のプレイヤー
# @within
#   function test:battle/ui/chat_select
#   function test:battle/ui/item_select
function test:battle/action/skill_list/build
execute if score #skill_list_n test.temporary matches 0 run tellraw @s [{text:"使えるスキルがありません",color:gray}]
execute if score #skill_list_n test.temporary matches 0 run return run function test:battle/turn_end
execute if score #skill_list_n test.temporary matches 1 if data entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot[{kind:"magic"}] run return run function test:battle/action/skill_magic_only
function test:battle/action/skill_list/chat {page:0}

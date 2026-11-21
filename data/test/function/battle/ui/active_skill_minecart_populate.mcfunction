#> test:battle/ui/active_skill_minecart_populate
# 一覧(data.turn.active_skill_slot)を1スロット1件で並べる。
# 26件以下は0〜25に全部、それより多いときは1ページ24件(0〜23)で、24が [前へ]、25が [次へ]。
# スロットと中身の対応は data.turn.cart_map.s<スロット>(ページ送りは {kind:"page", page})
# @context スキル選択中のプレイヤー(トロッコ式)
# @input
#   macro {page}
#       ページ(0から)
# @within
#   function test:battle/ui/active_skill_minecart_resolve
#   function test:battle/ui/skill_hover_summon
tag @n[tag=skill_minecart,tag=!target_minecart,tag=!skill_effect_minecart] add active_skill_minecart
data modify entity @n[tag=active_skill_minecart] Items set value []
data modify entity @n[tag=battle_marker,distance=..64] data.turn.cart_map set value {}
execute store result score #acp_n test.temporary run data get entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot
scoreboard players set #acp_size test.temporary 26
execute if score #acp_n test.temporary matches 27.. run scoreboard players set #acp_size test.temporary 24
$scoreboard players set #acp_page test.temporary $(page)
scoreboard players operation #acp_from test.temporary = #acp_page test.temporary
scoreboard players operation #acp_from test.temporary *= #acp_size test.temporary
scoreboard players operation #acp_to test.temporary = #acp_from test.temporary
scoreboard players operation #acp_to test.temporary += #acp_size test.temporary
data modify storage test: acp set value {q:[]}
data modify storage test: acp.q set from entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot
scoreboard players set #acp_i test.temporary 0
function test:battle/ui/active_skill_minecart_populate_loop
execute if score #acp_page test.temporary matches 1.. run function test:battle/ui/active_skill_minecart_nav {slot:24,label:"前へ",step:"remove"}
execute if score #acp_to test.temporary < #acp_n test.temporary run function test:battle/ui/active_skill_minecart_nav {slot:25,label:"次へ",step:"add"}
data remove storage test: acp
execute as @n[tag=active_skill_minecart,distance=..4] at @s run function test:battle/ui/cart_bind {screen:"active_skill"}

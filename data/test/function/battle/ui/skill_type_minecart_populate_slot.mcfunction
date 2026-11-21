#> test:battle/ui/skill_type_minecart_populate_slot
# 習得済みのタイプだけを詰め、詰めたらスロット番号を進める(習得していないタイプは飛ばす)
# @context タイプ選択中のプレイヤー(#oh_my_dat:pleaseは呼び出し元で実行済み)
# @input
#   macro {id, label, item, slot}
#       レジストリの1件ぶんと詰め先スロット番号
# @within function test:battle/ui/skill_type_minecart_populate_loop

$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.known{$(id):1b} run return 0
# 戦闘では使わない要素(battle:0b。設置・つなぎ)は出さない
$execute if data storage test: asset.magic.types[{id:"$(id)",battle:0b}] run return 0
# トロッコのスロット0〜25に並べる(26は決定ボタン)。26件を超える分は飛ばす
execute if score #type_slot test.temporary matches 26.. run return 0

# 取られたスロットからタイプidを引けるようにしておく
$data modify entity @n[tag=battle_marker,distance=..64] data.turn.type_slot append value "$(id)"

$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.type{$(id):1b} run data modify entity @n[tag=skill_minecart,tag=!target_minecart,tag=!skill_effect_minecart] Items append value {Slot:$(slot)b,id:"$(item)",count:1,components:{"minecraft:custom_name":{text:"[有効] $(label)",italic:false,color:"green"},"minecraft:custom_data":{test:{skill_choice:"$(id)"}}}}
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.type{$(id):1b} run data modify entity @n[tag=skill_minecart,tag=!target_minecart,tag=!skill_effect_minecart] Items append value {Slot:$(slot)b,id:"$(item)",count:1,components:{"minecraft:custom_name":{text:"[無効] $(label)",italic:false},"minecraft:custom_data":{test:{skill_choice:"$(id)"}}}}

scoreboard players add #type_slot test.temporary 1

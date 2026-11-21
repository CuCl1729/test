#> test:battle/ui/active_skill_minecart_resolve
# 中身は data.turn.cart_map.s<スロット>:
# ページ送りはそのページを出し直し、「魔法…」は同じトロッコで種類の選択へ、武器の技・職業スキルはトロッコを片付けて使う
# @context スキルのトロッコでスロットを取ったプレイヤー
# @input
#   macro {index}
#       スロット
# @within function test:battle/ui/cart_answer
data modify storage test: skill_list_pick set value {kind:""}
$data modify storage test: skill_list_pick set from entity @n[tag=battle_marker,distance=..64] data.turn.cart_map.s$(index)
execute if data storage test: skill_list_pick{kind:""} run return 0
execute if data storage test: skill_list_pick{kind:"page"} run return run function test:battle/ui/active_skill_minecart_populate with storage test: skill_list_pick
clear @s *[custom_data~{test:{active_skill:1b}}]
execute if data storage test: skill_list_pick{kind:"magic"} run tag @e[tag=active_skill_minecart,distance=..8] remove active_skill_minecart
execute if data storage test: skill_list_pick{kind:"magic"} run return run function test:battle/ui/skill_type_minecart_populate
execute as @e[tag=active_skill_minecart,distance=..3] run data remove entity @s Items
kill @e[tag=active_skill_minecart,distance=..3]
clear @s minecraft:blaze_powder[custom_data~{test:{battle_action:"skill"}}]
function test:battle/action/skill_list/dispatch

#> test:battle/ui/active_skill_minecart_put
# @input
#   macro {slot, item, label}
#       1件をトロッコのスロットに置き、その中身(acp.e)を data.turn.cart_map.s<slot> に控える
# @within
#   function test:battle/ui/active_skill_minecart_nav
#   function test:battle/ui/active_skill_minecart_populate_slot
$data modify entity @n[tag=active_skill_minecart] Items append value {Slot:$(slot)b,id:"$(item)",count:1,components:{"minecraft:custom_name":{text:"$(label)",italic:false,color:"light_purple"},"minecraft:custom_data":{test:{active_skill:1b}}}}
$data modify entity @n[tag=battle_marker,distance=..64] data.turn.cart_map.s$(slot) set from storage test: acp.e

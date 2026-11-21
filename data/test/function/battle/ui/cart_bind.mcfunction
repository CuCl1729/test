#> test:battle/ui/cart_bind
# 表示ごとに印を変え、持ち越したアイコンを無効にする。
# @context 表示が完成したトロッコ
# @input
#   macro {screen}
# @within
#   function test:battle/ui/active_skill_minecart_populate
#   function test:battle/ui/item_hover_summon
#   function test:battle/ui/skill_effect_minecart_populate
#   function test:battle/ui/skill_type_minecart_populate
#   function test:battle/ui/target_minecart_populate
execute store result score @s test.time run scoreboard players add #battle_ui_epoch test.time 1
execute store result storage test: battle_ui.stamp.epoch int 1 run scoreboard players get @s test.time
data modify storage test: battle_ui.slots set from entity @s Items
function test:battle/ui/cart_stamp_loop
$data modify entity @n[tag=battle_marker,distance=..64] data.turn.menus.$(screen) set from entity @s Items

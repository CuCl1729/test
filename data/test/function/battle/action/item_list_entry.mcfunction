#> test:battle/action/item_list_entry
# 持っていれば data.turn.item_slot に {id, count} を足す
# @context プレイヤー
# @input
#   macro {id}
#       消耗品のid
# @within function test:battle/action/item_list_loop

scoreboard players set #item_count test.temporary 0
$execute store result score #item_count test.temporary run clear @s *[custom_data~{test:{consumable:"$(id)"}}] 0
execute if score #item_count test.temporary matches 0 run return 0

$data modify entity @n[tag=battle_marker,distance=..64] data.turn.item_slot append value {id:"$(id)",count:0}
execute store result entity @n[tag=battle_marker,distance=..64] data.turn.item_slot[-1].count int 1 run scoreboard players get #item_count test.temporary
scoreboard players add #item_slot test.temporary 1

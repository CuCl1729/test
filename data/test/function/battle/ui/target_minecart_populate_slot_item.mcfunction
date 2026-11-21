#> test:battle/ui/target_minecart_populate_slot_item
# $(turn_order)=そのturn_order $(slot_number)=詰めるスロット番号
# @context 表示対象の敵(1体)
# @input
#   macro {slot_number, turn_order}
# @within function test:battle/ui/target_minecart_populate_slot

$execute if entity @s[tag=battle_target] run data modify entity @n[tag=target_minecart] Items append value {Slot:$(slot_number)b,id:"arrow",count:1,components:{"minecraft:custom_name":{text:"[選択中] 対象",italic:false,color:"green"},"minecraft:custom_data":{test:{target_pick:$(turn_order)}}}}
$execute unless entity @s[tag=battle_target] run data modify entity @n[tag=target_minecart] Items append value {Slot:$(slot_number)b,id:"arrow",count:1,components:{"minecraft:custom_name":{text:"[未選択] 対象",italic:false},"minecraft:custom_data":{test:{target_pick:$(turn_order)}}}}

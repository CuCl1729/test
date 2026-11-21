#> test:item/weapon/level_up/grow_extra
# 合成で増えた基礎ステ・ボーナスも、メインステータスと同じく1件ずつ伸ばす
# (#grow_i 番目から最後まで。test:item/weapon/level_up/grow_main をそのまま使う)
# @input
#   macro {list}
#       base_extra / bonus_extra
# @within function test:item/weapon/level_up/mainstatus
$execute unless data storage test: loot.item.components."minecraft:custom_data".$(list)[0] run return 0
scoreboard players set #grow_i test.temporary 0
$data modify storage test: loot.temporary.grow_extra set value {list:"$(list)",i:0}
function test:item/weapon/level_up/grow_extra_loop with storage test: loot.temporary.grow_extra

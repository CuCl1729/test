#> test:item/weapon/level_up/grow_extra_loop
# @input
#   macro {list, i}
#       伸ばす一覧と添字
# @within
#   function test:item/weapon/level_up/grow_extra
#   function test:item/weapon/level_up/grow_extra_loop
$execute unless data storage test: loot.item.components."minecraft:custom_data".$(list)[$(i)] run return 0
$function test:item/weapon/level_up/grow_main {key:"$(list)[$(i)]"}
scoreboard players add #grow_i test.temporary 1
execute store result storage test: loot.temporary.grow_extra.i int 1 run scoreboard players get #grow_i test.temporary
function test:item/weapon/level_up/grow_extra_loop with storage test: loot.temporary.grow_extra

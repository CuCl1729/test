#> test:loot/check_substatus
# @input
#   macro {type}
# @within function test:loot/set_substatus
$execute if data storage test: loot.item.components."minecraft:custom_data".substatus[{type:$(type)}] run return run scoreboard players set #loot test.boolean 0

scoreboard players set #loot test.boolean 1
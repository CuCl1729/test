#> test:item/ver/stamp
# storage test: loot.item に今の版(#item_ver test.constant)を書く。作ったばかりのアイテムは移し替えの手順を通さない
# @public

execute store result storage test: loot.item.components."minecraft:custom_data".test.ver int 1 run scoreboard players get #item_ver test.constant

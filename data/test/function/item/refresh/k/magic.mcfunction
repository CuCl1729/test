#> test:item/refresh/k/magic
# 魔法: 今の版まで移し替えて、説明文を作り直す(名前はそのまま。エンチャントの行も足し直す)
# @context オーバーワールドの 0 0 0(説明文の数値は @n[tag=text] を通す)
# @within function test:item/refresh/kind

data modify storage test: loot.item set from storage test: item_ref.e.item
function test:item/ver/upgrade
data modify storage test: loot.item.components."minecraft:lore" set value []
function test:item/magic/set_lore
data remove storage test: ench_work.lore_list
data modify storage test: ench_work.lore_list set from storage test: loot.item.components."minecraft:custom_data".test.enchants
execute if data storage test: ench_work.lore_list[0] run function test:enchant/lore
return 1

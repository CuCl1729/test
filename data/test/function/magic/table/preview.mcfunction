#> test:magic/table/preview
# できる魔法と同じ形の見本(test:item/magic/give と同じ組み立て、渡さない)を本文に足す
# @context プレイヤー(test:magic/table/load の後)
# @within function test:magic/table/open

data remove storage test: loot.item
data modify storage test: loot.item.id set value "minecraft:nether_star"
data modify storage test: loot.item.components.minecraft:custom_name set from storage test: magic.loot.name
data modify storage test: loot.item.components.minecraft:custom_data.test merge from storage test: magic.loot.status
execute store result storage test: loot.item.components.minecraft:custom_data.test.cost int 1 run scoreboard players get #cost test.temporary
function test:item/magic/set_lore
data modify storage test: ui_work.dlg.body append value {type:"minecraft:item",item:{id:"minecraft:nether_star",count:1},show_decorations:false}
data modify storage test: ui_work.dlg.body[-1].item.components set from storage test: loot.item.components

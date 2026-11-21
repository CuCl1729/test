#> test:item/weapon/level_up/set_name
# @within
#   function test:item/weapon/level_up/
#   function test:smith/write
data modify entity @n[tag=text] text set value {storage:"test:",nbt:"loot.item.components.minecraft:custom_data.level"}
data modify storage test: loot.item.components.minecraft:custom_name.extra[1].text set from entity @n[tag=text] text.extra[0].text

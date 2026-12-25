#> test:item/magic/set_lore/add
# ロアの最後の行に、custom_data.test.<path> の値を水色で足す
# @input
#   macro {path}
# @within
#   function test:item/magic/set_lore
#   function test:item/magic/set_lore/value
$data modify entity @n[tag=text] text set value {color:aqua,type:"nbt",storage:"test:",nbt:"loot.item.components.minecraft:custom_data.test.$(path)"}
data modify storage test: loot.item.components.minecraft:lore[-1] append from entity @n[tag=text] text

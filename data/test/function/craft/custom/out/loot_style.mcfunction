#> test:craft/custom/out/loot_style
# loot.item に、test:loot/give が配るときに足すのと同じ tooltip_display を足す(デバッグで配ったものと重なるように)
# @within
#   function test:craft/custom/out/consumable
#   function test:craft/custom/out/machine_egg
#   function test:craft/custom/out/rune
#   function test:craft/custom/out/station_egg
#   function test:item/refresh/k/egg

data modify storage test: loot.item.components."minecraft:tooltip_display".hidden_components append value "attribute_modifiers"
data modify storage test: loot.item.components."minecraft:tooltip_display".hidden_components append value "weapon"
data modify storage test: loot.item.components."minecraft:tooltip_display".hidden_components append value "dyed_color"

#> test:item/magic/lore_atk_line
# @input
#   macro {label}
#       威力上昇の要素の名前
# @within function test:item/magic/lore_atk
$data modify storage test: loot.item.components.minecraft:lore append value [{italic:0b,color:gold,text:"$(label):"}]

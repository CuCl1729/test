#> test:item/weapon/lore/header
# @input
#   macro {title}
#       区切りの空行と、灰色の見出しを1行ずつ足す
# @within
#   function test:item/weapon/lore/render
#   function test:item/weapon/lore/section/consumable
#   function test:item/weapon/lore/section/performance
#   function test:item/weapon/lore/section/rune
#   function test:item/weapon/lore/section/special

data modify storage test: loot.item.components."minecraft:lore" append value [{text:""}]
$data modify storage test: loot.item.components."minecraft:lore" append value [{text:"$(title)",italic:false,color:"gray"}]

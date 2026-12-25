#> test:item/magic/set_lore/value
# ロアに「<text><値>」を1行足す。値は custom_data.test.<path>
# @input
#   macro {path, text, color}
#       color: text の色
# @within
#   function test:item/magic/set_lore
#   function test:item/magic/set_lore/element
$data modify storage test: loot.item.components.minecraft:lore append value [{italic:0b,color:"$(color)",text:"$(text)"}]
$function test:item/magic/set_lore/add {path:"$(path)"}

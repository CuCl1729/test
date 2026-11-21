#> test:item/magic/set_lore_buff_line
# @input
#   macro {stacks}
#       <名前> x<数> (<秒>秒)」を1行足す
#   macro {color, label, duration}
# @within function test:item/magic/set_lore_buff

$data modify storage test: loot.item.components.minecraft:lore append value [{italic:0b,color:gray,text:"付与: "},{italic:0b,color:"$(color)",text:"$(label)"},{italic:0b,color:gray,text:" x$(stacks) ($(duration)秒)"}]

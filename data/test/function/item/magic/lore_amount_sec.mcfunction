#> test:item/magic/lore_amount_sec
# 内部。ロアの最後の行に「 <duration>秒」を足す
# @input
#   macro {duration}
#       秒
# @within function test:item/magic/lore_amount_line
$data modify storage test: loot.item.components.minecraft:lore[-1] append value {italic:0b,color:aqua,text:" $(duration)秒"}

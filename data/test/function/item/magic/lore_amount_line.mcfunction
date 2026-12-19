#> test:item/magic/lore_amount_line
# 内部。ロアの最後の行に「<label><percent>%+<flat>」と、秒数があれば「 <duration>秒」を足す
# @input
#   macro {label, percent, flat}
#       表示の名前と量
# @within function test:item/magic/lore_amount
$data modify storage test: loot.item.components.minecraft:lore[-1] append value {italic:0b,color:aqua,text:"$(label)$(percent)%+$(flat)"}
execute if data storage test: lore_work.amt.duration run function test:item/magic/lore_amount_sec with storage test: lore_work.amt

#> test:item/magic/lore_amount
# 回復・シールドの量の行「<名前>: <ステータス名><percent>%+<flat>( <duration>秒)」を足す。
# ステータス名は「ステータス」タブの <ref>_add の名前(無ければ ref のまま)
# @input
#   macro {key, name, color}
#       key: custom_data.test の heal / shield、name: 行の頭、color: 行の頭の色
# @within function test:item/magic/set_lore
$data modify storage test: lore_work.amt set from storage test: loot.item.components.minecraft:custom_data.test.$(key)
data modify storage test: lore_work.amt.label set from storage test: lore_work.amt.ref
function test:item/magic/lore_amount_label with storage test: lore_work.amt
$data modify storage test: loot.item.components.minecraft:lore append value [{italic:0b,color:$(color),text:"$(name):"}]
function test:item/magic/lore_amount_line with storage test: lore_work.amt

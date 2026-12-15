#> test:item/magic/lore_mp
# 魔法アイテムの custom_data.test.<key> のMPを、MPの表示と同じ見せ方(test:item/weapon/lore/num_mp)でロアの最後の行に足す
# @input
#   macro {key}
#       cost / upkeep
# @within function test:item/magic/set_lore

data modify storage test: lore_work.line set value []
$data modify storage test: lore_work.n set from storage test: loot.item.components.minecraft:custom_data.test.$(key)
function test:item/weapon/lore/num_mp
data modify storage test: loot.item.components.minecraft:lore[-1] append from storage test: lore_work.line[]

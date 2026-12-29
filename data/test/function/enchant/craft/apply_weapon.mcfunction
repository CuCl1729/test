#> test:enchant/craft/apply_weapon
# ench_work.item(武器)に、抽選した一覧(test.enchants)と効果の合計(test.ench)を持たせて storage test: loot.item に置く。
# 武器は合成でレベルが変わるので、効果は使うときに test.ench から読む(武器の数値には混ぜない)
# @within function test:enchant/craft
data modify storage test: loot.item set from storage test: ench_work.item
# 改造の効果(ench.fx)は付け直しても残す
data modify storage test: ench_work.sum.fx set from storage test: ench_work.item.components."minecraft:custom_data".test.ench.fx
data modify storage test: loot.item.components."minecraft:custom_data".test.enchants set from storage test: ench_work.list
data modify storage test: loot.item.components."minecraft:custom_data".test.ench set from storage test: ench_work.sum
data modify storage test: loot.item.components."minecraft:enchantment_glint_override" set value 1b
function test:item/weapon/lore/render

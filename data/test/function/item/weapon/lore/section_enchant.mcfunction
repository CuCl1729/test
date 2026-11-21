#> test:item/weapon/lore/section_enchant
# 武器のエンチャント(lore_work.data.test.enchants)を1件1行で足す
data modify storage test: ench_work.lore_list set from storage test: lore_work.data.test.enchants
function test:enchant/lore

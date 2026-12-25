#> test:enchant/craft/apply_magic
# ench_work.item(魔法アイテム)に効果を焼き込み、storage test: loot.item に置く。
# 魔法は付け直しも合成もしないので、威力・範囲・射程・MPは各段の数値そのものに足す(つないだ後の段・設置物・
# 防具の枠に入れたときも、今までの数値の読み方のまま効く)。命中時の効果は各段の data.ench に置き、当たったときに読む
# @within function test:enchant/craft
data modify storage test: loot.item set from storage test: ench_work.item
data modify storage test: ench_work.st set from storage test: loot.item.components."minecraft:custom_data".test
function test:enchant/bake/stage

data modify storage test: ench_work.chain_out set value []
execute if data storage test: loot.item.components."minecraft:custom_data".test.chain[0] run data modify storage test: ench_work.chain_in set from storage test: loot.item.components."minecraft:custom_data".test.chain
data modify storage test: ench_work.top set from storage test: ench_work.st
function test:enchant/bake/chain_loop
data modify storage test: ench_work.st set from storage test: ench_work.top
execute if data storage test: ench_work.st.chain[0] run data modify storage test: ench_work.st.chain set from storage test: ench_work.chain_out

# 唱えるときのMP(と説明文のビームの維持MP)
execute if data storage test: ench_work.st.cost run function test:enchant/bake/mp {key:"cost"}
execute if data storage test: ench_work.st.upkeep run function test:enchant/bake/mp {key:"upkeep"}

data modify storage test: ench_work.st.enchants set from storage test: ench_work.list
data modify storage test: loot.item.components."minecraft:custom_data".test set from storage test: ench_work.st
data modify storage test: loot.item.components."minecraft:enchantment_glint_override" set value 1b
# 説明文は書き足す形なので、新しいMPで作り直してからエンチャントの行を足す
data modify storage test: loot.item.components."minecraft:lore" set value []
function test:item/magic/set_lore
data modify storage test: ench_work.lore_list set from storage test: ench_work.list
function test:enchant/lore
